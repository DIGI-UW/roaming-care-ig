// Clinical resources reach the SHR only through the consolidated pipeline. The EMRs' own clinical push
// (xds-sender XDS.b to the retired sedish.net) is not part of SEDISH roaming care.

Profile: SEDISHLocation
Parent: Location
Id: sedish-location
Title: "SEDISH Location (site)"
Description: "An iSantePlus site, built by the pipeline from Consolidé `locations` (`models/fhir/location.sql`). One per MSPP facility code; all of them are re-sent on every pipeline cycle. Its id is not the EMR's Location uuid."
* id 1..1 MS
* id ^short = "MSPP code, prefixed with id- when all digits (e.g. id-75101)"
* name 1..1 MS
* status MS
* address MS
* address.extension ^comment = "The section communale, when known, in the OpenMRS extension `http://fhir.openmrs.org/ext/address` (sub-extension `#address3`)."
* identifier 0..0
* partOf 0..0

Profile: SEDISHVisit
Parent: Encounter
Id: sedish-visit
Title: "SEDISH Visit"
Description: "An OpenMRS visit, sent as an Encounter tagged `visit` the way OpenMRS fhir2 does it (`models/fhir/visit.sql`). Encounters of the visit point to it through `partOf`."
* insert SiteTagged
* meta.tag contains encounterTag 1..1 MS
* meta.tag[encounterTag].system = $encounter-tag (exactly)
* meta.tag[encounterTag].code = #visit (exactly)
* id 1..1 MS
* id ^short = "OpenMRS visit uuid"
* status MS
* status ^short = "finished when the visit has a stop date, else in-progress"
* class = $v3-ActCode#AMB
* insert PatientRef(subject)
* period 1..1 MS
* period.start 1..1 MS
* location MS
* location.location only Reference(SEDISHLocation)
* type 0..0
* participant 0..0

Profile: SEDISHEncounter
Parent: Encounter
Id: sedish-encounter
Title: "SEDISH Encounter"
Description: "An OpenMRS encounter, tagged `encounter` as OpenMRS fhir2 does (`models/fhir/encounter.sql`)."
* insert SiteTagged
* meta.tag contains encounterTag 1..1 MS
* meta.tag[encounterTag].system = $encounter-tag (exactly)
* meta.tag[encounterTag].code = #encounter (exactly)
* id 1..1 MS
* id ^short = "OpenMRS encounter uuid"
* status = #finished
* class = $v3-ActCode#AMB
* type MS
* type.coding.system 0..0
* type.coding.code ^short = "OpenMRS encounter type uuid"
* insert PatientRef(subject)
* period 1..1 MS
* period.start 1..1 MS
* period.end 0..0
* location MS
* location.location only Reference(SEDISHLocation)
* partOf MS
* partOf only Reference(SEDISHVisit)
* participant 0..0
* serviceProvider 0..0

Profile: SEDISHObservation
Parent: Observation
Id: sedish-observation
Title: "SEDISH Observation"
Description: """
An OpenMRS obs (`models/fhir/observation.sql`). Obs groups become an Observation with `hasMember`. Demographic and
social concepts that duplicate Patient data, and the obs groups the pipeline turns into Immunization and
MedicationStatement, are not sent (`seeds/ref_excluded_obs_concepts.csv`). Numeric values carry no unit.
"""
* insert SiteTagged
* id 1..1 MS
* id ^short = "OpenMRS obs uuid"
* status = #final
* category 1..1 MS
* category from http://hl7.org/fhir/ValueSet/observation-category (required)
* category ^short = "laboratory, procedure, exam or survey, from the concept class"
* insert OpenMRSConceptCode(code)
* insert PatientRef(subject)
* encounter MS
* encounter only Reference(SEDISHEncounter)
* effective[x] only dateTime
* effective[x] 1..1 MS
* issued MS
* value[x] MS
* valueQuantity.unit 0..0
* valueQuantity.system 0..0
* valueQuantity.code 0..0
* hasMember MS
* hasMember only Reference(SEDISHObservation)
* performer 0..0
* referenceRange 0..0
* interpretation 0..0

Profile: SEDISHCondition
Parent: Condition
Id: sedish-condition
Title: "SEDISH Condition"
Description: "A diagnosis from iSantePlus's derived `diagnosis` table (`models/fhir/condition.sql`), as an encounter diagnosis. The id is derived from its content, so a changed diagnosis date produces a new Condition."
* insert SiteTagged
* id 1..1 MS
* id ^short = "cond- + MD5 of site, encounter, location, group, code and date"
* clinicalStatus 1..1 MS
* clinicalStatus = $condition-clinical#active
* verificationStatus 1..1 MS
* verificationStatus ^short = "provisional when suspected, else confirmed"
* category 1..1 MS
* category = $condition-category#encounter-diagnosis
* insert OpenMRSConceptCode(code)
* insert PatientRef(subject)
* encounter 0..0
* recordedDate 1..1 MS

Profile: SEDISHAllergyIntolerance
Parent: AllergyIntolerance
Id: sedish-allergyintolerance
Title: "SEDISH AllergyIntolerance"
Description: "An OpenMRS allergy (`models/fhir/allergy_intolerance.sql`). Coded allergens carry the concept uuid; non-coded allergens are sent as `code.text` only."
* insert SiteTagged
* id 1..1 MS
* clinicalStatus = $allergy-clinical#active
* verificationStatus = $allergy-verification#confirmed
* type = #allergy
* category 1..1 MS
* code 1..1 MS
* code.coding.system 0..0
* code.coding.code ^short = "OpenMRS concept uuid"
* insert PatientRef(patient)
* recordedDate MS
* reaction MS
* reaction.manifestation.coding.system 0..0
* note MS
* criticality 0..0
* recorder 0..0

Profile: SEDISHMedicationRequest
Parent: MedicationRequest
Id: sedish-medicationrequest
Title: "SEDISH MedicationRequest"
Description: "A prescription from iSantePlus's derived `patient_prescription` table (`models/fhir/medication_request.sql`). The drug is coded with the local iSantePlus drug id. Two prescriptions of the same drug in one encounter at one location get the same id."
* insert SiteTagged
* id 1..1 MS
* id ^short = "medreq- + MD5 of site, encounter, location and drug"
* status = #active
* intent = #order
* priority = #routine
* medication[x] only CodeableConcept
* medicationCodeableConcept 1..1 MS
* medicationCodeableConcept.coding 1..1 MS
* medicationCodeableConcept.coding.system = $drug (exactly)
* insert PatientRef(subject)
* encounter MS
* encounter only Reference(SEDISHEncounter)
* authoredOn 1..1 MS
* dosageInstruction MS
* dosageInstruction.text MS
* dosageInstruction.timing.repeat.boundsDuration MS
* requester 0..0

Profile: SEDISHMedicationStatement
Parent: MedicationStatement
Id: sedish-medicationstatement
Title: "SEDISH MedicationStatement"
Description: "A medication recorded on a form as an obs group (concepts 1442, 163711, 1281, 160741), recomposed by the pipeline (`models/fhir/medication_statement.sql`). Dosage is a text join of strength, frequency and duration."
* insert SiteTagged
* id 1..1 MS
* id ^short = "uuid of the obs group"
* status MS
* status ^short = "completed for history groups (1281, 160741), else active"
* medication[x] only CodeableConcept
* insert OpenMRSConceptCode(medicationCodeableConcept)
* insert PatientRef(subject)
* effective[x] only dateTime
* effective[x] 1..1 MS
* dosage MS
* dosage.text MS
* reasonCode MS
* context 0..0

Profile: SEDISHImmunization
Parent: Immunization
Id: sedish-immunization
Title: "SEDISH Immunization"
Description: "A vaccination recorded as an obs group (concepts 1421 or 509165705 with a vaccine in concept 984), recomposed by the pipeline (`models/fhir/immunization.sql`)."
* insert SiteTagged
* id 1..1 MS
* id ^short = "uuid of the obs group"
* status = #completed
* insert OpenMRSConceptCode(vaccineCode)
* insert PatientRef(patient)
* occurrence[x] only dateTime
* occurrenceDateTime 1..1 MS
* encounter MS
* encounter only Reference(SEDISHEncounter)
* protocolApplied MS
* protocolApplied.doseNumber[x] only positiveInt

Profile: ConsolidatedTransactionBundle
Parent: Bundle
Id: consolidated-transaction-bundle
Title: "Consolidated pipeline transaction Bundle"
Description: """
What the consolidated pipeline POSTs to OpenHIM `/consolidated/fhir` (`loader/push_to_openhim.py`). Every entry
is a plain `PUT {type}/{id}` with no `fullUrl`; references between entries are literal `Type/id`. Each cycle sends
pages of up to 100 changed Patients, then one bundle per patient with changed clinical data (that Patient first,
then its changed resources), then every Location.

The FHIR router ignores `Bundle.type`, `entry.fullUrl` and `entry.request`: it rebuilds each entry as `PUT
{type}/{id}`, so a sender has to use client-assigned ids and literal references.
"""
* type = #transaction
* entry 1..* MS
* entry.fullUrl ^comment = "The pipeline sends no fullUrl, which FHIR R4 validators report as an error (see Known Issues). The examples carry one so that they validate."
* entry.resource 1..1 MS
* entry.resource only SEDISHPatientConsolidated or SEDISHLocation or SEDISHVisit or SEDISHEncounter or SEDISHObservation or SEDISHCondition or SEDISHAllergyIntolerance or SEDISHMedicationRequest or SEDISHMedicationStatement or SEDISHImmunization
* entry.request 1..1 MS
* entry.request.method = #PUT
* entry.request.url 1..1 MS
* entry.request.url ^short = "{resourceType}/{id}"
