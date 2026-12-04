// Clinical data recorded for Marie Exemple at Ste Anne, as the consolidated pipeline sends it.

Instance: location-steanne
InstanceOf: SEDISHLocation
Title: "Ste Anne"
Description: "The Ste Anne site, MSPP code 75101."
Usage: #example
* id = "id-75101"
* name = "Ste Anne"
* status = #active
* address.city = "Port-au-Prince"
* address.state = "Ouest"

Instance: visit-steanne
InstanceOf: SEDISHVisit
Title: "Visit at Ste Anne"
Usage: #example
* id = "026fd525-f798-4521-8ba1-15bc25699b77"
* meta.tag[encounterTag] = $encounter-tag#visit "Visit"
* meta.tag[msppSite] = $mspp-site#75101
* meta.tag[source] = $source-tag#consolidated-pipeline
* status = #finished
* class = $v3-ActCode#AMB
* subject = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* subject.type = "Patient"
* period.start = "2026-11-20T09:40:00-05:00"
* period.end = "2026-11-20T12:05:00-05:00"
* location[0].location = Reference(Location/id-75101) "Ste Anne"
* location[0].location.type = "Location"

Instance: encounter-steanne
InstanceOf: SEDISHEncounter
Title: "Adult follow-up encounter at Ste Anne"
Usage: #example
* id = "084c3a13-8572-45ad-8f95-88c409059687"
* meta.tag[encounterTag] = $encounter-tag#encounter "Encounter"
* meta.tag[msppSite] = $mspp-site#75101
* meta.tag[source] = $source-tag#consolidated-pipeline
* status = #finished
* class = $v3-ActCode#AMB
* type[0].coding[0].code = #204ad066-c5c2-4229-9a62-644bc5617ca2
* type[0].coding[0].display = "Saisie Première visite adulte"
* type[0].text = "Saisie Première visite adulte"
* subject = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* subject.type = "Patient"
* period.start = "2026-11-20T10:15:00-05:00"
* location[0].location = Reference(Location/id-75101) "Ste Anne"
* location[0].location.type = "Location"
* partOf = Reference(Encounter/026fd525-f798-4521-8ba1-15bc25699b77)
* partOf.type = "Encounter"

Instance: observation-weight-steanne
InstanceOf: SEDISHObservation
Title: "Weight"
Usage: #example
* id = "13b9c147-fe21-4885-8687-1e153ca7a89f"
* meta.tag[msppSite] = $mspp-site#75101
* meta.tag[source] = $source-tag#consolidated-pipeline
* status = #final
* category = $obs-category#exam
* code.coding[0].code = #5089AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
* code.coding[0].display = "Weight (kg)"
* code.text = "Weight (kg)"
* subject = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* subject.type = "Patient"
* encounter = Reference(Encounter/084c3a13-8572-45ad-8f95-88c409059687)
* effectiveDateTime = "2026-11-20T10:15:00-05:00"
* issued = "2026-11-20T10:31:12-05:00"
* valueQuantity.value = 61.5

Instance: condition-steanne
InstanceOf: SEDISHCondition
Title: "Tuberculosis diagnosis"
Usage: #example
* id = "cond-8979cc0077452047892132bcee656af0"
* meta.tag[msppSite] = $mspp-site#75101
* meta.tag[source] = $source-tag#consolidated-pipeline
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#confirmed
* category = $condition-category#encounter-diagnosis
* code.coding[0].code = #112141AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
* code.coding[0].display = "Tuberculosis"
* code.text = "Tuberculosis"
* subject = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* subject.type = "Patient"
* recordedDate = "2026-11-20T10:15:00-05:00"

Instance: allergy-steanne
InstanceOf: SEDISHAllergyIntolerance
Title: "Penicillin allergy"
Usage: #example
* id = "a990b793-f292-4ded-9c93-f9191b56ebe3"
* meta.tag[msppSite] = $mspp-site#75101
* meta.tag[source] = $source-tag#consolidated-pipeline
* type = #allergy
* clinicalStatus = $allergy-clinical#active
* verificationStatus = $allergy-verification#confirmed
* category = #medication
* code.coding[0].code = #81724AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
* code.text = "Penicillin"
* patient = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* patient.type = "Patient"
* recordedDate = "2026-11-20T10:20:00-05:00"
* reaction[0].manifestation[0].coding[0].code = #512AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
* reaction[0].manifestation[0].text = "Rash"

Instance: medicationrequest-steanne
InstanceOf: SEDISHMedicationRequest
Title: "Prescription"
Usage: #example
* id = "medreq-9738136e722335da2d854336fbff8676"
* meta.tag[msppSite] = $mspp-site#75101
* meta.tag[source] = $source-tag#consolidated-pipeline
* status = #active
* intent = #order
* priority = #routine
* medicationCodeableConcept.coding[0] = $drug#78
* subject = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* subject.type = "Patient"
* encounter = Reference(Encounter/084c3a13-8572-45ad-8f95-88c409059687)
* authoredOn = "2026-11-20"
* dosageInstruction[0].text = "1 comprimé par jour"
* dosageInstruction[0].timing.repeat.boundsDuration = 30 'd' "d"

Instance: medicationstatement-steanne
InstanceOf: SEDISHMedicationStatement
Title: "Medication recorded on a form"
Usage: #example
* id = "60eb4f70-7aa3-4580-9482-46aeb29ec822"
* meta.tag[msppSite] = $mspp-site#75101
* meta.tag[source] = $source-tag#consolidated-pipeline
* status = #active
* medicationCodeableConcept.coding[0].code = #70116AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
* medicationCodeableConcept.coding[0].display = "Acetaminophen"
* medicationCodeableConcept.text = "Acetaminophen"
* subject = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* subject.type = "Patient"
* effectiveDateTime = "2026-11-20T10:15:00-05:00"
* dosage[0].text = "500 mg | 3 fois par jour | 5 day(s)"

Instance: immunization-steanne
InstanceOf: SEDISHImmunization
Title: "Vaccination"
Usage: #example
* id = "a5694210-e2e2-4768-87a6-f353ff275585"
* meta.tag[msppSite] = $mspp-site#75101
* meta.tag[source] = $source-tag#consolidated-pipeline
* status = #completed
* vaccineCode.coding[0].code = #886AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
* vaccineCode.coding[0].display = "BCG vaccine"
* vaccineCode.text = "BCG vaccine"
* patient = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* patient.type = "Patient"
* occurrenceDateTime = "2026-11-20T10:15:00-05:00"
* encounter = Reference(Encounter/084c3a13-8572-45ad-8f95-88c409059687)
* protocolApplied[0].doseNumberPositiveInt = 1

Instance: consolidated-bundle-steanne
InstanceOf: ConsolidatedTransactionBundle
Title: "Pipeline bundle for Marie Exemple at Ste Anne"
Description: "One per-patient clinical bundle as the pipeline POSTs it to OpenHIM /consolidated/fhir: the Patient first, then the resources that changed since the last cycle. The pipeline sends no `fullUrl`; this example adds one so that it validates."
Usage: #example
* type = #transaction
* entry[0].resource = patient-consolidated-steanne
* entry[0].request.method = #PUT
* entry[0].request.url = "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
* entry[0].fullUrl = "https://openhimcore.haitihie.uwdigi.org/consolidated/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
* entry[1].resource = encounter-steanne
* entry[1].request.method = #PUT
* entry[1].request.url = "Encounter/084c3a13-8572-45ad-8f95-88c409059687"
* entry[1].fullUrl = "https://openhimcore.haitihie.uwdigi.org/consolidated/fhir/Encounter/084c3a13-8572-45ad-8f95-88c409059687"
* entry[2].resource = visit-steanne
* entry[2].request.method = #PUT
* entry[2].request.url = "Encounter/026fd525-f798-4521-8ba1-15bc25699b77"
* entry[2].fullUrl = "https://openhimcore.haitihie.uwdigi.org/consolidated/fhir/Encounter/026fd525-f798-4521-8ba1-15bc25699b77"
* entry[3].resource = observation-weight-steanne
* entry[3].request.method = #PUT
* entry[3].request.url = "Observation/13b9c147-fe21-4885-8687-1e153ca7a89f"
* entry[3].fullUrl = "https://openhimcore.haitihie.uwdigi.org/consolidated/fhir/Observation/13b9c147-fe21-4885-8687-1e153ca7a89f"
* entry[4].resource = allergy-steanne
* entry[4].request.method = #PUT
* entry[4].request.url = "AllergyIntolerance/a990b793-f292-4ded-9c93-f9191b56ebe3"
* entry[4].fullUrl = "https://openhimcore.haitihie.uwdigi.org/consolidated/fhir/AllergyIntolerance/a990b793-f292-4ded-9c93-f9191b56ebe3"
* entry[5].resource = condition-steanne
* entry[5].request.method = #PUT
* entry[5].request.url = "Condition/cond-8979cc0077452047892132bcee656af0"
* entry[5].fullUrl = "https://openhimcore.haitihie.uwdigi.org/consolidated/fhir/Condition/cond-8979cc0077452047892132bcee656af0"
