### Actors {#actors}

| Actor | What it is | Role in roaming care | Capability |
|---|---|---|---|
| iSantePlus EMR | OpenMRS 2 at each site, with `santedb-mpiclient` 1.1.10-SNAPSHOT, fhir2 1.11.0 and the iSantePlus registry search | Sends each site-local Patient in real time; searches the registry; shows the golden id and the person's other site records; fetches the cross-site summary | [iSantePlus EMR](CapabilityStatement-ISantePlusEMR.html) |
| CHARESS site sync | `facility_syncronization.py` on each site (cron) and `central_syncronization.py` on the Consolidé host | Copies site database rows to Consolidé. Not FHIR | none |
| Consolidé | MySQL `Consolidé database` on the CHARESS host | Holds every site's rows, each keyed by `mspp_code` plus the site's local integer id | none |
| Consolidated pipeline | [DIGI-UW/sedish-fhir-pipeline](https://github.com/DIGI-UW/sedish-fhir-pipeline): SQLMesh models plus a Python loader, deployed as `data-pipeline-consolidated-server` | Turns Consolidé into FHIR and posts transaction bundles every 30 seconds | [Consolidated pipeline](CapabilityStatement-ConsolidatedPipeline.html) |
| OpenHIM | Interoperability layer | Authenticates every client with HTTP Basic and routes by channel | see [Transactions](api.html#openhim-channels) |
| FHIR router mediator | [DIGI-UW/fhir-router-mediator](https://github.com/DIGI-UW/fhir-router-mediator) | Splits pipeline bundles: Patients to OpenCR, the whole bundle to the SHR | [FHIR router](CapabilityStatement-FHIRRouterMediator.html) |
| OpenCR | Client registry (`itechuw/opencr:develop`, Elasticsearch matching) | Matches site records with five deterministic rules and keeps one golden record per person | [OpenCR](CapabilityStatement-OpenCRviaOpenHIM.html) |
| Shared Health Record | SHR mediator ([DIGI-UW/shared-health-record](https://github.com/DIGI-UW/shared-health-record) `develop`) in front of HAPI FHIR 7.0.3 | Stores clinical data with Patient stubs; serves the consolidated summary | [SHR](CapabilityStatement-SharedHealthRecord.html) |
| National biometric deduplication service | JSON service called by the registration module | Issues the national fingerprint id (fpnid) that OpenCR rule 1 links on | none |

### Path A: real-time identity {#path-a-real-time-identity}

1. A clerk saves a patient, or a clinician saves an encounter that has observations.
2. After the database commit, mpi-client starts a background thread. The thread builds the Patient with fhir2's
   PatientTranslator and filters its identifiers. It then adds the source key and sends
   `PUT /CR/fhir/Patient/{OpenMRS uuid}`, using Basic auth as `isanteplus-<MSPP code>`.
3. OpenCR stores the source record and tags it with the writing client's id. It runs its decision rules and
   links the record to a golden record, either an existing one or a new one.
4. The EMR reads the golden id from the reply: the CRUID tag first, then a `refer` link. If neither is there, it
   checks that the stored ECID still links to this record, and only then searches OpenCR by source key. It
   stores the golden id as the patient's ECID identifier.

Failures are logged and dropped, and nothing retries them. The record reaches OpenCR at the next save or through
path B.

### Path B: scheduled consolidated {#path-b-scheduled-consolidated}

1. **Site to Consolidé (not FHIR).** On each site, a cron job sends batches of unsynced rows as JSON over HTTPS
   to the central server, which writes them into `Consolidé database`. The CHARESS documentation gives the
   schedule as every 10 minutes. The sync programs are not in any repository this guide was built from.
2. **Consolidé to FHIR.** Every 30 seconds the pipeline does the following:
   * copies changed rows into its own MySQL (SYNC mode), comparing timestamps where a table has them and a hash
     of the row where it does not;
   * runs the SQLMesh models;
   * POSTs `Bundle.type = transaction` to OpenHIM `/consolidated/fhir` as the OpenHIM client `consolidated`. It
     sends pages of up to 100 changed Patients, then one bundle per patient with changed clinical data, then all
     Locations.
3. **Router.** For each Patient, the router sends `GET /CR/fhir/Patient/{id}`. If another client (an EMR) wrote
   that record, the router only adds what is missing. Otherwise it PUTs the whole Patient. If the bundle has
   clinical resources, the router then POSTs the whole bundle, Patients included, to `/SHR/fhir` as one
   transaction.
4. **SHR.** The SHR resolves each Patient in OpenCR identifier by identifier and adds a `refer` link to the
   golden record. It strips the Patient to a [stub](StructureDefinition-shr-patient-stub.html) and adds a stub for
   the golden record. It then stores the bundle in HAPI. Clinical resources keep their site-local
   `Patient/{id}` subject.

Optionally, reconciliation (`RECONCILE_RETRACT_EVERY`, 3600 s in PR 10) marks as `entered-in-error` any SHR
clinical resource the pipeline no longer produces.

### Path C: summary at another site {#path-c-summary-at-another-site}

The SHR's `/ips` routes find the golden record in OpenCR from any identifier of one site record. They then read
the clinical data of every linked site record from HAPI, and return one summary Bundle. In that Bundle,
`subject` and `patient` references are rewritten to the golden record. See
[Transactions](api.html#consolidated-summary).

### How the paths converge {#how-the-paths-converge}

| | Path A (EMR) | Path B (pipeline) |
|---|---|---|
| OpenHIM client | `isanteplus-<MSPP code>` | `consolidated` |
| `Patient.id` | OpenMRS person uuid | the same uuid, from Consolidé `person_openmrs.uuid` |
| Source key | `<registration.msppCode>-<patient_id>` | `<mspp_code>-<patient_id>` |
| MSPP site tag | none | `meta.tag` `http://sedish-haiti.org/fhir/mspp-site` |
| Biometric national id | the EMR's identifier, if the type has a system row | `national_fingerprint_mapping`, status UNIQUE or DOUBLON |
| On an existing OpenCR record | merges: every array it sends (identifiers, names, `meta.tag`, …) replaces the stored one; fields it omits survive | adds what is missing if an EMR wrote it, else PUTs the whole record |

`registration.msppCode` on each EMR has to equal the `mspp_code` Consolidé holds for that site. Otherwise the two
feeds produce two different source keys for one record.
