This page lists the known limitations of the components this guide covers: places where what a component sends or
accepts departs from FHIR R4, from this guide's profiles, or from what another component expects. Implementers
SHOULD take them into account when they build or connect a system. Each limitation is expected to be resolved in a
later version of the component concerned, and this guide will be updated when it is.

### FHIR conformance {#fhir-conformance}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 1 | dateTimes are sent without a timezone (for example `2026-11-20T10:15:00`), including `Observation.issued`, which is an `instant` | Consolidated pipeline | Not valid FHIR when a time is present. HAPI accepts them; a strict validator rejects them. This guide's examples include an offset. |
| 2 | Missing source values are sent as JSON `null` (for example `"address": null`) | Consolidated pipeline | Not valid FHIR JSON. Empty address and birthplace parts are the most common case. |
| 3 | Coded values carry an OpenMRS concept uuid with no `system` | Consolidated pipeline | Codes cannot be bound to a value set or translated. |
| 4 | Retraction sets `status = entered-in-error` on every resource type, including Condition and AllergyIntolerance, which have no `status` element | Consolidated pipeline | Those retractions are not valid FHIR, and the retracted condition or allergy can remain in the summary. |
| 5 | The summary Bundle's entries are bare resources, without `fullUrl` or `resource` | Shared Health Record | Not a valid FHIR document Bundle and not IPS-conformant. This guide describes the summary on [Transactions](api.html#consolidated-summary) instead of profiling it. |
| 6 | Transaction Bundles carry no `entry.fullUrl` | Consolidated pipeline, FHIR router, Shared Health Record | FHIR R4 validators report each entry as an error, and relative references inside the Bundle cannot be resolved against it. HAPI accepts them. This guide's examples include a `fullUrl`. |
| 7 | The router's reply is not a conformant `transaction-response`: it has one entry per Patient plus one for the SHR | FHIR router | Clients cannot match reply entries to request entries. |

### Identity {#identity}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 8 | A failed Patient PUT is logged and not retried | iSantePlus EMR | OpenCR does not have the record until the next save, or until the consolidated path sends it. |
| 9 | The EMR exports the Patient in a background thread after the database commit | iSantePlus EMR | A page that resolves the golden id right after saving can run before OpenCR has answered. |
| 10 | OpenCR's reply to a write carries a `refer` link only when the record is new; the CRUID tag is always present | OpenCR | A client that relies on the `refer` link SHALL, on an update, re-read the record or search by source key. The EMR reads the CRUID tag first. |
| 11 | The golden-record tag has no system, and some readers detect golden records by its code alone | OpenCR, Shared Health Record, xds-sender | Any tag with that code is taken for a golden record by those readers. The EMR's registry search goes by link direction first. |
| 12 | The similar-patient search sends identifier system and value in reverse order | iSantePlus EMR | Identifier criteria in that search match nothing. |
| 13 | The phone can be sent twice | iSantePlus EMR | `telecom` holds a duplicate when two sources name the same person attribute. |
| 14 | Code PC is sent only where its identifier system has been configured by hand | iSantePlus EMR | Elsewhere, Code PC does not reach OpenCR. |
| 15 | An EMR update replaces the stored `meta.tag` array, because OpenCR replaces every array an update carries | iSantePlus EMR, OpenCR | The pipeline's MSPP site and source tags are dropped at each EMR save, so the registry search often shows no site for a record. |
| 16 | The EMR skips an export while one for the same patient is still running | iSantePlus EMR | The registration encounter's export, which carries the birthplace and contacts, can be lost. |
| 17 | When the router cannot read the existing OpenCR record (timeout, server error, authentication failure), it replaces the record | FHIR router | An EMR-written record can be replaced by the pipeline's version. |

### Consolidated path {#consolidated-path}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 18 | A failed push does not mark the cycle as pending | Consolidated pipeline | Nothing is resent until a source row changes again. |
| 19 | When the SHR call fails, the Patients already written to OpenCR are not undone | FHIR router | The router replies 502 and the pipeline resends the whole Bundle later. The Patient PUTs are idempotent, but OpenCR and the SHR disagree until the resend succeeds. |
| 20 | Observation, MedicationRequest and Immunization can reference a voided Encounter | Consolidated pipeline | HAPI creates an empty placeholder Encounter instead of failing. |
| 21 | Locations are sent after the clinical Bundles of each cycle | Consolidated pipeline | On a first load, HAPI creates an empty placeholder Location, which the Location Bundle fills later. |
| 22 | Condition and MedicationRequest ids are derived from their content | Consolidated pipeline | Editing a diagnosis date creates a new Condition. Two prescriptions of one drug in one encounter become one. |
| 23 | Patients are sent to the SHR with their full demographics, which the SHR then removes | FHIR router | Demographics cross the `/SHR/fhir` channel although the SHR does not keep them. |
| 24 | The pipeline sends every site the Consolidé database holds, not only the participating sites | Consolidated pipeline | Records from test or demonstration sites can reach OpenCR and the SHR, where OpenCR can match them to real patients. |
| 25 | The site-to-Consolidé synchronisation is outside this guide | Site synchronisation | Its timing, failure handling and authentication are not specified here. |

### Summary retrieval {#summary-retrieval}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 26 | Where an EMR fetches the summary through xds-sender rather than the ips module, it looks the patient up by iSantePlus ID | iSantePlus EMR | iSantePlus IDs repeat across sites, so the summary can belong to someone else. |
| 27 | `GET /SHR/ips/Patient/cruid/{id}` returns 200 with an empty Bundle when nothing is found; the other routes return 404 | Shared Health Record | Callers SHALL check for an empty Bundle. |
| 28 | The summary finds clinical data only where the OpenCR source record id equals the Patient id the clinical data references | Shared Health Record | Both feeds SHALL use the OpenMRS person uuid as `Patient.id`. |
| 29 | The SHR links a Patient to the golden record found by the first of its identifiers that matches, in the order sent, and the pipeline sends site identifiers before the source key | Shared Health Record, Consolidated pipeline | An iSantePlus ID shared by different people at two sites can link the record to the wrong golden record, and the summary then merges two people. |

### OpenHIM and security {#openhim-and-security}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 30 | Every site client has the role `emr`, which `/consolidated/fhir` and `/SHR/fhir` also allow | OpenHIM | Any site's credentials can post pipeline Bundles or write to the SHR. |
| 31 | An EMR whose `isanteplus-<MSPP code>` client is missing from OpenHIM is refused | OpenHIM, iSantePlus EMR | The real-time path does not run for that site, and its patients reach OpenCR only through the consolidated path. Each EMR SHALL have its own client. |
| 32 | The EMRs expose their OpenHIM client credentials without authentication | iSantePlus EMR | Anyone who can reach an EMR can obtain its OpenHIM credentials. The passwords need rotating once this is fixed. |
| 33 | mpi-client logs every global property value, including the OpenHIM password | iSantePlus EMR | Credentials appear in the EMR logs. |
