### Purpose

Roaming care lets a patient registered at one iSantePlus site in Haiti be recognised, and their history seen, at
another site. SEDISH, the Haitian health information exchange, does this with an OpenHIM interoperability layer,
an OpenCR client registry and a Shared Health Record (SHR).

This guide describes what the SEDISH roaming-care stack **actually sends and accepts today**. It covers:

* the iSantePlus EMRs
* the consolidated FHIR pipeline
* the FHIR router mediator
* OpenCR
* the SHR

Each profile, CapabilityStatement and example was read from the code and deployment configuration listed under
[Sources](#sources). Where a system departs from FHIR or from its own documentation, the gap is listed in
[Known Issues](known-issues.html) rather than hidden in the profiles.

### Two complementary paths

<img src="architecture.svg" alt="SEDISH roaming-care architecture: the real-time identity path and the scheduled consolidated path" style="width:100%;max-width:1010px"/>

SEDISH feeds the registry and the SHR by two paths. They complement each other; they do not compete.

**A. Real-time identity (EMR, OpenHIM, OpenCR).** When a patient is saved, the EMR's mpi-client sends
`PUT /CR/fhir/Patient/{uuid}` through OpenHIM. OpenCR matches the record and returns the golden record id
(CRUID), which the EMR stores as the patient's ECID. The registration clerk can then see where else the person
is registered (A2). This gives identity services at the moment of registration.

**B. Scheduled consolidated (site sync, Consolidé, pipeline, router, OpenCR and SHR).** Each site's
CHARESS sync job copies its database rows to the national Consolidé database. The consolidated pipeline turns
Consolidé into FHIR every 30 seconds and posts transaction bundles to OpenHIM `/consolidated/fhir`. The FHIR
router sends each Patient to OpenCR and the clinical data to the SHR. This path is the authoritative
reconciliation: it fills in what the real-time path missed, and it is the SHR's only clinical writer.

The two paths converge on one OpenCR source record per site-local patient. Both use the same
`Patient.id` (the OpenMRS person uuid, which Consolidé keeps) and the same source key,
`<MSPP site code>-<patient_id>`. When the EMR has already written a record, the router only adds what is
missing. It replaces the record only when it cannot read it first (for example on a timeout).

**C. Summary at another site.** A site retrieves the cross-site summary from `/SHR/ips`. The SHR assembles it
from OpenCR's golden record and every linked site record.

### Scope

| In scope | Out of scope |
|---|---|
| Patient identity: the EMR real-time feed, the pipeline feed, OpenCR matching, golden records | The CHARESS site-to-Consolidé sync, which is JSON over HTTPS and not FHIR (described on [Architecture](architecture.html) only) |
| Clinical records sent by the pipeline: Encounter, visit, Observation, Condition, AllergyIntolerance, MedicationRequest, MedicationStatement, Immunization, Location | xds-sender's XDS.b clinical push to the retired `sedish.net` |
| The OpenHIM channels, clients and authentication these use | Lab exchange with OpenELIS / LNSP (HL7 v2, XDS.b) |
| The consolidated summary served at `/SHR/ips` | The national biometric deduplication service (JSON); only its output, the fpnid identifier, is in scope |

### Status

This is a draft (0.1.0). It records the state of the code on 2026-12-04, as read from these sources:

* [charess-org/sedish PR #10](https://github.com/charess-org/sedish/pull/10) (`hie` at `08dec62`): deployment
  configuration
* [DIGI-UW/sedish-fhir-pipeline](https://github.com/DIGI-UW/sedish-fhir-pipeline) (`871c35c`)
* [DIGI-UW/fhir-router-mediator](https://github.com/DIGI-UW/fhir-router-mediator) (`b7e7cf3`)
* [DIGI-UW/shared-health-record](https://github.com/DIGI-UW/shared-health-record) `develop` (`127f58a`)
* [DIGI-UW/client-registry-fork](https://github.com/DIGI-UW/client-registry-fork) `develop`
* charess-org/iSantePlus (`a82e71c`): mpi-client, fhir2 1.11.0, the registry search, the ips module

When one of these changes what it sends, update this guide in the same change.

### Sources

Every profile description names the file whose output it describes (for example
`models/fhir/patient.sql` in the pipeline, or `FhirMpiClientServiceImpl` in mpi-client). The
[Known Issues](known-issues.html) page cites the code on both sides of each gap.
