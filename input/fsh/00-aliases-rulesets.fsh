// Identifier systems as they appear on the wire
Alias: $isanteplus-id = http://isanteplus.org/openmrs/fhir2/3-isanteplus-id
Alias: $code-national = http://isanteplus.org/openmrs/fhir2/5-code-national
Alias: $code-st = http://isanteplus.org/openmrs/fhir2/6-code-st
Alias: $code-pc = http://isanteplus.org/openmrs/fhir2/9-code-pc
Alias: $biometric-national = http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code
Alias: $source-key = http://sedish-haiti.org/fhir/source-key

// Tag systems
Alias: $mspp-site = http://sedish-haiti.org/fhir/mspp-site
Alias: $source-tag = http://sedish-haiti.org/fhir/source
Alias: $cruid = http://openclientregistry.org/fhir/cruid
Alias: $clientid = http://openclientregistry.org/fhir/clientid
Alias: $encounter-tag = http://fhir.openmrs.org/ext/encounter-tag
Alias: $ips-sections = http://openhie.org/sedish/CodeSystem/ips-sections

// Other code systems
Alias: $drug = http://isanteplus.org/openmrs/drug
Alias: $v3-RoleCode = http://terminology.hl7.org/CodeSystem/v3-RoleCode
Alias: $v3-ActCode = http://terminology.hl7.org/CodeSystem/v3-ActCode
Alias: $obs-category = http://terminology.hl7.org/CodeSystem/observation-category
Alias: $condition-clinical = http://terminology.hl7.org/CodeSystem/condition-clinical
Alias: $condition-ver-status = http://terminology.hl7.org/CodeSystem/condition-ver-status
Alias: $condition-category = http://terminology.hl7.org/CodeSystem/condition-category
Alias: $allergy-clinical = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical
Alias: $allergy-verification = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification
Alias: $ucum = http://unitsofmeasure.org
Alias: $loinc = http://loinc.org

// Extensions used on the wire
Alias: $openmrs-address = http://fhir.openmrs.org/ext/address
Alias: $openmrs-name = http://fhir.openmrs.org/ext/name
Alias: $openmrs-identifier-location = http://fhir.openmrs.org/ext/patient/identifier#location
Alias: $mothersMaidenName = http://hl7.org/fhir/StructureDefinition/patient-mothersMaidenName
Alias: $birthPlace = http://hl7.org/fhir/StructureDefinition/patient-birthPlace

// The OpenCR golden-record tag code (config.json codes.goldenRecord). OpenCR writes it with no system.
Alias: $golden-code = 5c827da5-4858-4f3d-a50c-62ece001efea

RuleSet: SiteTagged
* meta 1..1 MS
* meta.tag 1..* MS
* meta.tag ^slicing.discriminator.type = #value
* meta.tag ^slicing.discriminator.path = "system"
* meta.tag ^slicing.rules = #open
* meta.tag ^slicing.description = "Slice by tag system"
* meta.tag contains msppSite 1..1 MS and source 0..1 MS
* meta.tag[msppSite].system 1..1
* meta.tag[msppSite].system = $mspp-site (exactly)
* meta.tag[msppSite].code 1..1
* meta.tag[msppSite] ^short = "The MSPP code of the site that recorded the resource"
* meta.tag[source].system 1..1
* meta.tag[source].system = $source-tag (exactly)
* meta.tag[source].code = #consolidated-pipeline
* meta.tag[source] ^short = "Added by the pipeline loader on every resource it sends"

RuleSet: PatientRef(path)
* {path} 1..1 MS
* {path} only Reference(SEDISHPatient or SHRPatientStub)
* {path}.reference 1..1 MS
* {path} ^short = "Patient/{OpenMRS person uuid}: the site-local patient, never the golden record"
* {path} ^comment = "The same reference resolves to a full SEDISH Patient where the pipeline sends it, and to an SHR Patient stub once stored in the SHR."

RuleSet: OpenMRSConceptCode(path)
* {path} 1..1 MS
* {path}.coding 1..* MS
* {path}.coding.system ^comment = "Not populated by SEDISH senders: the code is an OpenMRS uuid with no system (see Known Issues)."
* {path}.coding.code 1..1 MS
* {path}.coding.code ^short = "OpenMRS concept uuid (or concept_id right-padded with A to 36 characters)"
* {path}.coding.display MS
* {path}.text MS
