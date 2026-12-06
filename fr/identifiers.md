# Identifiants, étiquettes et systèmes de codes - SEDISH Roaming Care Implementation Guide v0.1.0

## Identifiants, étiquettes et systèmes de codes

 
Cette page comprend des traductions de la langue source originale dans laquelle le guide a été rédigé. Des informations sur ces traductions et des instructions sur la manière de fournir un retour d'information sur les traductions sont disponibles [ici](translationinfo.md). 

### Systèmes d'identifiants du patient

Les URI `http://isanteplus.org/openmrs/fhir2/...` ci-dessous sont les systèmes que les DME, le pipeline, OpenCR et le SHR envoient et sur lesquels ils font la correspondance. Ce ne sont pas des URL résolubles. La modification de l'un d'eux DOIT être faite en même temps dans tous les éléments suivants :

* le pipeline (`SQLMESH__VARIABLES__*` / `NATIONAL_ID_SYSTEM`, `SOURCE_KEY_SYSTEM`) ;
* `config.json` et `decisionRules.json` d'OpenCR ;
* `config.json` du SHR (`mpiSystem`, `fpnidSystem`, `isantePlusSystem`) ;
* chaque DME (la table `fhir_patient_identifier_system` et `mpi-client.source.keySystem`).

| | | | |
| :--- | :--- | :--- | :--- |
| [Clé source](NamingSystem-SourceKeyNamingSystem.md) | `http://sedish-haiti.org/fhir/source-key` | Oui | `<MSPP site code>-<OpenMRS patient_id>`. L'identité d'un dossier local dans OpenCR (`internalid`) et dans le SHR (`mpiSystem`). |
| [Biometrics National Reference Code (fpnid)](NamingSystem-BiometricNationalNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code` | Oui, par personne | Attribué par le service biométrique national. La règle 1 d'OpenCR établit le lien sur ce seul identifiant. |
| [iSantePlus ID](NamingSystem-ISantePlusIdNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/3-isanteplus-id` | Non | Attribué par site. |
| [Code National](NamingSystem-CodeNationalNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/5-code-national` | Non | Généré localement à chaque enregistrement. |
| [Code ST](NamingSystem-CodeSTNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/6-code-st` | Non |   |
| [Code PC](NamingSystem-CodePCNamingSystem.md) | `http://isanteplus.org/openmrs/fhir2/9-code-pc` | Non | Envoyé par un DME seulement si sa ligne de système a été ajoutée à la main. |
| Identifiant SEDISH (CRUID) du dossier maître (golden record) | aucun : c'est l'id de ressource du Patient maître dans OpenCR | Oui, par personne | Conservé sur chaque DME sous le type d'identifiant ECID (uuid`f54ed6b9-f5b9-4fd5-a588-8f7561a78401`), qui n'est jamais envoyé. |

Sur le DME, un type d'identifiant OpenMRS n'est envoyé que s'il a une ligne dans `fhir_patient_identifier_system`. mpi-client écarte les identifiants sans système. La version iSantePlus de fhir2 fournit les lignes pour iSantePlus ID, Code National, Code ST et Biometrics National Reference Code. Sans elles, le patient parvient quand même à OpenCR, mais avec sa seule clé source, ce qui ne laisse à OpenCR que les données démographiques pour la correspondance. OpenCR ne rejette un patient que si aucun de ses identifiants n'appartient à un système `internalid`, ce qui, pour un DME, signifie que `registration.msppCode` est vide.

### Étiquettes

| | | | |
| :--- | :--- | :--- | :--- |
| [`http://sedish-haiti.org/fhir/mspp-site`](CodeSystem-mspp-site.md) | Code MSPP, p. ex.`00001` | Pipeline, sur chaque ressource sauf Location | Le site qui a enregistré la ressource. La recherche dans le registre du DME l'affiche comme site du dossier. |
| [`http://sedish-haiti.org/fhir/source`](CodeSystem-sedish-source.md) | `consolidated-pipeline` | Chargeur du pipeline | Écrite par le pipeline. La réconciliation ne retire que ces ressources. |
| [`http://openclientregistry.org/fhir/clientid`](CodeSystem-opencr-clientid.md) | Id du client OpenHIM | OpenCR ; le routeur lors de l'enrichissement | Le client qui a écrit le dossier source. Le routeur s'en sert pour distinguer le dossier d'un DME du sien. |
| [`http://openclientregistry.org/fhir/cruid`](CodeSystem-opencr-cruid.md) | id du dossier maître | OpenCR, uniquement dans sa réponse à une écriture (jamais conservée) | Le dossier maître du dossier source renvoyé. |
| aucun | `5c827da5-4858-4f3d-a50c-62ece001efea` | OpenCR, et le SHR sur ses stubs maîtres | Marque un dossier maître. Le SHR et xds-sender détectent les dossiers maîtres par ce seul code ; le mpi-client du DME et la recherche dans le registre se fient d'abord au sens des liens (`seealso`sur un dossier maître,`refer`sur un dossier de site). |
| [`http://fhir.openmrs.org/ext/encounter-tag`](CodeSystem-openmrs-encounter-tag.md) | `encounter`ou`visit` | Pipeline (reprenant OpenMRS fhir2) | Distingue une rencontre OpenMRS d'une visite. |

### Codes

* **Concepts.** Les codes des Observation, Condition, AllergyIntolerance, MedicationStatement et Immunization sont des uuid de concepts OpenMRS, **sans `system`**. L'uuid du concept est utilisé s'il existe ; sinon le code est `concept_id` complété à droite par des `A` jusqu'à 36 caractères, ce qui correspond à la formation des uuid dérivés de CIEL. Aucun codage LOINC, SNOMED CT ou CIEL n'est envoyé, car Consolidé ne contient pas les tables de référence des concepts. Le seul codage UCUM est l'unité `d` du `boundsDuration` de MedicationRequest ; les valeurs d'Observation ne portent pas d'unité.
* **Médicaments.** MedicationRequest utilise le `drug_id` local d'OpenMRS dans [`http://isanteplus.org/openmrs/drug`](CodeSystem-isanteplus-drug.md).
* **Types de rencontre.** L'uuid du type de rencontre OpenMRS, sans système.

### Id et références

| | |
| :--- | :--- |
| Patient | uuid de la personne OpenMRS (le même dans le DME et dans Consolidé) |
| Encounter, visite, Observation, AllergyIntolerance | uuid source |
| MedicationStatement, Immunization | uuid du groupe d'obs source |
| Condition | `cond-`+ MD5 du site, de la rencontre, du lieu, du groupe, du code et de la date |
| MedicationRequest | `medreq-`+ MD5 du site, de la rencontre, du lieu et du médicament |
| Location | code MSPP, préfixé par`id-`s'il ne contient que des chiffres (`id-00001`) |

Les caractères hors de `[A-Za-z0-9.-]` sont remplacés par `-`. Les références sont littérales et relatives (`Patient/{id}`), jamais `urn:uuid`, car le routeur ignore `fullUrl`. Les ressources cliniques référencent toujours le Patient du dossier local, jamais le dossier maître.

