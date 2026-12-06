# Workflows - SEDISH Roaming Care Implementation Guide v0.1.0

## Workflows

The examples on this page follow one fictional patient, Marie Exemple. She is registered at Site A (MSPP 00001, OpenMRS `patient_id` 1234) and later at Site B (MSPP 00002, `patient_id` 5678).

### 1. First registration (site A) {#1-first-registration-site-a}

1. The clerk registers the patient on the iSantePlus registration page. The registration module creates the patient with the Haitian address, then the registration encounter and its observations.
1. After commit, mpi-client sends[`PUT /CR/fhir/Patient/93f54453-…`](Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.md)as`isanteplus-00001`. The registration encounter triggers a second export, which adds the birthplace and contacts. mpi-client skips an export while one for the same patient is still running, so that second PUT can be lost.
1. If fingerprints were captured, the registration module sends them to the national deduplication service. The service may return an fpnid, which is stored as the Biometrics National Reference Code. Storing it saves the patient again, which sends another PUT.
1. OpenCR creates a golden record (no match yet) and links the source record to it. The EMR stores the golden id as ECID.
1. The**Registre national (SEDISH)**page (`isanteplus/registrationResult.page`, from the patient dashboard) shows the golden id and the patient's records at every site. With one site, it shows one record.

The EMR exports in a thread after commit. So a page that resolves the golden id immediately after saving can run before OpenCR has answered.

### 2. The patient arrives at site B {#2-the-patient-arrives-at-site-b}

1. On**Rechercher dossier de patient**(Find patient), the clerk types at least two characters and clicks the national registry search.
1. The EMR server queries OpenCR through OpenHIM as`isanteplus-00002`:
* `GET /CR/fhir/Patient?_format=json&identifier={text}` when the text contains a digit and no space;
* otherwise `GET /CR/fhir/Patient?_format=json&name:contains={word}`, repeated for each word.

1. Golden records are hidden. Each site record is listed with these details:
* iSantePlus ID, Code National, Code ST, Code PC, biometric national code and source key;
* the site, taken from the record's `mspp-site` tag. Only the pipeline adds that tag, and the EMR's next PUT removes it again (see [Known Issues](known-issues.md#identity)), so the site is often blank.

1. **Créer le dossier local**sends`GET /CR/fhir/Patient/{id}`. It then fetches the record's golden record and siblings with`GET /CR/fhir/Patient?_id={golden}&_include=Patient:link`([example reply](Bundle-opencr-golden-search.md)). It looks for a local match in this order:
1. a source key with this site's MSPP prefix;
1. the same key on a sibling, but only when the demographics fully agree;
1. a local patient whose ECID equals the golden id;
1. exactly one local patient with the same identifier value, family name, given name and birth date.

1. If there is a local match, the identifiers are attached to this site and the chart opens. Otherwise the registration form opens pre-filled from the registry record, and the clerk reviews it and saves.
1. Saving creates a new local patient with a new uuid, a new local iSantePlus ID and Code National, and a new source key (`00002-5678`). mpi-client sends[`PUT /CR/fhir/Patient/5cf6f96e-…`](Patient-5cf6f96e-4b24-4459-b040-afb6d2878258.md). OpenCR links it to the same golden record: in this example on the biometric national code (rule 1), otherwise on the demographic rules.

No clinical data is copied into site B's database. Only the identity typed or confirmed by the clerk, and the ECID, are written locally.

### 3. The scheduled path catches up {#3-the-scheduled-path-catches-up}

1. Site A's sync job copies Marie Exemple's rows to Consolidé.
1. The pipeline builds[her Patient](Bundle-consolidated-bundle-site-a.md)(same id, same source key, plus the MSPP site and pipeline tags) and her clinical resources, and posts the[transaction bundle](Bundle-consolidated-bundle-site-a.md)to`/consolidated/fhir`.
1. The router sees that`isanteplus-00001`wrote the OpenCR record, so it only adds what the EMR did not send: identifiers, extensions (for example a birthplace only Consolidé holds), phones, contacts, and an address if the record has none. When it adds something, the pipeline's tags (MSPP site, source) and the`consolidated`client id ride along. When nothing is missing, it does not write to OpenCR at all. It then POSTs the bundle to the SHR.
1. The SHR[stores](Bundle-shr-store-transaction-site-a.md)a Patient stub linked to the golden record and the clinical resources unchanged.

If the EMR's PUT failed at registration, this path still creates the OpenCR source record. It is created under the same id and source key, so a later EMR PUT updates it rather than duplicating it.

### 4. Viewing the summary at site B {#4-viewing-the-summary-at-site-b}

On the patient's page, **Continuité des Soins → Importer** fetches the consolidated summary through `/SHR/ips`. The request depends on the module the EMR uses (see [Known Issues](known-issues.md#summary-retrieval)):

* **ips module (`openmrs-module-ips`)**: `GET /SHR/ips/Patient/source-key/00002-5678` as the OpenHIM client `ips`. The summary is shown only if it contains a Patient carrying this site's source key, or failing that with the same birth date and family name.
* **xds-sender**: looks the patient up by iSantePlus ID. iSantePlus IDs are issued per site, so the same value can belong to different people at different sites.

The SHR does the following:

1. finds the golden record from the identifier;
1. reads every linked site record from OpenCR;
1. collects each site record's clinical resources from HAPI;
1. drops anything marked`entered-in-error`;
1. rewrites`subject`and`patient`to the golden record in its reply only;
1. returns one Bundle whose subject Patient merges the demographics and keeps every site's source key.

The summary is displayed, not imported. It is stored as an obs only when `ips.concept` is set.

