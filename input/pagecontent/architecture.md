### Actors {#actors}

| Actor | Description | Role in roaming care | Capability |
|---|---|---|---|
| iSantePlus EMR | OpenMRS at each site, with the mpi-client module, the OpenMRS fhir2 module and the iSantePlus registry search | Sends each site-local Patient in real time; searches the registry; shows the golden id and the person's other site records; fetches the cross-site summary | [iSantePlus EMR](CapabilityStatement-ISantePlusEMR.html) |
| Site synchronisation | A scheduled job at each site and a receiver at the central server | Copies site database rows to Consolidé. Not FHIR | none |
| Consolidé | The national database | Holds every site's rows, each keyed by `mspp_code` plus the site's local integer id | none |
| Consolidated pipeline | [DIGI-UW/sedish-fhir-pipeline](https://github.com/DIGI-UW/sedish-fhir-pipeline) | Turns Consolidé into FHIR and posts transaction Bundles on a short schedule | [Consolidated pipeline](CapabilityStatement-ConsolidatedPipeline.html) |
| OpenHIM | Interoperability layer | Authenticates every client with HTTP Basic and routes by channel | see [Transactions](api.html#openhim-channels) |
| FHIR router mediator | [DIGI-UW/fhir-router-mediator](https://github.com/DIGI-UW/fhir-router-mediator) | Splits pipeline Bundles: Patients to OpenCR, the whole Bundle to the SHR | [FHIR router](CapabilityStatement-FHIRRouterMediator.html) |
| OpenCR | Client registry with Elasticsearch matching | Matches site records with five deterministic rules and keeps one golden record per person | [OpenCR](CapabilityStatement-OpenCRviaOpenHIM.html) |
| Shared Health Record | SHR mediator ([DIGI-UW/shared-health-record](https://github.com/DIGI-UW/shared-health-record)) in front of HAPI FHIR | Stores clinical data with Patient stubs; serves the consolidated summary | [SHR](CapabilityStatement-SharedHealthRecord.html) |
| National biometric deduplication service | JSON service called by the registration module | Issues the national fingerprint id (fpnid) that OpenCR rule 1 links on | none |

### Path A: real-time identity {#path-a-real-time-identity}

1. A clerk saves a patient, or a clinician saves an encounter that has observations.
2. After the database commit, mpi-client builds the Patient from the OpenMRS record, keeps only the identifiers
   that have a FHIR system, adds the source key and sends `PUT /CR/fhir/Patient/{OpenMRS uuid}`, authenticated as
   `isanteplus-<MSPP code>`.
3. OpenCR stores the source record and tags it with the writing client's id. It runs its decision rules and links
   the record to an existing or a new golden record.
4. The EMR reads the golden id from the reply (see [Transactions](api.html#a1-emr-patient-feed)) and stores it as
   the patient's ECID identifier.

A failed PUT is not retried (see [Known Issues](known-issues.html#identity)). The record reaches OpenCR at the next
save or through path B.

### Path B: scheduled consolidated {#path-b-scheduled-consolidated}

1. **Site to Consolidé (not FHIR).** At each site, a scheduled job sends batches of unsynchronised rows as JSON over
   HTTPS to the central server, which writes them into Consolidé. This step is outside the scope of this guide.
2. **Consolidé to FHIR.** On each cycle the pipeline:
   * copies the changed rows into its own database;
   * rebuilds its FHIR models;
   * POSTs `Bundle.type = transaction` to OpenHIM `/consolidated/fhir` as the pipeline's OpenHIM client: pages of
     up to 100 changed Patients, then one Bundle per patient with changed clinical data, then all Locations.
3. **Router.** For each Patient, the router reads `GET /CR/fhir/Patient/{id}`. If another client (an EMR) wrote that
   record, the router only adds what is missing. Otherwise it PUTs the whole Patient. If the Bundle has clinical
   resources, the router then POSTs the whole Bundle, Patients included, to `/SHR/fhir` as one transaction.
4. **SHR.** The SHR resolves each Patient in OpenCR, identifier by identifier, and adds a `refer` link to the golden
   record. It reduces the Patient to a [stub](StructureDefinition-shr-patient-stub.html), adds a stub for the
   golden record and stores the Bundle in HAPI. Clinical resources keep their site-local `Patient/{id}` subject.

A record voided at the source is sent marked `entered-in-error`, or, for a Patient, with `active: false`. OpenCR stores
that Patient as inactive; the SHR keeps its stub active, as the SHR mediator writes every stub with `active: true`. Optionally,
reconciliation marks as `entered-in-error`, on a configurable interval, any SHR clinical resource the pipeline no longer
produces.

### Path C: summary at another site {#path-c-summary-at-another-site}

The SHR's `/ips` routes find the golden record in OpenCR from any identifier of one site record. They read the
clinical data of every linked site record from HAPI and return one summary Bundle, in which `subject` and `patient`
references point to the golden record. See [Transactions](api.html#consolidated-summary).

### How the paths converge {#how-the-paths-converge}

| | Path A (EMR) | Path B (pipeline) |
|---|---|---|
| OpenHIM client | `isanteplus-<MSPP code>` | the pipeline's client |
| `Patient.id` | OpenMRS person uuid | the same uuid, kept by Consolidé |
| Source key | `<registration.msppCode>-<patient_id>` | `<mspp_code>-<patient_id>` |
| MSPP site tag | none | `meta.tag` `http://sedish-haiti.org/fhir/mspp-site` |
| Biometric national id | the EMR's identifier, where its type has a FHIR system | the national fingerprint mapping, status UNIQUE or DOUBLON |
| On an existing OpenCR record | merges: every array it sends (identifiers, names, `meta.tag`, …) replaces the stored one; fields it omits are kept | adds what is missing if an EMR wrote the record, otherwise PUTs the whole record |

Each EMR's `registration.msppCode` SHALL equal the `mspp_code` Consolidé holds for that site. Otherwise the two
feeds produce two different source keys for one record.
