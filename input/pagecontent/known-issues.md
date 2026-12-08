This page lists the known limitations of the components this guide covers: places where what a component sends or
accepts departs from FHIR R4, from this guide's profiles, or from what another component expects. Implementers
SHOULD take them into account when they build or connect a system. Each limitation is expected to be resolved in a
later version of the component concerned, and this guide will be updated when it is.

### FHIR conformance {#fhir-conformance}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 1 | dateTimes are sent without a timezone (for example `2026-11-20T10:15:00`), including `Observation.issued`, which is an `instant` | Consolidated pipeline | Not valid FHIR when a time is present. HAPI accepts them; a strict validator rejects them. This guide's examples include an offset. |
| 2 | Missing source values are sent as JSON `null` (for example `"address": null`) | Consolidated pipeline | Not valid FHIR JSON. Empty address and birthplace parts are the most common case. |
| 3 | Concept and encounter-type codes carry an OpenMRS concept uuid with no `system` (drug codes carry one) | Consolidated pipeline | Codes cannot be bound to a value set or translated. Where the concept has no uuid, the code is the concept id padded with `A`s. |
| 4 | Retraction, where it is switched on, sets `status = entered-in-error` on every clinical resource type, including Condition and AllergyIntolerance, which have no `status` element | Consolidated pipeline | Those retractions are not valid FHIR, and the retracted condition or allergy can remain in the summary. |
| 5 | The summary Bundle's entries are bare resources, without `fullUrl` or `resource` | Shared Health Record | Not a valid FHIR document Bundle and not IPS-conformant. This guide describes the summary on [Transactions](api.html#consolidated-summary) instead of profiling it. |
| 6 | Transaction Bundles carry no `entry.fullUrl`. The SHR forwards a posted Bundle as sent; the entries it adds itself have none | Consolidated pipeline, FHIR router, Shared Health Record | FHIR R4 validators report each entry as an error, and relative references inside the Bundle cannot be resolved against it. HAPI accepts them. This guide's examples include a `fullUrl`. |
| 7 | The router's reply is not a conformant `transaction-response`: it has one entry per distinct Patient, plus one for the SHR when the Bundle has clinical resources, and none for the clinical resources | FHIR router | Clients cannot match reply entries to request entries when a Bundle carries clinical resources or repeats a Patient. |

### Identity {#identity}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 8 | A failed Patient PUT is logged and not retried | iSantePlus EMR | OpenCR does not have the record until the next save, or until the consolidated path sends it. |
| 9 | The EMR exports the Patient in a background thread after the database commit | iSantePlus EMR | A page that resolves the golden id right after saving can run before OpenCR has answered. |
| 10 | OpenCR's reply to a write carries a `refer` link only when the source record is new, whether or not its golden record is; the CRUID tag is present on every successful reply, which is always HTTP 200, creates included | OpenCR | A client that relies on the `refer` link SHALL, on an update, re-read the record or search by source key. The EMR reads the CRUID tag first. |
| 11 | The golden-record tag has no system, and some readers detect golden records by its code alone | OpenCR, Shared Health Record, xds-sender | Any tag with that code is taken for a golden record by those readers. xds-sender also looks only at the first tag, so it misses a golden record whose golden tag is not first. The EMR goes by link direction first. |
| 12 | The similar-patient search sends no site identifiers, and sends the biometric subject id with the value where the system belongs and an identifier type name where the value belongs | iSantePlus EMR | The search cannot find a patient by identifier. |
| 13 | The phone can be sent twice | iSantePlus EMR | `telecom` holds a duplicate when the phone attribute is also fhir2's contact-point attribute. |
| 14 | Code PC is sent only where its identifier system has been configured by hand | iSantePlus EMR | Elsewhere, Code PC does not reach OpenCR. |
| 15 | OpenCR adds its clientid tag to every submission and then replaces the stored `meta.tag` array with the submitted one | OpenCR | The pipeline's MSPP site and source tags are dropped at each EMR save, so the registry search often shows no site for a record. |
| 16 | The EMR drops, rather than queues, an export that starts while one for the same patient is still running | iSantePlus EMR | A change saved during an export, such as an encounter with observations from a registration form, does not reach OpenCR until the next save. |
| 17 | When the router's read of the existing OpenCR record returns anything but a Patient (timeout, server error, 401 or 403, 404), it replaces the record | FHIR router | An EMR-written record can be replaced by the pipeline's version. |

### Consolidated path {#consolidated-path}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 18 | A push that fails at the HTTP level does not mark the cycle as pending | Consolidated pipeline | Nothing is resent until some source row changes; the next run then sends the failed rows too. |
| 19 | When any downstream call fails, the Patients already written to OpenCR are not undone | FHIR router | The router replies 502. OpenCR and the SHR disagree until the Bundle is sent again. |
| 20 | Observation, MedicationRequest and Immunization can reference a voided Encounter, and an Encounter a voided visit | Consolidated pipeline | HAPI creates an empty placeholder Encounter instead of failing. |
| 21 | Locations are sent after the clinical Bundles of each cycle | Consolidated pipeline | On a first load, HAPI creates an empty placeholder Location, which the Location Bundle fills later. |
| 22 | Condition ids are derived from the site, encounter, diagnosis code and date; MedicationRequest ids from the site, encounter and drug | Consolidated pipeline | Editing a diagnosis code or date creates a new Condition, and the old one stays (Known Issue 25). Two prescriptions of one drug in one encounter become one. |
| 23 | Patients are sent to the SHR with their full demographics, which the SHR then removes | FHIR router | Demographics cross the `/SHR/fhir` channel although the SHR does not keep them. |
| 24 | The pipeline sends every site the Consolidé database holds, not only the participating sites | Consolidated pipeline | Records from test or demonstration sites can reach OpenCR and the SHR, where OpenCR can match them to real patients. |
| 25 | A record voided at the source is never withdrawn. The pipeline keeps it in its FHIR tables, and the retraction step, which compares the SHR against those tables, finds nothing to retract | Consolidated pipeline | Voided observations, encounters, allergies and conditions, and a Condition that a corrected diagnosis replaced, stay in the SHR and in the summary. A voided patient stays active in OpenCR. |

### Summary retrieval {#summary-retrieval}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 26 | Where an EMR fetches the summary through xds-sender rather than the ips module, it looks the patient up by iSantePlus ID | iSantePlus EMR | iSantePlus IDs repeat across sites, so the summary can belong to someone else. |
| 27 | `GET /SHR/ips/Patient/cruid/{id}` returns 200 with an empty Bundle when nothing is found; the other routes return 404 | Shared Health Record | Callers SHALL check for an empty Bundle. |
| 28 | The summary finds clinical data only where the OpenCR source record id equals the Patient id the clinical data references | Shared Health Record | Both feeds SHALL use the OpenMRS person uuid as `Patient.id`. |
| 29 | The SHR links a Patient to the golden record found by the first of its identifiers that matches, in the order sent, and the pipeline sends identifiers in no set order | Shared Health Record, Consolidated pipeline | An iSantePlus ID shared by different people at two sites can link the record to the wrong golden record, and the SHR's `$summary` operation then merges two people. `/SHR/ips` is not affected: it resolves the patient in OpenCR on each call. |

### OpenHIM {#openhim-and-security}

| # | Limitation | Component | Effect |
|---|---|---|---|
| 30 | An EMR whose `mpi-client.msg.sendingApplication` does not name an OpenHIM client with an allowed role is refused | OpenHIM, iSantePlus EMR | The real-time path does not run for that site, and its patients reach OpenCR only through the consolidated path. Each EMR SHALL have its own `isanteplus-<MSPP code>` client; OpenHIM does not enforce the name. |
