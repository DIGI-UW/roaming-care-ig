When a patient in Haiti is registered at one clinic and later goes to another, the second clinic should be able to
recognise them and see their earlier care. This guide explains how the clinics' iSantePlus records systems and
SEDISH, the national health information exchange, make that happen, so that developers can build and maintain the
systems that take part.

### Purpose {#purpose}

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

### Two complementary paths {#two-complementary-paths}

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

### Scope {#scope}

| In scope | Out of scope |
|---|---|
| Patient identity: the EMR real-time feed, the pipeline feed, OpenCR matching, golden records | The CHARESS site-to-Consolidé sync, which is JSON over HTTPS and not FHIR (described on [Architecture](architecture.html) only) |
| Clinical records sent by the pipeline: Encounter, visit, Observation, Condition, AllergyIntolerance, MedicationRequest, MedicationStatement, Immunization, Location | xds-sender's XDS.b clinical push to the retired national XDS.b repository |
| The OpenHIM channels, clients and authentication these use | Lab exchange with OpenELIS / LNSP (HL7 v2, XDS.b) |
| The consolidated summary served at `/SHR/ips` | The national biometric deduplication service (JSON); only its output, the fpnid identifier, is in scope |

### Status {#status}

This is a draft (0.1.0). It describes the stack as
[charess-org/sedish PR #10](https://github.com/charess-org/sedish/pull/10) (`hie` at `08dec62`) deploys it. Each
image PR 10 pulls was checked against the commit it was built from, and the guide was read from those commits:

| Component | Image PR 10 deploys | Source read |
|---|---|---|
| OpenCR | `itechuw/opencr:develop` (pushed 2026-09-04) | [DIGI-UW/client-registry-fork](https://github.com/DIGI-UW/client-registry-fork) `develop` at `1a5a945` |
| Shared Health Record | `itechuw/shared-health-record:develop` (pushed 2026-08-12) | [DIGI-UW/shared-health-record](https://github.com/DIGI-UW/shared-health-record) `develop` at `127f58a` |
| FHIR router | `ghcr.io/digi-uw/fhir-router-mediator:main` (2026-08-06) | [DIGI-UW/fhir-router-mediator](https://github.com/DIGI-UW/fhir-router-mediator) `main` at `b7e7cf3` |
| Consolidated pipeline | `ghcr.io/digi-uw/sedish-fhir-pipeline:main` (2026-08-18) | [DIGI-UW/sedish-fhir-pipeline](https://github.com/DIGI-UW/sedish-fhir-pipeline) `main` at `871c35c` |
| iSantePlus EMRs | configured by hand, not deployed by PR 10 | charess-org/iSantePlus at `a82e71c`: mpi-client 1.1.10-SNAPSHOT, fhir2 1.11.0, the registry search, the ips module |

OpenCR's upstream, DIGI-UW/client-registry, has since merged most of the fork (its PR 18). PR 10 does not deploy
it. When PR 10 moves to another image, or one of these images is rebuilt, update this guide in the same change.

### Sources {#sources}

Every profile description names the file whose output it describes (for example
`models/fhir/patient.sql` in the pipeline, or `FhirMpiClientServiceImpl` in mpi-client). The
[Known Issues](known-issues.html) page cites the code on both sides of each gap.

### Feedback and contributing {#feedback}

Report errors, gaps or questions as issues on [DIGI-UW/roaming-care-ig](https://github.com/DIGI-UW/roaming-care-ig/issues),
or propose a change as a pull request. Questions about the SEDISH deployment itself belong with
[charess-org/sedish](https://github.com/charess-org/sedish). For general FHIR questions, the community is on
[chat.fhir.org](https://chat.fhir.org). Other implementation guides are listed in the
[FHIR IG registry](https://fhir.org/guides/registry).
