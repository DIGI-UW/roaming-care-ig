Instance: ISantePlusEMR
InstanceOf: CapabilityStatement
Usage: #definition
Title: "iSantePlus EMR (registry client)"
Description: "What an iSantePlus EMR does against OpenHIM `/CR/fhir` through its mpi-client and the iSantePlus registry search. All calls use HTTP Basic auth with the site's OpenHIM client (`mpi-client.msg.sendingApplication` / `mpi-client.security.authtoken`). The summary fetch from `/SHR/ips` is not a FHIR RESTful interaction; see Transactions and Endpoints."
* name = "ISantePlusEMR"
* status = #active
* date = "2026-12-04"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest[0].mode = #client
* rest[0].documentation = "Base: https://openhimcore.{domain}/CR/fhir (mpi-client.endpoint.pix.addr for writes, mpi-client.endpoint.pdq.addr for searches, mpi-client.endpoint.cr.addr for the registry search's reads)."
* rest[0].security.description = "HTTP Basic, OpenHIM client isanteplus-{MSPP code}."
* rest[0].resource[0].type = #Patient
* rest[0].resource[0].supportedProfile[0] = Canonical(SEDISHPatientEMR)
* rest[0].resource[0].documentation = "PUT Patient/{OpenMRS uuid} after commit, in a background thread, on every patient save and every encounter save with observations. Not retried on failure. The golden id is read from the reply (CRUID tag or refer link) or, failing that, by re-checking the stored ECID and then searching on the source key, and stored as the ECID identifier. An export is skipped while one for the same patient is still running."
* rest[0].resource[0].interaction[0].code = #update
* rest[0].resource[0].interaction[1].code = #read
* rest[0].resource[0].interaction[2].code = #search-type
* rest[0].resource[0].searchInclude[0] = "Patient:link"
* rest[0].resource[0].searchParam[0].name = "identifier"
* rest[0].resource[0].searchParam[0].definition = "http://hl7.org/fhir/SearchParameter/Patient-identifier"
* rest[0].resource[0].searchParam[0].type = #token
* rest[0].resource[0].searchParam[0].documentation = "Registry search box (value only), golden-id resolution by source key (system|value)."
* rest[0].resource[0].searchParam[1].name = "name"
* rest[0].resource[0].searchParam[1].definition = "http://hl7.org/fhir/SearchParameter/Patient-name"
* rest[0].resource[0].searchParam[1].type = #string
* rest[0].resource[0].searchParam[1].documentation = "Registry search box, with the :contains modifier, one parameter per word."
* rest[0].resource[0].searchParam[2].name = "_id"
* rest[0].resource[0].searchParam[2].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[0].resource[0].searchParam[2].type = #token
* rest[0].resource[0].searchParam[2].documentation = "With _include=Patient:link, to fetch a golden record and every site record linked to it."
* rest[0].resource[0].searchParam[3].name = "family"
* rest[0].resource[0].searchParam[3].definition = "http://hl7.org/fhir/SearchParameter/individual-family"
* rest[0].resource[0].searchParam[3].type = #string
* rest[0].resource[0].searchParam[3].documentation = "registrationapp similar-patient search (instance 44 only), with :contains."
* rest[0].resource[0].searchParam[4].name = "given"
* rest[0].resource[0].searchParam[4].definition = "http://hl7.org/fhir/SearchParameter/individual-given"
* rest[0].resource[0].searchParam[4].type = #string
* rest[0].resource[0].searchParam[5].name = "birthdate"
* rest[0].resource[0].searchParam[5].definition = "http://hl7.org/fhir/SearchParameter/individual-birthdate"
* rest[0].resource[0].searchParam[5].type = #date
* rest[0].resource[0].searchParam[6].name = "gender"
* rest[0].resource[0].searchParam[6].definition = "http://hl7.org/fhir/SearchParameter/individual-gender"
* rest[0].resource[0].searchParam[6].type = #token
* rest[0].resource[0].searchParam[7].name = "phone"
* rest[0].resource[0].searchParam[7].definition = "http://hl7.org/fhir/SearchParameter/individual-phone"
* rest[0].resource[0].searchParam[7].type = #token
* rest[0].resource[0].searchParam[8].name = "address-state"
* rest[0].resource[0].searchParam[8].definition = "http://hl7.org/fhir/SearchParameter/individual-address-state"
* rest[0].resource[0].searchParam[8].type = #string
* rest[0].resource[0].searchParam[9].name = "address-city"
* rest[0].resource[0].searchParam[9].definition = "http://hl7.org/fhir/SearchParameter/individual-address-city"
* rest[0].resource[0].searchParam[9].type = #string

Instance: OpenCRviaOpenHIM
InstanceOf: CapabilityStatement
Usage: #definition
Title: "OpenCR as SEDISH uses it"
Description: "The part of OpenCR's FHIR API that SEDISH uses, reached through the OpenHIM channel `^/CR/fhir.*$` (GET, POST, PUT; roles emr, shr, test). OpenCR matches every Patient written to it against its decision rules and links it to a golden record. It does not support conditional update."
* name = "OpenCRviaOpenHIM"
* status = #active
* date = "2026-12-04"
* kind = #instance
* implementation.description = "OpenCR, image itechuw/opencr:develop (client-registry-fork develop at 1a5a945), behind OpenHIM"
* implementation.url = "https://openhimcore.haitihie.uwdigi.org/CR/fhir"
* fhirVersion = #4.0.1
* format[0] = #json
* rest[0].mode = #server
* rest[0].security.description = "HTTP Basic against an OpenHIM client. OpenCR records which client wrote each source record as a meta.tag in the clientid system."
* rest[0].resource[0].type = #Patient
* rest[0].resource[0].supportedProfile[0] = Canonical(SEDISHPatient)
* rest[0].resource[0].documentation = "A PUT creates or updates one source record and links it to a golden record. On an update every array in the body, meta.tag included, replaces the stored one. The source key is one of OpenCR's internalid systems; a Patient with none of them is rejected with a 500 OperationOutcome. The reply echoes the submitted Patient with its id, version and (client-registry-fork develop) the CRUID tag."
* rest[0].resource[0].interaction[0].code = #update
* rest[0].resource[0].interaction[1].code = #read
* rest[0].resource[0].interaction[2].code = #search-type
* rest[0].resource[0].updateCreate = true
* rest[0].resource[0].conditionalUpdate = false
* rest[0].resource[0].searchInclude[0] = "Patient:link"

Instance: ConsolidatedPipeline
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Consolidated pipeline (client)"
Description: "DIGI-UW/sedish-fhir-pipeline. Every 30 seconds it syncs changed rows from Consolidé, rebuilds the FHIR models and POSTs transaction bundles to OpenHIM `/consolidated/fhir` as the OpenHIM client `consolidated`."
* name = "ConsolidatedPipeline"
* status = #active
* date = "2026-12-04"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest[0].mode = #client
* rest[0].documentation = "POST Bundle (type transaction, PUT entries) to https://openhimcore.{domain}/consolidated/fhir, or http://openhim-core:5001/consolidated/fhir inside the stack. Up to three attempts on a 5xx or a network error; none more on a 4xx. A row is marked sent only after a 200 or 201."
* rest[0].security.description = "HTTP Basic, OpenHIM client consolidated."
* rest[0].interaction[0].code = #transaction

Instance: FHIRRouterMediator
InstanceOf: CapabilityStatement
Usage: #definition
Title: "FHIR router mediator"
Description: "DIGI-UW/fhir-router-mediator, behind the OpenHIM channel `^/consolidated/fhir.*$` (POST, role emr). It splits each incoming bundle: every Patient is PUT to OpenCR one at a time, then, if the bundle has any clinical resource, the whole bundle (Patients included) is POSTed to the SHR as one transaction. It never rewrites references."
* name = "FHIRRouterMediator"
* status = #active
* date = "2026-12-04"
* kind = #instance
* implementation.description = "ghcr.io/digi-uw/fhir-router-mediator:main"
* fhirVersion = #4.0.1
* format[0] = #json
* rest[0].mode = #server
* rest[0].documentation = "POST [base] with a Bundle. Bundle.type, entry.fullUrl and entry.request are ignored; entries without resourceType or id are dropped; duplicates by type/id keep the first. Replies 200 only when every downstream call succeeded, else 502; OpenCR writes are not rolled back."
* rest[0].interaction[0].code = #transaction
* rest[1].mode = #client
* rest[1].documentation = "To OpenCR (http://openhim-core:5001/CR/fhir): GET Patient/{id}, then PUT Patient/{id}. When another OpenHIM client (an EMR) already wrote the record, only missing identifiers, extensions, phones, contacts and (if none) an address are added. To the SHR (http://openhim-core:5001/SHR/fhir): POST one transaction Bundle of PUT entries."
* rest[1].resource[0].type = #Patient
* rest[1].resource[0].interaction[0].code = #read
* rest[1].resource[0].interaction[1].code = #update
* rest[1].interaction[0].code = #transaction

Instance: SharedHealthRecord
InstanceOf: CapabilityStatement
Usage: #definition
Title: "Shared Health Record"
Description: "The SHR mediator (DIGI-UW/shared-health-record, develop) in front of HAPI FHIR 7.0.3, behind the OpenHIM channel `^/SHR/fhir.*$`. Runs with mpiLinkOnly: Patients are reduced to SHR Patient stubs linked to their golden record; clinical resources are stored unchanged and keep their site-local subject. The consolidated summary at `/SHR/ips` is described in Transactions and Endpoints."
* name = "SharedHealthRecord"
* status = #active
* date = "2026-12-04"
* kind = #instance
* implementation.description = "SHR mediator, image itechuw/shared-health-record:develop (shared-health-record develop at 127f58a), with HAPI FHIR 7.0.3"
* implementation.url = "https://openhimcore.haitihie.uwdigi.org/SHR/fhir"
* fhirVersion = #4.0.1
* format[0] = #json
* rest[0].mode = #server
* rest[0].documentation = "POST [base] with a Bundle: each Patient is looked up in OpenCR identifier by identifier, given a refer link to its golden record and stripped to a stub; a stub for each golden record is added; the bundle is then stored in HAPI as-is. HAPI allows client-assigned ids, enforces referential integrity on write and auto-creates placeholder targets for references it cannot resolve."
* rest[0].interaction[0].code = #transaction
* rest[0].resource[0].type = #Patient
* rest[0].resource[0].supportedProfile[0] = Canonical(SHRPatientStub)
* rest[0].resource[0].interaction[0].code = #read
* rest[0].resource[0].interaction[1].code = #search-type
* rest[0].resource[1].type = #Encounter
* rest[0].resource[1].supportedProfile[0] = Canonical(SEDISHEncounter)
* rest[0].resource[1].supportedProfile[1] = Canonical(SEDISHVisit)
* rest[0].resource[1].interaction[0].code = #read
* rest[0].resource[1].interaction[1].code = #search-type
* rest[0].resource[2].type = #Observation
* rest[0].resource[2].supportedProfile[0] = Canonical(SEDISHObservation)
* rest[0].resource[2].interaction[0].code = #read
* rest[0].resource[2].interaction[1].code = #search-type
* rest[0].resource[3].type = #Condition
* rest[0].resource[3].supportedProfile[0] = Canonical(SEDISHCondition)
* rest[0].resource[3].interaction[0].code = #read
* rest[0].resource[3].interaction[1].code = #search-type
* rest[0].resource[4].type = #AllergyIntolerance
* rest[0].resource[4].supportedProfile[0] = Canonical(SEDISHAllergyIntolerance)
* rest[0].resource[4].interaction[0].code = #read
* rest[0].resource[4].interaction[1].code = #search-type
* rest[0].resource[5].type = #MedicationRequest
* rest[0].resource[5].supportedProfile[0] = Canonical(SEDISHMedicationRequest)
* rest[0].resource[5].interaction[0].code = #read
* rest[0].resource[5].interaction[1].code = #search-type
* rest[0].resource[6].type = #MedicationStatement
* rest[0].resource[6].supportedProfile[0] = Canonical(SEDISHMedicationStatement)
* rest[0].resource[6].interaction[0].code = #read
* rest[0].resource[6].interaction[1].code = #search-type
* rest[0].resource[7].type = #Immunization
* rest[0].resource[7].supportedProfile[0] = Canonical(SEDISHImmunization)
* rest[0].resource[7].interaction[0].code = #read
* rest[0].resource[7].interaction[1].code = #search-type
* rest[0].resource[8].type = #Location
* rest[0].resource[8].supportedProfile[0] = Canonical(SEDISHLocation)
* rest[0].resource[8].interaction[0].code = #read
