# Architecture et acteurs - SEDISH Roaming Care Implementation Guide v0.1.0

## Architecture et acteurs

 
Cette page comprend des traductions de la langue source originale dans laquelle le guide a été rédigé. Des informations sur ces traductions et des instructions sur la manière de fournir un retour d'information sur les traductions sont disponibles [ici](translationinfo.md). 

### Acteurs

| | | | |
| :--- | :--- | :--- | :--- |
| DME iSantePlus | OpenMRS dans chaque site, avec le module mpi-client, le module fhir2 d'OpenMRS et la recherche dans le registre d'iSantePlus | Envoie chaque Patient local en temps réel ; interroge le registre ; affiche l'identifiant SEDISH (CRUID) et les dossiers de la personne dans les autres sites ; récupère le résumé du patient multisite | [DME iSantePlus](CapabilityStatement-ISantePlusEMR.md) |
| Synchronisation des sites | Une tâche planifiée sur chaque site et un récepteur sur le serveur central | Copie les lignes de la base de données du site vers Consolidé. Pas de FHIR | aucune |
| Consolidé | La base de données nationale | Contient les lignes de tous les sites, chacune identifiée par`mspp_code`et l'identifiant entier local du site | aucune |
| Pipeline consolidé | [DIGI-UW/sedish-fhir-pipeline](https://github.com/DIGI-UW/sedish-fhir-pipeline) | Convertit Consolidé en FHIR et envoie des Bundles de transaction à intervalle court | [Pipeline consolidé](CapabilityStatement-ConsolidatedPipeline.md) |
| OpenHIM | Couche d'interopérabilité | Authentifie chaque client par HTTP Basic et achemine par canal | voir[Transactions](api.md#openhim-channels) |
| Médiateur routeur FHIR | [DIGI-UW/fhir-router-mediator](https://github.com/DIGI-UW/fhir-router-mediator) | Répartit les Bundles du pipeline : les Patient vers OpenCR, le Bundle entier vers le SHR | [Routeur FHIR](CapabilityStatement-FHIRRouterMediator.md) |
| OpenCR | Registre national avec appariement par Elasticsearch | Apparie les dossiers de site avec cinq règles déterministes et conserve un dossier maître (golden record) par personne | [OpenCR](CapabilityStatement-OpenCRviaOpenHIM.md) |
| Shared Health Record | Médiateur SHR ([DIGI-UW/shared-health-record](https://github.com/DIGI-UW/shared-health-record)) devant HAPI FHIR | Conserve les données cliniques avec des Patient stubs ; sert le résumé consolidé | [SHR](CapabilityStatement-SharedHealthRecord.md) |
| Service national de dédoublonnage biométrique | Service JSON appelé par le module d'enregistrement | Attribue l'identifiant national par empreinte digitale (fpnid) sur lequel la règle 1 d'OpenCR établit le lien | aucune |

### Voie A : identité en temps réel

1. Un agent enregistre un patient, ou un clinicien enregistre une rencontre comportant des observations.
1. Après la validation (commit) en base de données, mpi-client construit le Patient à partir du dossier OpenMRS, ne garde que les identifiants qui ont un système FHIR, ajoute la clé source et envoie`PUT /CR/fhir/Patient/{OpenMRS uuid}`, authentifié en tant que`isanteplus-<code MSPP>`.
1. OpenCR conserve le dossier source et l'étiquette avec l'identifiant du client émetteur. Il exécute ses règles de décision et relie le dossier à un dossier maître, existant ou nouveau.
1. Le DME lit l'identifiant SEDISH (CRUID) dans la réponse : d'abord l'étiquette CRUID, puis un lien`refer`. Si aucun des deux n'est présent, il vérifie que l'ECID conservé est toujours lié à ce dossier, et seulement ensuite interroge OpenCR par clé source. Il conserve l'identifiant SEDISH comme identifiant ECID du patient.

Un PUT en échec n'est pas relancé (voir [Problèmes connus](known-issues.md#identity)). Le dossier parvient à OpenCR lors de l'enregistrement suivant ou par la voie B.

### Voie B : voie consolidée planifiée

1. **Du site vers Consolidé (hors FHIR).**Sur chaque site, une tâche planifiée envoie des lots de lignes non synchronisées en JSON sur HTTPS au serveur central, qui les écrit dans Consolidé. Cette étape sort du cadre de ce guide.
1. **De Consolidé vers FHIR.**À chaque cycle, le pipeline :
* copie les lignes modifiées dans sa propre base de données ;
* reconstruit ses modèles FHIR ;
* envoie par POST `Bundle.type = transaction` à OpenHIM `/consolidated/fhir` en tant que client OpenHIM `consolidated` : des pages d'au plus 100 Patient modifiés, puis un Bundle par patient dont les données cliniques ont changé, puis toutes les Location.

1. **Routeur.**Pour chaque Patient, le routeur lit`GET /CR/fhir/Patient/{id}`. Si un autre client (un DME) a écrit ce dossier, le routeur n'ajoute que ce qui manque. Sinon, il envoie le Patient entier par PUT. Si le Bundle contient des ressources cliniques, le routeur envoie ensuite par POST le Bundle entier, Patient compris, à`/SHR/fhir`en une seule transaction.
1. **SHR.**Le SHR résout chaque Patient dans OpenCR, identifiant par identifiant, et ajoute un lien`refer`vers le dossier maître. Il réduit le Patient à un[stub](StructureDefinition-shr-patient-stub.md), ajoute un stub pour le dossier maître et conserve le Bundle dans HAPI. Les ressources cliniques gardent leur sujet local`Patient/{id}`.

En option, le rapprochement marque comme `entered-in-error`, à un intervalle configurable, toute ressource clinique du SHR que le pipeline ne produit plus.

### Voie C : résumé dans un autre site

Les routes `/ips` du SHR trouvent le dossier maître dans OpenCR à partir de n'importe quel identifiant d'un dossier de site. Elles lisent dans HAPI les données cliniques de chaque dossier de site lié et renvoient un seul Bundle de résumé, dans lequel les références `subject` et `patient` pointent vers le dossier maître. Voir [Transactions](api.md#consolidated-summary).

### Convergence des voies

| | | |
| :--- | :--- | :--- |
| Client OpenHIM | `isanteplus-<code MSPP>` | `consolidated` |
| `Patient.id` | uuid de la personne dans OpenMRS | le même uuid, conservé par Consolidé |
| Clé source | `<registration.msppCode>-<patient_id>` | `<mspp_code>-<patient_id>` |
| Étiquette de site MSPP | aucune | `meta.tag``http://sedish-haiti.org/fhir/mspp-site` |
| Identifiant national biométrique | l'identifiant du DME, si son type a un système FHIR | la correspondance nationale des empreintes digitales, statut UNIQUE ou DOUBLON |
| Sur un dossier OpenCR existant | fusionne : chaque tableau envoyé (identifiants, noms,`meta.tag`, …) remplace celui conservé ; les champs omis sont préservés | ajoute ce qui manque si un DME a écrit le dossier, sinon envoie le dossier entier par PUT |

Le `registration.msppCode` de chaque DME DOIT être égal au `mspp_code` que Consolidé détient pour ce site. Sinon, les deux flux produisent deux clés sources différentes pour un même dossier.

