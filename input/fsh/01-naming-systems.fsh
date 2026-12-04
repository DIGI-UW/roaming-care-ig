Instance: SourceKeyNamingSystem
InstanceOf: NamingSystem
Usage: #definition
Title: "SEDISH source key"
Description: "The key SEDISH uses to say which site-local patient record a Patient is: `<MSPP site code>-<OpenMRS patient_id>`, for example `75101-1234`. The EMR's mpi-client and the consolidated pipeline build it the same way, so both feeds land on one OpenCR source record. It is one of OpenCR's `internalid` systems, and the SHR's `/ips/Patient/source-key/{key}` lookup key."
* name = "SEDISHSourceKey"
* status = #active
* kind = #identifier
* date = "2026-12-04"
* publisher = "SEDISH"
* responsible = "Digital Initiatives Group, University of Washington (DIGI)"
* jurisdiction = urn:iso:std:iso:3166#HT
* uniqueId[0].type = #uri
* uniqueId[0].value = "http://sedish-haiti.org/fhir/source-key"
* uniqueId[0].preferred = true

Instance: ISantePlusIdNamingSystem
InstanceOf: NamingSystem
Usage: #definition
Title: "iSantePlus ID"
Description: "The iSantePlus ID OpenMRS identifier type (uuid `05a29f94-c0ed-11e2-94be-8c13b969e334`). Issued per site, so the same value can belong to different people at different sites. Not unique across SEDISH."
* name = "ISantePlusID"
* status = #active
* kind = #identifier
* date = "2026-12-04"
* publisher = "SEDISH"
* jurisdiction = urn:iso:std:iso:3166#HT
* uniqueId[0].type = #uri
* uniqueId[0].value = "http://isanteplus.org/openmrs/fhir2/3-isanteplus-id"
* uniqueId[0].preferred = true

Instance: CodeNationalNamingSystem
InstanceOf: NamingSystem
Usage: #definition
Title: "Code National"
Description: "The Code National OpenMRS identifier type (uuid `9fb4533d-4fd5-4276-875b-2ab41597f5dd`). The EMR generates a new local value when a patient is registered at a second site, so it does not identify a person across sites."
* name = "CodeNational"
* status = #active
* kind = #identifier
* date = "2026-12-04"
* publisher = "SEDISH"
* jurisdiction = urn:iso:std:iso:3166#HT
* uniqueId[0].type = #uri
* uniqueId[0].value = "http://isanteplus.org/openmrs/fhir2/5-code-national"
* uniqueId[0].preferred = true

Instance: CodeSTNamingSystem
InstanceOf: NamingSystem
Usage: #definition
Title: "Code ST"
Description: "The Code ST OpenMRS identifier type (uuid `d059f6d0-9e42-4760-8de1-8316b48bc5f1`)."
* name = "CodeST"
* status = #active
* kind = #identifier
* date = "2026-12-04"
* publisher = "SEDISH"
* jurisdiction = urn:iso:std:iso:3166#HT
* uniqueId[0].type = #uri
* uniqueId[0].value = "http://isanteplus.org/openmrs/fhir2/6-code-st"
* uniqueId[0].preferred = true

Instance: CodePCNamingSystem
InstanceOf: NamingSystem
Usage: #definition
Title: "Code PC"
Description: "The Code PC OpenMRS identifier type. Unlike the other site identifier systems, no fhir2 migration seeds it on the EMR: it is sent only where the `fhir_patient_identifier_system` row was added by hand."
* name = "CodePC"
* status = #active
* kind = #identifier
* date = "2026-12-04"
* publisher = "SEDISH"
* jurisdiction = urn:iso:std:iso:3166#HT
* uniqueId[0].type = #uri
* uniqueId[0].value = "http://isanteplus.org/openmrs/fhir2/9-code-pc"
* uniqueId[0].preferred = true

Instance: BiometricNationalNamingSystem
InstanceOf: NamingSystem
Usage: #definition
Title: "Biometrics National Reference Code (fpnid)"
Description: "The national fingerprint identifier (fpnid) returned by the national biometric deduplication service and stored on the Biometrics National Reference Code identifier type (uuid `5a597bcc-26ad-11e8-b467-0ed5f89f718b`). OpenCR decision rule 1 links two records on this value alone. The pipeline sends it only for status UNIQUE or DOUBLON in `national_fingerprint_mapping`."
* name = "BiometricsNationalReferenceCode"
* status = #active
* kind = #identifier
* date = "2026-12-04"
* publisher = "SEDISH"
* jurisdiction = urn:iso:std:iso:3166#HT
* uniqueId[0].type = #uri
* uniqueId[0].value = "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code"
* uniqueId[0].preferred = true
