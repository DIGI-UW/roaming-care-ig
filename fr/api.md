# Transactions et points de terminaison - SEDISH Roaming Care Implementation Guide v0.1.0

## Transactions et points de terminaison

 
Cette page comprend des traductions de la langue source originale dans laquelle le guide a été rédigé. Des informations sur ces traductions et des instructions sur la manière de fournir un retour d'information sur les traductions sont disponibles [ici](translationinfo.md). 

Toutes les interactions passent par OpenHIM core, à `https://openhimcore.<domain>` depuis l'extérieur du HIE et à `http://openhim-core:5001` depuis l'intérieur. Chaque appelant DOIT s'authentifier en HTTP Basic en tant que son propre client OpenHIM. OpenHIM vérifie les rôles du client par rapport au canal. Les appelants DOIVENT utiliser l'hôte `openhimcore.*` : une requête vers l'hôte de la console (`openhimconsole.*`) renvoie 200 et n'est pas traitée.

### Canaux OpenHIM

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| `^/CR/fhir.*$` | GET, POST, PUT | emr, shr, test | OpenCR`opencr:3000/fhir` | Flux et recherche du DME ; écritures de Patient par le routeur ; recherches d'identité du SHR |
| `^/CR/match.*$` | POST | emr | OpenCR`/match/matches` | Non utilisé par SEDISH |
| `^/consolidated/fhir.*$` | POST | emr | Routeur FHIR`fhir-router:3000/fhir` | Pipeline consolidé |
| `^/SHR/fhir.*$` | GET, POST, PUT, PATCH | emr, test, pipeline | Médiateur SHR`shr:3000/fhir` | Bundles cliniques du routeur ; lectures |
| `^/SHR/ips.*$` | GET | emr, shr | Médiateur SHR`shr:3000/ips` | Récupération du résumé par le DME |

**Clients.** Chaque système participant DOIT avoir son propre client OpenHIM. Tous les clients de site ont le rôle `emr`, qui ouvre aussi `/consolidated/fhir` et `/SHR/fhir` (voir [Problèmes connus](known-issues.md#openhim-and-security)).

| | |
| :--- | :--- |
| `isanteplus-<code MSPP>`, un par site | Les DME de SEDISH (`mpi-client.msg.sendingApplication`) |
| `consolidated` | Pipeline consolidé et routeur FHIR |
| `openshr` | Médiateur SHR, pour ses recherches dans OpenCR |
| `ips` | module ips (`ips.username`) |
| `openmrs` | xds-sender (`xdssender.oshr.username`) |

### A1. Flux Patient du DME

```
PUT /CR/fhir/Patient/{OpenMRS person uuid}
Authorization: Basic isanteplus-<MSPP code>:…
Content-Type: application/fhir+json

{ "resourceType": "Patient", "id": "{uuid}", … }

```

* Corps : [SEDISH Patient (flux en temps réel du DME)](StructureDefinition-sedish-patient-emr.md).
* Il ne s'agit pas d'une mise à jour conditionnelle : OpenCR répond 404 à `PUT /Patient?identifier=…`.
* Réponse : le Patient soumis, renvoyé avec son id et `meta.versionId`/`lastUpdated` renseignés, l'étiquette clientid ajoutée lorsque le corps n'en avait pas, et l'étiquette CRUID (`http://openclientregistry.org/fhir/cruid`), ainsi que les en-têtes `Location` et `LocationCRUID`. Un lien `refer` ne figure dans la réponse que lorsque le dossier est nouveau ; lors d'une mise à jour, OpenCR ne l'ajoute qu'à la copie conservée.
* La réponse peut aussi porter les étiquettes de l'appariement. `http://openclientregistry.org/fhir/automatch|autoMatches` signifie que le dossier a été lié automatiquement au dossier d'une autre source. `http://openclientregistry.org/fhir/matchIssues|potentialMatches` ou `|conflictMatches` signifie qu'un appariement attend une révision dans la console OpenCR. Le DME ne lit ni l'une ni l'autre.
* Le DME prend l'identifiant SEDISH (CRUID) dans l'étiquette CRUID, sinon dans un lien `refer`. À défaut des deux, il vérifie que l'ECID conservé est toujours lié à ce dossier (`GET Patient?_id={ECID}&_include=Patient:link`), puis effectue la recherche `GET Patient?identifier=http://sedish-haiti.org/fhir/source-key|{key}&_include=Patient:link`.
* Sur un dossier existant, OpenCR fusionne : chaque tableau de la soumission, `meta.tag` compris, remplace le tableau conservé, et les champs que la soumission omet sont préservés.
* Réponses d'erreur : 
* 401 : `sendingApplication` ou `authtoken` ne correspond pas au client OpenHIM ;
* 500 OperationOutcome "Error adding patient to the client registry" : entre autres causes, aucun identifiant dans un système `internalid` (le journal d'OpenCR indique "no identifier for internalid") ;
* 404 "Cannot PUT" : une mise à jour conditionnelle.
 

### A2. Recherche dans le registre

| | |
| :--- | :--- |
| Recherche par identifiant | `GET /CR/fhir/Patient?_format=json&identifier={value}` |
| Recherche par nom | `GET /CR/fhir/Patient?_format=json&name:contains={word}`(une par mot) |
| Un seul dossier | `GET /CR/fhir/Patient/{id}?_format=json` |
| Dossier maître et ses dossiers de site | `GET /CR/fhir/Patient?_id={golden id}&_include=Patient:link` |
| Identifiant SEDISH (CRUID) d'un dossier de site | `GET /CR/fhir/Patient?identifier=http://sedish-haiti.org/fhir/source-key\|{key}&_include=Patient:link` |
| Patients similaires (registrationapp, là où elle est activée) | `GET /CR/fhir/Patient?family:contains=…&given:contains=…&birthdate=…&gender=…`, plus`phone`,`address-state:contains`et`address-city:contains`lorsqu'ils sont connus ; une date de naissance approximative est envoyée sous forme d'intervalle`birthdate` |

Un dossier maître (golden record) porte `meta.tag.code = 5c827da5-4858-4f3d-a50c-62ece001efea` (affichage "Golden Record", sans système) et des `link` de type `seealso` vers ses dossiers de site. Un dossier de site porte un lien `refer` vers son dossier maître.

### B2. Du pipeline vers le routeur

```
POST /consolidated/fhir
Authorization: Basic consolidated:…
Content-Type: application/fhir+json

{ "resourceType": "Bundle", "type": "transaction",
  "entry": [ { "resource": {…}, "request": { "method": "PUT", "url": "Patient/{id}" } }, … ] }

```

* Corps : [Bundle de transaction du pipeline consolidé](StructureDefinition-consolidated-transaction-bundle.md).
* Le routeur répond 200 lorsque tous les appels en aval ont réussi, et 502 sinon. Son Bundle de réponse contient une entrée par Patient et, si le SHR a été appelé, une entrée supplémentaire dont `outcome` contient la réponse du SHR.
* Le pipeline effectue jusqu'à trois tentatives, avec un délai croissant entre elles (backoff), en cas d'erreur 5xx ou d'erreur réseau, et ne réessaie pas un 4xx. Il ne marque une ligne comme envoyée qu'après un 200 ou un 201, et n'examine pas les résultats de chaque entrée.

### B3 et B4. Du routeur vers l'aval

* `GET /CR/fhir/Patient/{id}`, puis soit un `PUT /CR/fhir/Patient/{id}` complet soit, lorsqu'un client DME a écrit le dossier, un PUT qui n'ajoute que les identifiants manquants (par système et valeur), les extensions (par url), les téléphones, les contacts (par nom) et, si le dossier n'en a pas, une adresse. Si rien ne manque, il n'envoie aucun PUT.
* `POST /SHR/fhir` avec un seul Bundle de transaction composé d'entrées `PUT <type>/<id>` contenant toutes les ressources du bundle reçu, Patients compris. Il n'est pas envoyé pour un bundle ne contenant que des Patients.

### Résumé consolidé

Servi par le médiateur SHR sous `/SHR/ips`. Il ne s'agit pas d'interactions RESTful FHIR : chaque route reçoit l'identifiant dans le chemin.

| | | |
| :--- | :--- | :--- |
| `GET /SHR/ips/Patient/source-key/{mspp-patient_id}` | clé source | 404 |
| `GET /SHR/ips/Patient/{key}` | clé source | 404 |
| `GET /SHR/ips/Patient/isanteplus/{id}` | iSantePlus ID (non unique d'un site à l'autre) | 404 |
| `GET /SHR/ips/Patient/fpnid/{id}` | code national biométrique | 404 |
| `GET /SHR/ips/Patient/cruid/{id}` | identifiant du dossier maître | 200 avec un Bundle vide |

La réponse est un Bundle de type `document`. Sa première ressource est une Composition présentant ces propriétés :

* LOINC `60591-5`, titre "International Patient Summary", sujet le dossier maître ;
* des sections pour Patient Records, Allergies (`48765-2`), Problem List (`11450-4`), Medication Summary (`10160-0`), Encounters (`46240-8`), Service Requests, Diagnostic Reports (`30954-2`), Observations, Immunizations (`11369-6`) et Procedures (`47519-4`) ;
* des codes de section locaux tirés de [sections locales IPS de SEDISH](CodeSystem-sedish-ips-sections.md) ;
* `emptyReason` `unavailable` sur les sections vides.

La deuxième ressource est le Patient sujet :

* id = l'identifiant du dossier maître ;
* nom, sexe et date de naissance tirés du dossier maître, sinon du premier dossier de site qui les contient ;
* un identifiant par système, sauf pour la clé source, dont la valeur de chaque site est conservée.

Viennent ensuite les ressources cliniques de chaque dossier de site lié, lues dans HAPI par `?patient=Patient/{site record id}` pour AllergyIntolerance, Condition, MedicationRequest, MedicationStatement, Immunization, Procedure, DiagnosticReport, ServiceRequest, Observation et Encounter. Les ressources marquées `entered-in-error` sont exclues, et `subject` et `patient` sont réécrits vers le dossier maître.

La réponse n'est pas un Bundle document FHIR valide, car ses entrées sont des ressources nues (voir [Problèmes connus](known-issues.md#fhir-conformance)). Ce guide décrit donc la réponse ici au lieu d'en faire un profil.

