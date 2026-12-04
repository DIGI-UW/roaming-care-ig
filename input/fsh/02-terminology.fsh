CodeSystem: MsppSiteCodeSystem
Id: mspp-site
Title: "MSPP site codes"
Description: "MSPP (Ministère de la Santé Publique et de la Population) facility codes, used as the `meta.tag` that says which site recorded a resource, as the prefix of the source key, and (with an `id-` prefix when all digits) as the Location id. Only the three SEDISH roaming-care sites are listed; the code system holds every MSPP facility code."
* ^url = $mspp-site
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #fragment
* #54111 "Sainte Claire d'Assise"
* #75101 "Ste Anne"
* #73106 "Ste Hélène"

CodeSystem: SourceTagCodeSystem
Id: sedish-source
Title: "SEDISH record source"
Description: "Tags the consolidated pipeline adds to every resource it sends, so its records can be found again (for example by reconciliation, which retracts what the source no longer produces)."
* ^url = $source-tag
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #consolidated-pipeline "Consolidated pipeline" "Written by DIGI-UW/sedish-fhir-pipeline from the Consolidé database."

CodeSystem: OpenMRSEncounterTagCodeSystem
Id: openmrs-encounter-tag
Title: "OpenMRS encounter tag"
Description: "The tag OpenMRS fhir2 puts on an Encounter to tell an OpenMRS encounter from an OpenMRS visit, both of which it maps to FHIR Encounter. The pipeline copies it."
* ^url = $encounter-tag
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #encounter "Encounter" "An OpenMRS encounter."
* #visit "Visit" "An OpenMRS visit. Encounters point to it through Encounter.partOf."

CodeSystem: CruidTagCodeSystem
Id: opencr-cruid
Title: "OpenCR CRUID tag"
Description: "Tag OpenCR (client-registry-fork `develop`) adds to the Patient it returns from a write. The code is the id of the golden record (the CRUID). The code system has no fixed codes."
* ^url = $cruid
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #not-present

CodeSystem: ClientIdTagCodeSystem
Id: opencr-clientid
Title: "OpenCR client id tag"
Description: "Tag OpenCR adds to a source record naming the OpenHIM client that wrote it (for example `isanteplus-75101` or `consolidated`). The FHIR router reads it to tell an EMR-written record from one the pipeline owns. Its URI is `systems.CRBaseURI` + `/clientid`."
* ^url = $clientid
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #not-present

CodeSystem: IpsSectionsCodeSystem
Id: sedish-ips-sections
Title: "SEDISH IPS local sections"
Description: "Section codes the SHR uses in the consolidated patient summary where it has no LOINC section code (`shared-health-record` `src/workflows/ipsWorkflows.ts`)."
* ^url = $ips-sections
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #patient-records "Patient Records"
* #service-requests "Service Requests"
* #observations "Observations"

CodeSystem: ISantePlusDrugCodeSystem
Id: isanteplus-drug
Title: "iSantePlus drug"
Description: "OpenMRS `drug.drug_id` values as sent by the pipeline for MedicationRequest and drug-valued Observations. Ids are local to the OpenMRS dictionary."
* ^url = $drug
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #not-present
