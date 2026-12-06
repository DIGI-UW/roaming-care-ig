# Identifiers, Tags and Code Systems - SEDISH Roaming Care Implementation Guide v0.1.0

## Identifiers, Tags and Code Systems

### Patient identifier systems

The `http://isanteplus.org/openmrs/fhir2/...` URIs below are the systems the EMRs, the pipeline, OpenCR and the SHR send and match on. They are not resolvable URLs. A change to one SHALL be made in all of these at once:

* the pipeline (`SQLMESH__VARIABLES__*` / `NATIONAL_ID_SYSTEM`, `SOURCE_KEY_SYSTEM`);
* OpenCR `config.json` and `decisionRules.json`;
* the SHR `config.json` (`mpiSystem`, `fpnidSystem`, `isantePlusSystem`);
* every EMR (the `fhir_patient_identifier_system` table and `mpi-client.source.keySystem`).

| | | | |
| :--- | :--- | :--- | :--- |
| [Source key](NamingSystem-SourceKeyNamingSystem.md) | `http://sedish-haiti.org/fhir/source-key` | Yes | `<MSPP site code>-<OpenMRS patient_id>`. The identity of a site-local record in OpenCR (`internalid`) and the SHR (`mpiSystem`). |
| [Biometrics National Reference Code (fpnid)](NamingSystem-BiometricNationalNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code` | Yes, per person | Issued by the national biometric service. OpenCR rule 1 links on it alone. |
| [iSantePlus ID](NamingSystem-ISantePlusIdNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/3-isanteplus-id` | No | Issued per site. |
| [Code National](NamingSystem-CodeNationalNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/5-code-national` | No | Generated locally at each registration. |
| [Code ST](NamingSystem-CodeSTNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/6-code-st` | No |   |
| [Code PC](NamingSystem-CodePCNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/9-code-pc` | No | Sent by an EMR only where its system row was added by hand. |
| Golden record id (CRUID) | none: it is the golden Patient's resource id in OpenCR | Yes, per person | Stored on each EMR as the ECID identifier type (uuid`f54ed6b9-f5b9-4fd5-a588-8f7561a78401`), which is never sent. |

On the EMR, an OpenMRS identifier type is sent only if it has a row in `fhir_patient_identifier_system`. mpi-client drops identifiers without a system. The iSantePlus build of fhir2 provides rows for iSantePlus ID, Code National, Code ST and Biometrics National Reference Code. Without them, the patient still reaches OpenCR, but with only its source key, which leaves OpenCR nothing but demographics to match on. OpenCR rejects a patient only when none of its identifiers is in an `internalid` system, which for an EMR means `registration.msppCode` is blank.

### Tags

| | | | |
| :--- | :--- | :--- | :--- |
| [`http://sedish-haiti.org/fhir/mspp-site`](CodeSystem-mspp-site.md) | MSPP code, e.g.`00001` | Pipeline, on every resource except Location | The site that recorded the resource. The EMR registry search shows it as the record's site. |
| [`http://sedish-haiti.org/fhir/source`](CodeSystem-sedish-source.md) | `consolidated-pipeline` | Pipeline loader | Written by the pipeline. Reconciliation retracts only these. |
| [`http://openclientregistry.org/fhir/clientid`](CodeSystem-opencr-clientid.md) | OpenHIM client id | OpenCR; the router when enriching | Which client wrote the source record. The router uses it to tell an EMR's record from its own. |
| [`http://openclientregistry.org/fhir/cruid`](CodeSystem-opencr-cruid.md) | golden record id | OpenCR, on its reply to a write only (never stored) | The golden record of the returned source record. |
| none | `5c827da5-4858-4f3d-a50c-62ece001efea` | OpenCR, and the SHR on its golden stubs | Marks a golden record. The SHR and xds-sender detect golden records by this code alone; the EMR's mpi-client and registry search go by link direction first (`seealso`on a golden record,`refer`on a site record). |
| [`http://fhir.openmrs.org/ext/encounter-tag`](CodeSystem-openmrs-encounter-tag.md) | `encounter`or`visit` | Pipeline (copying OpenMRS fhir2) | Tells an OpenMRS encounter from a visit. |

### Codes

* **Concepts.** Observation, Condition, AllergyIntolerance, MedicationStatement and Immunization codes are OpenMRS concept uuids, with **no `system`**. The concept uuid is used where it exists; otherwise the code is `concept_id` right-padded with `A` to 36 characters, which is how CIEL-derived uuids are formed. No LOINC, SNOMED CT or CIEL coding is sent, because Consolidé does not carry the concept reference tables. The only UCUM coding is the `d` unit on MedicationRequest's `boundsDuration`; Observation values carry no unit.
* **Drugs.** MedicationRequest uses the local OpenMRS `drug_id` in [`http://isanteplus.org/openmrs/drug`](CodeSystem-isanteplus-drug.md).
* **Encounter types.** The OpenMRS encounter type uuid, with no system.

### Ids and references

| | |
| :--- | :--- |
| Patient | OpenMRS person uuid (the same in the EMR and in Consolidé) |
| Encounter, visit, Observation, AllergyIntolerance | source uuid |
| MedicationStatement, Immunization | uuid of the source obs group |
| Condition | `cond-`+ MD5 of site, encounter, location, group, code and date |
| MedicationRequest | `medreq-`+ MD5 of site, encounter, location and drug |
| Location | MSPP code, prefixed`id-`when it is all digits (`id-00001`) |

Characters outside `[A-Za-z0-9.-]` are replaced by `-`. References are literal and relative (`Patient/{id}`) and never `urn:uuid`, because the router discards `fullUrl`. Clinical resources always reference the site-local Patient, never the golden record.

