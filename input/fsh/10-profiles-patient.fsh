Profile: SEDISHPatient
Parent: Patient
Id: sedish-patient
Title: "SEDISH Patient"
Description: """
A site-local patient record as SEDISH exchanges it: one OpenMRS patient at one iSantePlus site. Both feeds
send this shape to OpenCR, the EMR in real time (SEDISH Patient (EMR real-time feed)) and the consolidated
pipeline on a schedule (SEDISH Patient (consolidated pipeline)). It is never the golden record.

`Patient.id` is the OpenMRS person uuid. The consolidated database keeps the EMR's uuid, so both feeds PUT
the same `Patient/{id}`, and the source key makes them one OpenCR source record.

The elements marked must-support are what OpenCR's decision rules read: the biometric national code (rule 1),
official given and family name, gender and birth date (rules 2 and 5), the mother's name in
`contact.name.text` (rule 3) and the phone in `telecom` (rule 4).
"""
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Un dossier patient local au site tel que SEDISH l'échange : un patient OpenMRS sur un site iSantePlus. Les deux flux\nenvoient cette forme à OpenCR, le DME en temps réel (SEDISH Patient (flux DME en temps réel)) et le pipeline consolidé\nselon un calendrier (SEDISH Patient (pipeline consolidé)). Ce n'est jamais le dossier maître (golden record).\n\n`Patient.id` est l'uuid de la personne OpenMRS. La base de données consolidée conserve l'uuid du DME : les deux flux font donc un PUT\nsur le même `Patient/{id}`, et la clé source en fait un seul dossier source OpenCR.\n\nLes éléments marqués must support (prise en charge obligatoire) sont ceux que lisent les règles de décision d'OpenCR : le code national biométrique (règle 1),\nle prénom et le nom de famille officiels, le sexe et la date de naissance (règles 2 et 5), le nom de la mère dans\n`contact.name.text` (règle 3) et le téléphone dans `telecom` (règle 4)."
* id 1..1 MS
* id ^short = "OpenMRS person uuid at the recording site"
* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice by identifier system. The EMR sends at most one identifier per system; the pipeline can send more than one when a patient has several of one type."
* identifier.system 1..1 MS
* identifier.value 1..1 MS
* identifier contains
    sourceKey 1..1 MS and
    isantePlusId 0..* MS and
    codeNational 0..* MS and
    codeST 0..* MS and
    codePC 0..* and
    biometricNational 0..* MS
* identifier[sourceKey].system = $source-key (exactly)
* identifier[sourceKey].use = #official
* identifier[sourceKey].type.text = "SEDISH Source Key"
* identifier[sourceKey].value ^short = "{MSPP site code}-{OpenMRS patient_id}, e.g. 75101-1234"
* identifier[sourceKey] ^short = "Which site-local record this is; OpenCR internalid"
* identifier[isantePlusId].system = $isanteplus-id (exactly)
* identifier[isantePlusId] ^short = "iSantePlus ID (issued per site, not unique nationally)"
* identifier[codeNational].system = $code-national (exactly)
* identifier[codeNational] ^short = "Code National (generated locally at each site)"
* identifier[codeST].system = $code-st (exactly)
* identifier[codePC].system = $code-pc (exactly)
* identifier[biometricNational].system = $biometric-national (exactly)
* identifier[biometricNational] ^short = "National fingerprint id (fpnid); OpenCR rule 1 links on it alone"
* identifier.extension ^comment = "Both feeds may add the OpenMRS extension `http://fhir.openmrs.org/ext/patient/identifier#location` (valueReference to the Location the identifier was issued at): the EMR's own Location uuid, or `Location/id-{MSPP code}` from the pipeline."
* active MS
* name 1..* MS
* name.family MS
* name.given MS
* name.use MS
* name ^comment = "OpenCR rules read `name.where(use='official')`: the preferred (EMR: first) name is sent with use = official."
* telecom MS
* telecom ^comment = "The phone from the person attribute named by `mpi-client.reg.patientTelephoneNumber` (EMR) or `PHONE_ATTRIBUTE_NAME` (pipeline), default `Telephone Number`, sent as system = phone, use = mobile. OpenCR rule 4 reads `telecom.where(system='phone').value`."
* gender 1..1 MS
* birthDate MS
* birthDate ^comment = "Year only (pipeline) or year or year-month (EMR, by age) when the birth date is estimated."
* deceased[x] MS
* address MS
* address.state ^short = "Département"
* address.city ^short = "Commune"
* address.country ^short = "Pays, free text (e.g. Haïti)"
* address.extension ^comment = "The Haitian levels below the commune travel in the OpenMRS extension `http://fhir.openmrs.org/ext/address`, with sub-extensions `http://fhir.openmrs.org/ext/address#address1` (localité), `#address2` (adresse) and `#address3` (section communale), each a valueString."
* contact MS
* contact ^comment = "The mother is sent as a contact with relationship v3-RoleCode#MTH and only `name.text`, because OpenCR rule 3 reads `contact.name.text` and OpenCR's FHIRPath cannot evaluate extensions. The EMR also sends registration contacts (emergency, primary and secondary medical disclosure) as further contacts."
* contact.name.text MS
* extension contains
    $mothersMaidenName named mothersMaidenName 0..1 MS and
    $birthPlace named birthPlace 0..1
* link ^comment = "Senders never set links. OpenCR adds them on the records it returns."

Profile: SEDISHPatientEMR
Parent: SEDISHPatient
Id: sedish-patient-emr
Title: "SEDISH Patient (EMR real-time feed)"
Description: """
The Patient the iSantePlus EMR's mpi-client (`santedb-mpiclient` with `mpi-client.endpoint.format=fhir`) PUTs to
OpenHIM `/CR/fhir/Patient/{id}` after every patient save and every encounter save that has observations.
It is OpenMRS fhir2's PatientTranslator output, then:

* identifiers with no `system`, with a blank or uuid-shaped value, or repeating a system already seen are dropped,
  so only identifier types with a `fhir_patient_identifier_system` row survive;
* the source key `{registration.msppCode}-{patient_id}` is appended (omitted when `registration.msppCode` is blank,
  in which case OpenCR rejects the record);
* the phone, mother's name, birthplace and registration contacts are added from person attributes and obs.

The EMR sets no `meta.tag`: OpenCR tags the record with the OpenHIM client id that wrote it.
"""
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Le Patient que le mpi-client du DME iSantePlus (`santedb-mpiclient` avec `mpi-client.endpoint.format=fhir`) envoie par PUT à\nOpenHIM `/CR/fhir/Patient/{id}` après chaque sauvegarde de patient et chaque sauvegarde de rencontre comportant des observations.\nC'est la sortie du PatientTranslator d'OpenMRS fhir2, puis :\n\n* les identifiants sans `system`, avec une valeur vide ou en forme d'uuid, ou répétant un système déjà vu sont supprimés,\n  de sorte que seuls les types d'identifiants ayant une ligne `fhir_patient_identifier_system` subsistent ;\n* la clé source `{registration.msppCode}-{patient_id}` est ajoutée à la fin (omise lorsque `registration.msppCode` est vide,\n  auquel cas OpenCR rejette le dossier) ;\n* le téléphone, le nom de la mère, le lieu de naissance et les contacts de l'enregistrement sont ajoutés à partir des attributs de personne et des obs.\n\nLe DME ne définit aucun `meta.tag` : OpenCR étiquette le dossier avec l'id du client OpenHIM qui l'a écrit."
* meta.tag ^comment = "The EMR sends no tags. Tags seen on records read back (client id, CRUID, MSPP site) come from OpenCR or the pipeline."
* identifier.type.coding.code ^short = "OpenMRS identifier type uuid (no system)"
* identifier.type.text ^short = "OpenMRS identifier type name"
* name ^comment = "Each OpenMRS person name, with given = [given, middle]. The first name is forced to use = official. fhir2 may add its own name extension (`http://fhir.openmrs.org/ext/name`) for prefix and second family name."
* managingOrganization ^comment = "Not sent today."
* identifier[isantePlusId] 0..1
* identifier[codeNational] 0..1
* identifier[codeST] 0..1
* identifier[codePC] 0..1
* identifier[biometricNational] 0..1

Profile: SEDISHPatientConsolidated
Parent: SEDISHPatient
Id: sedish-patient-consolidated
Title: "SEDISH Patient (consolidated pipeline)"
Description: """
The Patient the consolidated pipeline (DIGI-UW/sedish-fhir-pipeline, model `models/fhir/patient.sql`) builds from
the Consolidé database for each `(mspp_code, patient_id)` and sends to the FHIR router, which PUTs it to OpenCR.
If an EMR already wrote that OpenCR record, the router only adds what is missing (identifiers, extensions, phone,
contacts, and an address when the record has none) and never replaces it.

Differences from the EMR feed: it carries the MSPP site tag and the pipeline source tag; it sends the biometric
national code from `national_fingerprint_mapping` (only status UNIQUE or DOUBLON) instead of the EMR's identifier;
identifier systems are matched by identifier type name, so a site whose type is named differently sends no
identifier of that type.
"""
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Le Patient que le pipeline consolidé (DIGI-UW/sedish-fhir-pipeline, modèle `models/fhir/patient.sql`) construit à partir de\nla base de données Consolidé pour chaque `(mspp_code, patient_id)` et envoie au routeur FHIR, qui l'envoie par PUT à OpenCR.\nSi un DME a déjà écrit ce dossier OpenCR, le routeur n'ajoute que ce qui manque (identifiants, extensions, téléphone,\ncontacts, et une adresse lorsque le dossier n'en a pas) et ne le remplace jamais.\n\nDifférences avec le flux du DME : il porte l'étiquette de site MSPP et l'étiquette de source du pipeline ; il envoie le code\nnational biométrique depuis `national_fingerprint_mapping` (seulement pour le statut UNIQUE ou DOUBLON) au lieu de l'identifiant du DME ;\nles systèmes d'identifiants sont associés par nom de type d'identifiant, de sorte qu'un site dont le type porte un autre nom n'envoie aucun\nidentifiant de ce type."
* insert SiteTagged
* meta.tag[msppSite].display ^short = "Facility name from Consolidé `locations`, else the code"
* meta.tag[source] 1..1
* managingOrganization ^comment = "Not sent today."

Profile: SHRPatientStub
Parent: Patient
Id: shr-patient-stub
Title: "SHR Patient stub"
Description: """
What the Shared Health Record stores for a patient. The SHR mediator runs with `mpiLinkOnly: true`: on every
incoming bundle it looks each Patient up in OpenCR identifier by identifier, in the order sent, and stops at the
first identifier that finds a golden record (which can be another person's when that identifier is not unique;
see Known Issues). It adds a `refer` link to that golden record, and strips everything else, so no demographics are stored in the SHR. In the same transaction it adds a
stub for the golden record itself, tagged with the OpenCR golden-record code and no tag system.

Clinical resources keep referring to the site-local `Patient/{id}`. Golden-record grouping happens only when the
summary is read.
"""
// French description (the IG Publisher does not extract StructureDefinition.description into .po files)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #fr
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueMarkdown = "Ce que le Shared Health Record stocke pour un patient. Le médiateur SHR fonctionne avec `mpiLinkOnly: true` : pour chaque\nbundle entrant, il recherche chaque Patient dans OpenCR identifiant par identifiant, dans l'ordre d'envoi, et s'arrête au\npremier identifiant qui trouve un dossier maître (qui peut être celui d'une autre personne lorsque cet identifiant n'est pas unique ;\nvoir Problèmes connus). Il ajoute un lien `refer` vers ce dossier maître et supprime tout le reste, si bien qu'aucune donnée démographique n'est stockée dans le SHR. Dans la même transaction, il ajoute une\nstub pour le dossier maître lui-même, étiquetée avec le code de dossier maître d'OpenCR et sans système d'étiquette.\n\nLes ressources cliniques continuent de faire référence au `Patient/{id}` local au site. Le regroupement par dossier maître n'a lieu qu'à la\nlecture du résumé."
* id 1..1 MS
* meta MS
* identifier MS
* active 1..1 MS
* active = true
* link 0..1 MS
* link.type = #refer
* link.other only Reference(Patient)
* link.other ^short = "Patient/{golden record id (CRUID)}"
* name ^comment = "Stripped by the SHR (mpiLinkOnly), so never stored."
* telecom ^comment = "Stripped by the SHR (mpiLinkOnly), so never stored."
* gender ^comment = "Stripped by the SHR (mpiLinkOnly), so never stored."
* birthDate ^comment = "Stripped by the SHR (mpiLinkOnly), so never stored."
* address ^comment = "Stripped by the SHR (mpiLinkOnly), so never stored."
* contact ^comment = "Stripped by the SHR (mpiLinkOnly), so never stored."
* deceased[x] ^comment = "Stripped by the SHR (mpiLinkOnly), so never stored."
* extension ^comment = "Stripped by the SHR (mpiLinkOnly), so never stored."
