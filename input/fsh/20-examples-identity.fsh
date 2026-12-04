// One fictional patient, Marie Exemple, registered at Ste Anne (MSPP 75101, OpenMRS patient_id 1234) and later
// at Sainte Claire d'Assise (MSPP 54111, patient_id 5678). OpenCR links both site records to one golden record.
// Values are invented. Times carry the Haiti offset; see Known Issues for what the pipeline sends today.

Instance: patient-emr-steanne
InstanceOf: SEDISHPatientEMR
Title: "Marie Exemple at Ste Anne, as the EMR sends it"
Description: "PUT /CR/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb from the Ste Anne EMR (OpenHIM client isanteplus-75101), right after registration."
Usage: #example
* id = "93f54453-8b22-4fb9-af60-ac887fead6fb"
* active = true
* identifier[isantePlusId].use = #official
* identifier[isantePlusId].type.coding.code = #05a29f94-c0ed-11e2-94be-8c13b969e334
* identifier[isantePlusId].type.text = "iSantePlus ID"
* identifier[isantePlusId].system = $isanteplus-id
* identifier[isantePlusId].value = "1012R"
* identifier[codeNational].use = #usual
* identifier[codeNational].type.coding.code = #9fb4533d-4fd5-4276-875b-2ab41597f5dd
* identifier[codeNational].type.text = "Code National"
* identifier[codeNational].system = $code-national
* identifier[codeNational].value = "EM0314A"
* identifier[biometricNational].use = #usual
* identifier[biometricNational].type.coding.code = #5a597bcc-26ad-11e8-b467-0ed5f89f718b
* identifier[biometricNational].type.text = "Biometrics National Reference Code"
* identifier[biometricNational].system = $biometric-national
* identifier[biometricNational].value = "FP-000418273"
* identifier[sourceKey].use = #official
* identifier[sourceKey].type.text = "SEDISH Source Key"
* identifier[sourceKey].system = $source-key
* identifier[sourceKey].value = "75101-1234"
* name[0].use = #official
* name[0].family = "Exemple"
* name[0].given[0] = "Marie"
* gender = #female
* birthDate = "1990-03-14"
* deceasedBoolean = false
* address[0].use = #home
* address[0].state = "Ouest"
* address[0].city = "Port-au-Prince"
* address[0].country = "Haïti"
* address[0].extension[0].url = "http://fhir.openmrs.org/ext/address"
* address[0].extension[0].extension[0].url = "http://fhir.openmrs.org/ext/address#address1"
* address[0].extension[0].extension[0].valueString = "Bas Peu de Chose"
* address[0].extension[0].extension[1].url = "http://fhir.openmrs.org/ext/address#address3"
* address[0].extension[0].extension[1].valueString = "1ère Section Turgeau"
* telecom[0].system = #phone
* telecom[0].value = "+509 3700 0000"
* telecom[0].use = #mobile
* extension[mothersMaidenName].valueString = "Josette"
* contact[0].relationship[0].coding[0] = $v3-RoleCode#MTH
* contact[0].name.text = "Josette"

Instance: patient-consolidated-steanne
InstanceOf: SEDISHPatientConsolidated
Title: "Marie Exemple at Ste Anne, as the pipeline sends it"
Description: "The same Ste Anne record after Consolidé sync, as the consolidated pipeline builds it. Same id and source key as the EMR feed, so it is the same OpenCR source record."
Usage: #inline
* id = "93f54453-8b22-4fb9-af60-ac887fead6fb"
* meta.tag[msppSite] = $mspp-site#75101 "Ste Anne"
* meta.tag[source] = $source-tag#consolidated-pipeline
* active = true
* identifier[isantePlusId].use = #official
* identifier[isantePlusId].type.text = "iSantePlus ID"
* identifier[isantePlusId].system = $isanteplus-id
* identifier[isantePlusId].value = "1012R"
* identifier[isantePlusId].extension[0].url = "http://fhir.openmrs.org/ext/patient/identifier#location"
* identifier[isantePlusId].extension[0].valueReference = Reference(Location/id-75101) "Ste Anne"
* identifier[codeNational].use = #usual
* identifier[codeNational].type.text = "Code National"
* identifier[codeNational].system = $code-national
* identifier[codeNational].value = "EM0314A"
* identifier[biometricNational].use = #official
* identifier[biometricNational].type.text = "National FP ID"
* identifier[biometricNational].system = $biometric-national
* identifier[biometricNational].value = "FP-000418273"
* identifier[sourceKey].use = #official
* identifier[sourceKey].type.text = "SEDISH Source Key"
* identifier[sourceKey].system = $source-key
* identifier[sourceKey].value = "75101-1234"
* name[0].use = #official
* name[0].text = "Marie Exemple"
* name[0].family = "Exemple"
* name[0].given[0] = "Marie"
* gender = #female
* birthDate = "1990-03-14"
* deceasedBoolean = false
* address[0].use = #home
* address[0].state = "Ouest"
* address[0].city = "Port-au-Prince"
* address[0].country = "Haïti"
* address[0].extension[0].url = "http://fhir.openmrs.org/ext/address"
* address[0].extension[0].extension[0].url = "http://fhir.openmrs.org/ext/address#address1"
* address[0].extension[0].extension[0].valueString = "Bas Peu de Chose"
* address[0].extension[0].extension[1].url = "http://fhir.openmrs.org/ext/address#address3"
* address[0].extension[0].extension[1].valueString = "1ère Section Turgeau"
* telecom[0].system = #phone
* telecom[0].value = "+509 3700 0000"
* telecom[0].use = #mobile
* extension[mothersMaidenName].valueString = "Josette"
* extension[birthPlace].valueAddress.city = "Jacmel"
* extension[birthPlace].valueAddress.state = "Sud-Est"
* contact[0].relationship[0].coding[0] = $v3-RoleCode#MTH
* contact[0].name.text = "Josette"

Instance: patient-emr-steclaire
InstanceOf: SEDISHPatientEMR
Title: "Marie Exemple at Sainte Claire d'Assise, as the EMR sends it"
Description: "The patient registered again at Sainte Claire d'Assise (OpenHIM client isanteplus-54111) after the clerk found her in the national registry. New local uuid, new local iSantePlus ID and Code National, new source key. OpenCR links it to the same golden record on the biometric national code."
Usage: #example
* id = "5cf6f96e-4b24-4459-b040-afb6d2878258"
* active = true
* identifier[isantePlusId].use = #official
* identifier[isantePlusId].type.coding.code = #05a29f94-c0ed-11e2-94be-8c13b969e334
* identifier[isantePlusId].type.text = "iSantePlus ID"
* identifier[isantePlusId].system = $isanteplus-id
* identifier[isantePlusId].value = "2207KN"
* identifier[codeNational].use = #usual
* identifier[codeNational].type.coding.code = #9fb4533d-4fd5-4276-875b-2ab41597f5dd
* identifier[codeNational].type.text = "Code National"
* identifier[codeNational].system = $code-national
* identifier[codeNational].value = "EM0314C"
* identifier[biometricNational].use = #usual
* identifier[biometricNational].type.coding.code = #5a597bcc-26ad-11e8-b467-0ed5f89f718b
* identifier[biometricNational].type.text = "Biometrics National Reference Code"
* identifier[biometricNational].system = $biometric-national
* identifier[biometricNational].value = "FP-000418273"
* identifier[sourceKey].use = #official
* identifier[sourceKey].type.text = "SEDISH Source Key"
* identifier[sourceKey].system = $source-key
* identifier[sourceKey].value = "54111-5678"
* name[0].use = #official
* name[0].family = "Exemple"
* name[0].given[0] = "Marie"
* gender = #female
* birthDate = "1990-03-14"
* deceasedBoolean = false
* telecom[0].system = #phone
* telecom[0].value = "+509 3700 0000"
* telecom[0].use = #mobile
* extension[mothersMaidenName].valueString = "Josette"
* contact[0].relationship[0].coding[0] = $v3-RoleCode#MTH
* contact[0].name.text = "Josette"

Instance: patient-opencr-response-steclaire
InstanceOf: Patient
Title: "OpenCR's reply to the Sainte Claire PUT"
Description: "The Sainte Claire source record as OpenCR stores it and returns it from a search (trimmed). The client id tag names the OpenHIM client that wrote it. The `refer` link points at the golden record. A stored record never carries the CRUID tag: OpenCR adds that only to its reply to a write."
Usage: #inline
* id = "5cf6f96e-4b24-4459-b040-afb6d2878258"
* meta.tag[0] = $clientid#isanteplus-54111
* identifier[0].system = $source-key
* identifier[0].value = "54111-5678"
* identifier[1].system = $biometric-national
* identifier[1].value = "FP-000418273"
* name[0].use = #official
* name[0].family = "Exemple"
* name[0].given[0] = "Marie"
* gender = #female
* birthDate = "1990-03-14"
* link[0].other = Reference(Patient/f8205aeb-963e-45c8-9068-38c2a1280242)
* link[0].type = #refer

Instance: patient-opencr-golden
InstanceOf: Patient
Title: "OpenCR golden record"
Description: "The golden record OpenCR keeps for Marie Exemple (trimmed). Its id is the CRUID. It carries the golden-record tag (code only, no system) and a `seealso` link to each site record."
Usage: #inline
* id = "f8205aeb-963e-45c8-9068-38c2a1280242"
* meta.tag[0].code = #5c827da5-4858-4f3d-a50c-62ece001efea
* meta.tag[0].display = "Golden Record"
* link[0].other = Reference(Patient/93f54453-8b22-4fb9-af60-ac887fead6fb)
* link[0].type = #seealso
* link[1].other = Reference(Patient/5cf6f96e-4b24-4459-b040-afb6d2878258)
* link[1].type = #seealso

Instance: shr-patient-stub-steanne
InstanceOf: SHRPatientStub
Title: "Ste Anne record as stored in the SHR"
Description: "What the SHR keeps of the Ste Anne Patient after link-only resolution: id, meta, identifiers and a refer link to the golden record."
Usage: #inline
* id = "93f54453-8b22-4fb9-af60-ac887fead6fb"
* meta.tag[0] = $mspp-site#75101 "Ste Anne"
* meta.tag[1] = $source-tag#consolidated-pipeline
* active = true
* identifier[0].system = $source-key
* identifier[0].value = "75101-1234"
* identifier[1].system = $isanteplus-id
* identifier[1].value = "1012R"
* identifier[2].system = $biometric-national
* identifier[2].value = "FP-000418273"
* link.other = Reference(Patient/f8205aeb-963e-45c8-9068-38c2a1280242)
* link.type = #refer

Instance: patient-opencr-response-steanne
InstanceOf: Patient
Usage: #inline
* id = "93f54453-8b22-4fb9-af60-ac887fead6fb"
* meta.tag[0] = $clientid#isanteplus-75101
* meta.tag[1] = $mspp-site#75101 "Ste Anne"
* meta.tag[2] = $source-tag#consolidated-pipeline
* meta.tag[3] = $clientid#consolidated
* identifier[0].system = $source-key
* identifier[0].value = "75101-1234"
* identifier[1].system = $biometric-national
* identifier[1].value = "FP-000418273"
* name[0].use = #official
* name[0].family = "Exemple"
* name[0].given[0] = "Marie"
* gender = #female
* birthDate = "1990-03-14"
* extension[0].url = $birthPlace
* extension[0].valueAddress.city = "Jacmel"
* extension[0].valueAddress.state = "Sud-Est"
* link[0].other = Reference(Patient/f8205aeb-963e-45c8-9068-38c2a1280242)
* link[0].type = #refer

Instance: opencr-golden-search
InstanceOf: Bundle
Title: "OpenCR: golden record with its site records"
Description: "Reply to GET /CR/fhir/Patient?_id=f8205aeb-963e-45c8-9068-38c2a1280242&_include=Patient:link, the call the EMR's registry search and the SHR's summary make to list every site record of one person. The Ste Anne record was written by the EMR and later enriched by the pipeline (which added a birthplace the EMR had not sent), so it also carries the MSPP site tag and the `consolidated` client id; the EMR registry search shows the site from that tag. The next EMR save at Ste Anne replaces `meta.tag` and drops them again. The Sainte Claire record was never enriched and has no site tag."
Usage: #example
* type = #searchset
* total = 1
* entry[0].fullUrl = "https://openhimcore.haitihie.uwdigi.org/CR/fhir/Patient/f8205aeb-963e-45c8-9068-38c2a1280242"
* entry[0].resource = patient-opencr-golden
* entry[0].search.mode = #match
* entry[1].fullUrl = "https://openhimcore.haitihie.uwdigi.org/CR/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
* entry[1].resource = patient-opencr-response-steanne
* entry[1].search.mode = #include
* entry[2].fullUrl = "https://openhimcore.haitihie.uwdigi.org/CR/fhir/Patient/5cf6f96e-4b24-4459-b040-afb6d2878258"
* entry[2].resource = patient-opencr-response-steclaire
* entry[2].search.mode = #include

Instance: golden-stub
InstanceOf: Patient
Usage: #inline
* id = "f8205aeb-963e-45c8-9068-38c2a1280242"
* active = true
* meta.tag[0].code = #5c827da5-4858-4f3d-a50c-62ece001efea

Instance: shr-store-transaction-steanne
InstanceOf: Bundle
Title: "SHR: what it stores in HAPI"
Description: "The transaction the SHR mediator sends to HAPI after receiving the router's bundle for Marie Exemple at Ste Anne: the Patient reduced to a stub with a refer link, a stub for the golden record (tag code only, no system), and the clinical resources unchanged, still referring to Patient/93f54453-8b22-4fb9-af60-ac887fead6fb."
Usage: #example
* type = #transaction
* entry[0].fullUrl = "https://openhimcore.haitihie.uwdigi.org/SHR/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
* entry[0].resource = shr-patient-stub-steanne
* entry[0].request.method = #PUT
* entry[0].request.url = "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
* entry[1].fullUrl = "https://openhimcore.haitihie.uwdigi.org/SHR/fhir/Observation/13b9c147-fe21-4885-8687-1e153ca7a89f"
* entry[1].resource = observation-weight-steanne
* entry[1].request.method = #PUT
* entry[1].request.url = "Observation/13b9c147-fe21-4885-8687-1e153ca7a89f"
* entry[2].fullUrl = "https://openhimcore.haitihie.uwdigi.org/SHR/fhir/Patient/f8205aeb-963e-45c8-9068-38c2a1280242"
* entry[2].resource = golden-stub
* entry[2].request.method = #PUT
* entry[2].request.url = "Patient/f8205aeb-963e-45c8-9068-38c2a1280242"
