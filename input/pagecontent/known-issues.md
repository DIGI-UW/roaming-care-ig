These are the places where a SEDISH component departs from FHIR R4, from another component, or from its own
documentation. Each item cites the code. Paths are relative to the named repository at the commit given on the
[Home](index.html) page.

### FHIR conformance of what is sent

| # | Issue | Where | Effect |
|---|---|---|---|
| 1 | The pipeline writes dateTimes with no timezone (`2026-11-20T10:15:00`), including `Observation.issued`, which is an `instant` | sedish-fhir-pipeline `models/fhir/encounter.sql:55`, `models/fhir/observation.sql:95` | Not valid FHIR when a time is present. HAPI accepted it; a strict validator does not. This guide's examples add `-05:00`. |
| 2 | The pipeline sends JSON `null` for missing source values (e.g. `"address": null`, `"valueString": null`) | `examples/patient-no-national-id.json:23`, `models/fhir/patient.sql:50-52` | Not valid FHIR JSON. |
| 3 | Concept codings have no `system` | `models/fhir/allergy_intolerance.sql:21-24`, `models/fhir/encounter.sql:59` | Codes cannot be bound or translated. Waits on concept reference tables in Consolidé (`README.md:138-141`). |
| 4 | Reconciliation retracts by setting `status = entered-in-error` on every type, including Condition and AllergyIntolerance, which have no `status` | `loader/reconcile.py:56-62` | Those retractions are not valid FHIR. HAPI either rejects or drops the unknown element, so the Condition or allergy may stay in the summary (not verified). |
| 5 | The SHR summary Bundle's entries are bare resources, without `fullUrl` or `resource` | shared-health-record `src/workflows/ipsWorkflows.ts:593-610` | Not a valid FHIR document Bundle, and not IPS-conformant. Not profiled here. |
| 6 | The router's reply is not a conformant `transaction-response`: one entry per Patient plus one for the SHR | fhir-router-mediator `src/router.js:180-189` | Clients cannot match reply entries to request entries. |

### Identity

| # | Issue | Where | Effect |
|---|---|---|---|
| 7 | The EMR's Patient PUT is not retried. Failures are logged and dropped | iSantePlus mpi-client `FhirMpiClientServiceImpl.java:789-800` | OpenCR misses the record until the next save or until path B sends it. |
| 8 | The EMR exports after commit, in a thread | mpi-client `aop/ApresCommit.java:29-47` | A page that resolves the golden id right after saving may run before OpenCR answers. |
| 9 | The CRUID tag on OpenCR's write reply exists only on client-registry-fork `develop` | client-registry-fork `server/lib/routes/fhir.js:325-342` | On other builds the EMR falls back to the `refer` link, then to a search. |
| 10 | The golden-record tag has no system, and every component detects golden records by tag code alone | client-registry-fork `server/lib/fhir.js:287-291`; shared-health-record `src/routes/fhir.ts:82`, `:300` | Any tag with that code is taken for a golden record. |
| 11 | When the biometric identifier is searched, system and value are passed in reverse order | mpi-client `FhirMpiClientServiceImpl.java:395-400` (from the HAPI API, not executed) | The search sends `identifier={subjectId}\|Biometrics …` and matches nothing. |
| 12 | The phone may be sent twice: once from fhir2's contact-point attribute, once added by mpi-client | mpi-client `FhirMpiClientServiceImpl.java:714-722` | Duplicate `telecom`, when both point at `Telephone Number`. |
| 13 | Code PC has no system row seeded by fhir2 | fhir2 1.11.0 custom `liquibase.xml:1077-1130` | Code PC is not sent unless the row is added by hand. |

### Consolidated path

| # | Issue | Where | Effect |
|---|---|---|---|
| 14 | A failed push does not make the loader exit non-zero, so the cycle is not marked pending | sedish-fhir-pipeline `loader/push_to_openhim.py:371-381`, `loader/run_continuous.sh:49-53` | After a failure, nothing is retried until some source row changes. |
| 15 | The pipeline treats a 200 on the bundle as success for every entry | `loader/push_to_openhim.py:246`, `:302` | A 502 from the router is retried, but a partial success the router reports as 200 is not. |
| 16 | Observation, MedicationRequest and Immunization can reference a voided Encounter | `models/fhir/observation.sql:131-132` | HAPI enforces referential integrity, so the whole bundle can be rejected. |
| 17 | Locations are sent after clinical bundles in each cycle | `loader/push_to_openhim.py:371-375` | On a first load, clinical bundles referencing a new Location can fail until the next cycle. |
| 18 | Condition and MedicationRequest ids hash their content | `models/fhir/condition.sql:38-39`, `models/fhir/medication_request.sql:36` | Editing a diagnosis date creates a new Condition. Two prescriptions of one drug in one encounter collapse into one. |
| 19 | The router sends Patients to the SHR with their full demographics, which the SHR then strips | fhir-router-mediator `src/router.js:165`; shared-health-record `src/routes/fhir.ts:342` | Demographics cross the `/SHR/fhir` channel even though the SHR does not keep them. |
| 20 | The site-to-Consolidé sync programs are not in any repository this guide was built from | charess-org/isalteplus-consolidated `ARCHITECTURE_REFERENCE.md:25` | Sync timing and failure handling are as documented, not as verified. **Needs access** to the CHARESS Facility-Server and Central-Server code. |

### Summary retrieval

| # | Issue | Where | Effect |
|---|---|---|---|
| 21 | The ips module is not installed on any SEDISH instance. What runs is xds-sender 2.5.8-SNAPSHOT, which looks up by iSantePlus ID | sedish PR 10 `CONFIGURATION.md:144`, `:209-218` | iSantePlus IDs repeat across sites, so a summary can belong to someone else. |
| 22 | No xds-sender source in charess-org/iSantePlus, and no class in the 2.6.1 omod, reads `xdssender.ipsEndpoint` | iSantePlus `openmrs-module-xds-sender-2.5.8-SNAPSHOT` | The request the deployed build makes could not be read from source. **Needs access** to the deployed omod. |
| 23 | `/SHR/ips/Patient/cruid/{id}` returns 200 with an empty Bundle when nothing is found; the other routes return 404 | shared-health-record `src/routes/ips.ts:68-77` | Callers must check for an empty Bundle. |
| 24 | The summary finds clinical data only where the OpenCR source record id equals the Patient id the clinical data references in HAPI | shared-health-record `src/workflows/ipsWorkflows.ts:533-564` | This holds because both paths use the OpenMRS uuid as `Patient.id`. |

### OpenHIM and security

| # | Issue | Where | Effect |
|---|---|---|---|
| 25 | Every site client has role `emr`, which `/consolidated/fhir` and `/SHR/fhir` both allow | sedish PR 10 `packages/interoperability-layer-openhim/importer/volume/openhim-import.json:760`, `:356` | Any site's credentials can post pipeline bundles or write to the SHR. |
| 26 | `/SHR/fhir` allows the role `pipeline`, which no client has | `openhim-import.json:356` | Dead configuration. |
| 27 | The EMRs answer `GET /openmrs/ws/rest/v1/systemsetting` without authentication, including `mpi-client.security.authtoken` | PR 10 `CONFIGURATION.md:367-370` (checked 2026-11-19) | OpenHIM client passwords are readable by anyone who can reach port 8080. Rotate after fixing. |
| 28 | mpi-client logs every global property value at INFO, including the password | mpi-client `MpiClientConfiguration.java:117` | Secrets in the EMR logs. |

### Documentation that disagrees with the code

| # | Document says | Code does |
|---|---|---|
| 29 | PR 10 `CONFIGURATION.md:183`, `:264`, `:288` describe the EMR feed as `POST /CR/fhir` | `PUT /CR/fhir/Patient/{uuid}` (mpi-client `FhirMpiClientServiceImpl.java:775-779`) |
| 30 | PR 10 `CONFIGURATION.md:185` says `mpi-client.endpoint.match.addr` shows registry candidates, set on 44 only | No code reads it. It is set on instances 18 and 44 |
| 31 | PR 10 `CONFIGURATION.md:152-167` inserts into column `patient_identifier_type` | The column is `patient_identifier_type_id` (fhir2 `liquibase.xml:934`), so the SQL as written fails |
| 32 | PR 10 `CONFIGURATION.md:192` says an empty `mpi-client.goldenRecordUuid` stores no golden id | An empty value is replaced by the built-in default, and golden records are detected by their links (`MpiClientConfiguration.java:122-133`, `GoldenRecords.java:35-48`) |
| 33 | sedish-fhir-pipeline `models/fhir/patient.sql:122-125` says the loader uses a conditional PUT | It sends `PUT Patient/{id}` (`loader/push_to_openhim.py:220`) |
| 34 | fhir-router-mediator `README.md` says only clinical resources go to the SHR, and that the SHR rewrites subjects to the golden record | Patients are included (`src/router.js:165`). The deployed SHR (`mpiLinkOnly: true`) rewrites subjects only in the summary reply |
