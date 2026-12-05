// Clinical resources reach the SHR only through the consolidated pipeline. The EMRs' own clinical push
// (xds-sender XDS.b to the retired national XDS.b repository) is not part of SEDISH roaming care.

Profile: SEDISHLocation
Parent: Location
Id: sedish-location
Title: "SEDISH Location (site)"
Description: "An iSantePlus site, built by the pipeline from Consolidé `locations`. One per MSPP facility code; all of them are re-sent on every pipeline cycle. Its id is not the EMR's Location uuid."
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Un site iSantePlus, construit par le pipeline à partir de `locations` de Consolidé. Une par code d'établissement MSPP ; toutes sont renvoyées à chaque cycle du pipeline. Son id n'est pas l'uuid de la Location du DME."
* id 1..1 MS
* id ^short = "MSPP code, prefixed with id- when all digits (e.g. id-00001)"
* name 1..1 MS
* status MS
* address MS
* address.extension ^comment = "The section communale, when known, in the OpenMRS extension `http://fhir.openmrs.org/ext/address` (sub-extension `#address3`)."
* identifier ^comment = "Not populated by SEDISH senders."
* partOf ^comment = "Not populated by SEDISH senders."

Profile: SEDISHVisit
Parent: Encounter
Id: sedish-visit
Title: "SEDISH Visit"
Description: "An OpenMRS visit, sent as an Encounter tagged `visit` the way OpenMRS fhir2 does it. Encounters of the visit point to it through `partOf`."
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Une visite OpenMRS, envoyée comme un Encounter étiqueté `visit` à la manière d'OpenMRS fhir2. Les Encounters de la visite pointent vers elle par `partOf`."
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
* type ^comment = "Not populated by SEDISH senders."
* participant ^comment = "Not populated by SEDISH senders."

Profile: SEDISHEncounter
Parent: Encounter
Id: sedish-encounter
Title: "SEDISH Encounter"
Description: "An OpenMRS encounter, tagged `encounter` as OpenMRS fhir2 does."
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Une rencontre OpenMRS, étiquetée `encounter` comme le fait OpenMRS fhir2."
* insert SiteTagged
* meta.tag contains encounterTag 1..1 MS
* meta.tag[encounterTag].system = $encounter-tag (exactly)
* meta.tag[encounterTag].code = #encounter (exactly)
* id 1..1 MS
* id ^short = "OpenMRS encounter uuid"
* status MS
* status ^comment = "SEDISH senders always send finished."
* class = $v3-ActCode#AMB
* type MS
* type.coding.system ^comment = "Not populated by SEDISH senders: the code is an OpenMRS uuid with no system (see Known Issues)."
* type.coding.code ^short = "OpenMRS encounter type uuid"
* insert PatientRef(subject)
* period 1..1 MS
* period.start 1..1 MS
* period.end ^comment = "Not populated by SEDISH senders."
* location MS
* location.location only Reference(SEDISHLocation)
* partOf MS
* partOf only Reference(SEDISHVisit)
* participant ^comment = "Not populated by SEDISH senders."
* serviceProvider ^comment = "Not populated by SEDISH senders."

Profile: SEDISHObservation
Parent: Observation
Id: sedish-observation
Title: "SEDISH Observation"
Description: """
An OpenMRS obs. Obs groups become an Observation with `hasMember`. Demographic and
social concepts that duplicate Patient data, and the obs groups the pipeline turns into Immunization and
MedicationStatement, are not sent. Numeric values carry no unit.
"""
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Une obs OpenMRS. Les groupes d'obs deviennent une Observation avec `hasMember`. Les concepts\ndémographiques et sociaux qui dupliquent des données du Patient, ainsi que les groupes d'obs que le pipeline transforme en Immunization et\nMedicationStatement, ne sont pas envoyés. Les valeurs numériques n'ont pas d'unité."
* insert SiteTagged
* id 1..1 MS
* id ^short = "OpenMRS obs uuid"
* status MS
* status ^comment = "SEDISH senders always send final."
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
* valueQuantity.unit ^comment = "Not populated by SEDISH senders: numeric values carry no unit (see Known Issues)."
* valueQuantity.system ^comment = "Not populated by SEDISH senders: numeric values carry no unit (see Known Issues)."
* valueQuantity.code ^comment = "Not populated by SEDISH senders: numeric values carry no unit (see Known Issues)."
* hasMember MS
* hasMember only Reference(SEDISHObservation)
* performer ^comment = "Not populated by SEDISH senders."
* referenceRange ^comment = "Not populated by SEDISH senders."
* interpretation ^comment = "Not populated by SEDISH senders."

Profile: SEDISHCondition
Parent: Condition
Id: sedish-condition
Title: "SEDISH Condition"
Description: "A diagnosis from iSantePlus's derived `diagnosis` table, as an encounter diagnosis. The id is derived from its content, so a changed diagnosis date produces a new Condition."
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Un diagnostic issu de la table dérivée `diagnosis` d'iSantePlus, en tant que diagnostic de rencontre. L'id est dérivé de son contenu : une date de diagnostic modifiée produit donc une nouvelle Condition."
* insert SiteTagged
* id 1..1 MS
* id ^short = "cond- + MD5 of site, encounter, location, group, code and date"
* clinicalStatus 1..1 MS
* clinicalStatus MS
* clinicalStatus ^comment = "SEDISH senders always send active."
* verificationStatus 1..1 MS
* verificationStatus ^short = "provisional when suspected, else confirmed"
* category 1..1 MS
* category MS
* category ^comment = "SEDISH senders always send encounter-diagnosis."
* insert OpenMRSConceptCode(code)
* insert PatientRef(subject)
* encounter ^comment = "Not populated by SEDISH senders."
* recordedDate 1..1 MS

Profile: SEDISHAllergyIntolerance
Parent: AllergyIntolerance
Id: sedish-allergyintolerance
Title: "SEDISH AllergyIntolerance"
Description: "An OpenMRS allergy. Coded allergens carry the concept uuid; non-coded allergens are sent as `code.text` only."
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Une allergie OpenMRS. Les allergènes codés portent l'uuid du concept ; les allergènes non codés sont envoyés uniquement en `code.text`."
* insert SiteTagged
* id 1..1 MS
* clinicalStatus MS
* clinicalStatus ^comment = "SEDISH senders always send active."
* verificationStatus MS
* verificationStatus ^comment = "SEDISH senders always send confirmed."
* type MS
* type ^comment = "SEDISH senders always send allergy."
* category 1..1 MS
* code 1..1 MS
* code.coding.system ^comment = "Not populated by SEDISH senders: the code is an OpenMRS uuid with no system (see Known Issues)."
* code.coding.code ^short = "OpenMRS concept uuid"
* insert PatientRef(patient)
* recordedDate MS
* reaction MS
* reaction.manifestation.coding.system ^comment = "Not populated by SEDISH senders: the code is an OpenMRS uuid with no system (see Known Issues)."
* note MS
* criticality ^comment = "Not populated by SEDISH senders."
* recorder ^comment = "Not populated by SEDISH senders."

Profile: SEDISHMedicationRequest
Parent: MedicationRequest
Id: sedish-medicationrequest
Title: "SEDISH MedicationRequest"
Description: "A prescription from iSantePlus's derived `patient_prescription` table. The drug is coded with the local iSantePlus drug id. Two prescriptions of the same drug in one encounter at one location get the same id."
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Une prescription issue de la table dérivée `patient_prescription` d'iSantePlus. Le médicament est codé avec l'id local du médicament iSantePlus. Deux prescriptions du même médicament dans une même rencontre et un même lieu reçoivent le même id."
* insert SiteTagged
* id 1..1 MS
* id ^short = "medreq- + MD5 of site, encounter, location and drug"
* status MS
* status ^comment = "SEDISH senders always send active."
* intent MS
* intent ^comment = "SEDISH senders always send order."
* priority MS
* priority ^comment = "SEDISH senders always send routine."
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
* requester ^comment = "Not populated by SEDISH senders."

Profile: SEDISHMedicationStatement
Parent: MedicationStatement
Id: sedish-medicationstatement
Title: "SEDISH MedicationStatement"
Description: "A medication recorded on a form as an obs group (concepts 1442, 163711, 1281, 160741), recomposed by the pipeline. Dosage is a text join of strength, frequency and duration."
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Un médicament enregistré sur un formulaire comme groupe d'obs (concepts 1442, 163711, 1281, 160741), recomposé par le pipeline. La posologie est une concaténation textuelle du dosage, de la fréquence et de la durée."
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
* context ^comment = "Not populated by SEDISH senders."

Profile: SEDISHImmunization
Parent: Immunization
Id: sedish-immunization
Title: "SEDISH Immunization"
Description: "A vaccination recorded as an obs group (concepts 1421 or 509165705 with a vaccine in concept 984), recomposed by the pipeline."
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Une vaccination enregistrée comme groupe d'obs (concepts 1421 ou 509165705 avec un vaccin dans le concept 984), recomposée par le pipeline."
* insert SiteTagged
* id 1..1 MS
* id ^short = "uuid of the obs group"
* status MS
* status ^comment = "SEDISH senders always send completed."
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
What the consolidated pipeline POSTs to OpenHIM `/consolidated/fhir`. Every entry
is a plain `PUT {type}/{id}` with no `fullUrl`; references between entries are literal `Type/id`. Each cycle sends
pages of up to 100 changed Patients, then one bundle per patient with changed clinical data (that Patient first,
then its changed resources), then every Location.

The FHIR router ignores `Bundle.type`, `entry.fullUrl` and `entry.request`: it rebuilds each entry as `PUT
{type}/{id}`, so a sender has to use client-assigned ids and literal references.
"""
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Ce que le pipeline consolidé envoie par POST à OpenHIM `/consolidated/fhir`. Chaque entrée\nest un simple `PUT {type}/{id}` sans `fullUrl` ; les références entre entrées sont des `Type/id` littéraux. Chaque cycle envoie\ndes pages de 100 Patients modifiés au plus, puis un bundle par patient ayant des données cliniques modifiées (ce Patient d'abord,\npuis ses ressources modifiées), puis chaque Location.\n\nLe routeur FHIR ignore `Bundle.type`, `entry.fullUrl` et `entry.request` : il reconstruit chaque entrée en `PUT\n{type}/{id}`, de sorte qu'un émetteur doit utiliser des ids attribués par le client et des références littérales."
* type = #transaction
* entry 1..* MS
* entry.fullUrl ^comment = "The pipeline sends no fullUrl, which FHIR R4 validators report as an error (see Known Issues). The examples carry one so that they validate."
* entry.resource 1..1 MS
* entry.resource only SEDISHPatientConsolidated or SEDISHLocation or SEDISHVisit or SEDISHEncounter or SEDISHObservation or SEDISHCondition or SEDISHAllergyIntolerance or SEDISHMedicationRequest or SEDISHMedicationStatement or SEDISHImmunization
* entry.request 1..1 MS
* entry.request.method = #PUT
* entry.request.url 1..1 MS
* entry.request.url ^short = "{resourceType}/{id}"
