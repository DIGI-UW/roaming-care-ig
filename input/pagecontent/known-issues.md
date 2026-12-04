These are the places where a SEDISH component departs from FHIR R4, from another component, or from its own
documentation. Each item cites the code. Items marked **confirmed on the wire** were also seen in production
traffic: a sample of 22 consolidated pipeline bundles taken from the OpenHIM transaction log on 2026-12-04 and
validated against this guide's profiles. Paths are relative to the named repository at the commit given on the
[Home](index.html) page.

### FHIR conformance of what is sent {#fhir-conformance-of-what-is-sent}

| # | Issue | Where | Effect |
|---|---|---|---|
| 1 | The pipeline writes dateTimes with no timezone (`2026-11-20T10:15:00`), including `Observation.issued`, which is an `instant` | sedish-fhir-pipeline `models/fhir/encounter.sql:55`, `models/fhir/observation.sql:95` | Not valid FHIR when a time is present. HAPI accepted it; a strict validator does not. This guide's examples add `-05:00`. **Confirmed on the wire**: every Encounter and Observation in the sample. |
| 2 | The pipeline sends JSON `null` for missing source values (e.g. `"address": null`, `"valueString": null`) | `examples/patient-no-national-id.json:23`, `models/fhir/patient.sql:50-52` | Not valid FHIR JSON. **Confirmed on the wire**: empty address and birthplace parts on Patients, empty `city` values (27) and `state` values (9), an empty `address3` on 9 of 150 Locations. |
| 3 | Concept codings have no `system` | `models/fhir/allergy_intolerance.sql:21-24`, `models/fhir/encounter.sql:59` | Codes cannot be bound or translated. Waits on concept reference tables in Consolidé (`README.md:138-141`). |
| 4 | Reconciliation retracts by setting `status = entered-in-error` on every type, including Condition and AllergyIntolerance, which have no `status` | `loader/reconcile.py:56-62` | Those retractions are not valid FHIR. HAPI either rejects or drops the unknown element, so the Condition or allergy may stay in the summary (not verified). |
| 5 | The SHR summary Bundle's entries are bare resources, without `fullUrl` or `resource` | shared-health-record `src/workflows/ipsWorkflows.ts:593-610` | Not a valid FHIR document Bundle, and not IPS-conformant. Not profiled here. |
| 6a | Transaction bundles carry no `entry.fullUrl`: the pipeline's, the router's to the SHR, and the SHR's to HAPI | sedish-fhir-pipeline `loader/push_to_openhim.py:220`; fhir-router-mediator `src/router.js:54-63` | FHIR R4 validators report each entry as an error, and relative references inside such a bundle cannot be resolved against it. HAPI accepts it. This guide's examples add a `fullUrl`. **Confirmed on the wire**: every entry of every bundle in the sample. |
| 6 | The router's reply is not a conformant `transaction-response`: one entry per Patient plus one for the SHR | fhir-router-mediator `src/router.js:180-189` | Clients cannot match reply entries to request entries. |

### Identity {#identity}

| # | Issue | Where | Effect |
|---|---|---|---|
| 7 | The EMR's Patient PUT is not retried. Failures are logged and dropped | iSantePlus mpi-client `FhirMpiClientServiceImpl.java:789-800` | OpenCR misses the record until the next save or until path B sends it. |
| 8 | The EMR exports after commit, in a thread | mpi-client `aop/ApresCommit.java:29-47` | A page that resolves the golden id right after saving may run before OpenCR answers. |
| 9 | OpenCR's write reply carries the CRUID tag, but a `refer` link only when the record was just created | client-registry-fork `server/lib/routes/fhir.js:325-342`, `server/lib/mixins/matchMixin.js:1238-1240` | Not a problem for the EMR, which reads the CRUID tag first. A client relying on the `refer` link must, on an update, re-read the record or search by source key. |
| 10 | The golden-record tag has no system, and the SHR and xds-sender detect golden records by that code alone | client-registry-fork `server/lib/fhir.js:287-291`; shared-health-record `src/routes/fhir.ts:82`, `:300`; xds-sender `ShrRetriever.java:69-73` | Any tag with that code is taken for a golden record there. The EMR's mpi-client and registry search go by link direction first (`GoldenRecords.java:35-66`). |
| 11 | In the similar-patient search, system and value are passed in reverse order for every identifier, the biometric ones included | mpi-client `FhirMpiClientServiceImpl.java:383-384`, `:395-400` (from the HAPI API, not executed) | The search sends `identifier={value}\|{type name}` and matches nothing on identifiers. |
| 12 | The phone may be sent twice: once from fhir2's contact-point attribute, once added by mpi-client | mpi-client `FhirMpiClientServiceImpl.java:714-722` | Duplicate `telecom`, when both point at `Telephone Number`. |
| 13 | Code PC has no system row seeded by fhir2 | fhir2 1.11.0 custom `liquibase.xml:1077-1130` | Code PC is not sent unless the row is added by hand. |

| 13a | An EMR PUT replaces the stored `meta.tag` array, because OpenCR merges updates with every submitted array replacing the stored one | client-registry-fork `server/lib/mixins/matchMixin.js:1202`, `:1354-1360`; the EMR sends no tags | The pipeline's MSPP site and source tags are dropped on every EMR save. The router does not write to add tags alone (fhir-router-mediator `src/router.js:232-235`), so the registry search often shows no site for a record. |
| 13b | mpi-client skips an export while one for the same patient is still running | mpi-client `aop/PatientUpdateWorker.java:74-78` | The registration encounter's PUT, which carries the birthplace and contacts, can be lost. |
| 13c | The router sends a full PUT when its GET of the existing record fails (timeout, 5xx, 401) | fhir-router-mediator `src/router.js:115-145` | An EMR-written record can be replaced by the pipeline's version. |

### Consolidated path {#consolidated-path}

| # | Issue | Where | Effect |
|---|---|---|---|
| 14 | A failed push does not make the loader exit non-zero, so the cycle is not marked pending | sedish-fhir-pipeline `loader/push_to_openhim.py:371-381`, `loader/run_continuous.sh:49-53` | After a failure, nothing is retried until some source row changes. |
| 15 | When the SHR call fails, the router has already written the Patients to OpenCR and does not undo them | fhir-router-mediator `src/router.js:110-188` | The router replies 502 and the pipeline resends the whole bundle later, so OpenCR is written again; the PUTs are idempotent, but OpenCR and the SHR disagree until the resend succeeds. |
| 16 | Observation, MedicationRequest and Immunization can reference a voided Encounter | `models/fhir/observation.sql:131-132` | HAPI runs with `auto_create_placeholder_reference_targets=true`, so instead of failing it creates an empty placeholder Encounter (inferred from HAPI's documented behaviour, not run). |
| 17 | Locations are sent after clinical bundles in each cycle | `loader/push_to_openhim.py:371-375` | On a first load HAPI creates an empty placeholder Location, which the Location bundle later fills (inferred, not run). |
| 18 | Condition and MedicationRequest ids hash their content | `models/fhir/condition.sql:38-39`, `models/fhir/medication_request.sql:36` | Editing a diagnosis date creates a new Condition. Two prescriptions of one drug in one encounter collapse into one. |
| 19 | The router sends Patients to the SHR with their full demographics, which the SHR then strips | fhir-router-mediator `src/router.js:165`; shared-health-record `src/routes/fhir.ts:342` | Demographics cross the `/SHR/fhir` channel even though the SHR does not keep them. |
| 19a | The pipeline has no site filter: every site Consolidé holds reaches OpenCR and the SHR, not only the three in sedish PR 10 | sedish-fhir-pipeline `models/fhir/patient.sql:299` (drops voided rows only) | **Confirmed in production**: 8 of 25 sampled router writes to OpenCR (2026-12-03) came from site 92109, whose Consolidé Location is named "DEMO 4". If that site holds test patients, OpenCR can match them to real ones. Site 92109 is not in this guide's [MSPP site](CodeSystem-mspp-site.html) list. |
| 20 | The site-to-Consolidé sync programs are not in any repository this guide was built from | charess-org/isalteplus-consolidated `ARCHITECTURE_REFERENCE.md:25` | Sync timing and failure handling are as documented, not as verified. **Needs access** to the CHARESS Facility-Server and Central-Server code. |

### Summary retrieval {#summary-retrieval}

| # | Issue | Where | Effect |
|---|---|---|---|
| 21 | The ips module is not installed on any SEDISH instance. What runs is xds-sender 2.5.8-SNAPSHOT, which looks up by iSantePlus ID | sedish PR 10 `CONFIGURATION.md:144`, `:209-218` | iSantePlus IDs repeat across sites, so a summary can belong to someone else. |
| 22 | Neither the xds-sender 2.5.8-SNAPSHOT source in charess-org/iSantePlus nor the 2.6.1 omod reads `xdssender.ipsEndpoint`. That source's summary fetch searches `xdssender.mpiEndpoint` by iSantePlus ID, then `xdssender.exportCcdEndpoint` with `_revinclude=*` | iSantePlus `openmrs-module-xds-sender-2.5.8-SNAPSHOT/.../ShrRetriever.java:44-131` | Either the deployed build differs from this source, or the Importer button does not use `/SHR/ips`. **Needs access** to the deployed omod. |
| 23 | `/SHR/ips/Patient/cruid/{id}` returns 200 with an empty Bundle when nothing is found; the other routes return 404 | shared-health-record `src/routes/ips.ts:68-77` | Callers must check for an empty Bundle. |
| 24 | The summary finds clinical data only where the OpenCR source record id equals the Patient id the clinical data references in HAPI | shared-health-record `src/workflows/ipsWorkflows.ts:533-564` | This holds because both paths use the OpenMRS uuid as `Patient.id`. |

| 24a | The SHR links a Patient to the golden record found by the first of its identifiers that finds one, trying them in the order sent. The pipeline sends site identifiers (iSantePlus ID first) before the source key | shared-health-record `src/routes/fhir.ts:63-91`; sedish-fhir-pipeline `models/fhir/patient.sql:65-135` | An iSantePlus ID that belongs to different people at two sites can link the stub to the wrong person's golden record, and the summary then merges two people (inferred from code, not run). |

### OpenHIM and security {#openhim-and-security}

| # | Issue | Where | Effect |
|---|---|---|---|
| 25 | Every site client has role `emr`, which `/consolidated/fhir` and `/SHR/fhir` both allow | sedish PR 10 `packages/interoperability-layer-openhim/importer/volume/openhim-import.json:760`, `:356` | Any site's credentials can post pipeline bundles or write to the SHR. |
| 25a | Production OpenHIM has no `isanteplus-54111` client, although PR 10's `openhim-import.json` defines one. Sainte Claire d'Assise's only client there is `claire`, which carries lab traffic | OpenHIM `/clients` on 2026-12-04; PR 10 `openhim-import.json:189`, `CONFIGURATION.md:122` | Sainte Claire's mpi-client authenticates as `isanteplus-54111`, so its Patient PUTs are refused and the real-time path does not run for that site. Its patients reach OpenCR only through the consolidated path. |
| 26 | `/SHR/fhir` allows the role `pipeline`, which no client has | `openhim-import.json:356` | Dead configuration. |
| 27 | The EMRs answer `GET /openmrs/ws/rest/v1/systemsetting` without authentication, including `mpi-client.security.authtoken` | PR 10 `CONFIGURATION.md:367-370` (checked 2026-11-19) | OpenHIM client passwords are readable by anyone who can reach port 8080. Rotate after fixing. |
| 28 | mpi-client logs every global property value at INFO, including the password | mpi-client `MpiClientConfiguration.java:117` | Secrets in the EMR logs. |

### Documentation that disagrees with the code {#documentation-that-disagrees-with-the-code}

| # | Document says | Code does |
|---|---|---|
| 29 | PR 10 `CONFIGURATION.md:183`, `:264`, `:288` describe the EMR feed as `POST /CR/fhir` | `PUT /CR/fhir/Patient/{uuid}` (mpi-client `FhirMpiClientServiceImpl.java:775-779`) |
| 30 | PR 10 `CONFIGURATION.md:185` says `mpi-client.endpoint.match.addr` shows registry candidates, set on 44 only | No code reads it. It is set on instances 18 and 44, to `https://openhimcore.test.sedish.net/CR/match`, not the production host (read over REST, 2026-12-04) |
| 31 | PR 10 `CONFIGURATION.md:152-167` inserts into column `patient_identifier_type` | The column is `patient_identifier_type_id` (fhir2 `liquibase.xml:934`), so the SQL as written fails |
| 32 | PR 10 `CONFIGURATION.md:192` says an empty `mpi-client.goldenRecordUuid` stores no golden id | An empty value is replaced by the built-in default, and golden records are detected by their links (`MpiClientConfiguration.java:122-133`, `GoldenRecords.java:35-48`) |
| 33 | sedish-fhir-pipeline `models/fhir/patient.sql:122-125` says the loader uses a conditional PUT | It sends `PUT Patient/{id}` (`loader/push_to_openhim.py:220`) |
| 34 | fhir-router-mediator `README.md` says only clinical resources go to the SHR, and that the SHR rewrites subjects to the golden record | Patients are included (`src/router.js:165`). The deployed SHR (`mpiLinkOnly: true`) rewrites subjects only in the summary reply |
