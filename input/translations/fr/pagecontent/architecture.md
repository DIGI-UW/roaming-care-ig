### Acteurs {#actors}

| Acteur | Description | Rôle dans la continuité des soins entre sites | Capacités |
|---|---|---|---|
| DME iSantePlus | OpenMRS 2 dans chaque site, avec `santedb-mpiclient` 1.1.10-SNAPSHOT, fhir2 1.11.0 et la recherche dans le registre d'iSantePlus | Envoie chaque Patient local en temps réel ; interroge le registre ; affiche l'identifiant SEDISH (CRUID) et les dossiers de la personne dans les autres sites ; récupère le résumé du patient multisite | [DME iSantePlus](CapabilityStatement-ISantePlusEMR.html) |
| Synchronisation des sites CHARESS | `facility_syncronization.py` sur chaque site (cron) et `central_syncronization.py` sur l'hôte de Consolidé | Copie les lignes de la base de données du site vers Consolidé. Pas de FHIR | aucune |
| Consolidé | Une base de données MySQL centrale | Contient les lignes de tous les sites, chacune identifiée par `mspp_code` et l'identifiant entier local du site | aucune |
| Pipeline consolidé | [DIGI-UW/sedish-fhir-pipeline](https://github.com/DIGI-UW/sedish-fhir-pipeline) : modèles SQLMesh et un chargeur Python, déployé sous le nom `data-pipeline-consolidated-server` | Convertit Consolidé en FHIR et envoie des bundles de transaction toutes les 30 secondes | [Pipeline consolidé](CapabilityStatement-ConsolidatedPipeline.html) |
| OpenHIM | Couche d'interopérabilité | Authentifie chaque client par HTTP Basic et achemine par canal | voir [Transactions](api.html#openhim-channels) |
| Médiateur routeur FHIR | [DIGI-UW/fhir-router-mediator](https://github.com/DIGI-UW/fhir-router-mediator) | Répartit les bundles du pipeline : les Patients vers OpenCR, le bundle entier vers le SHR | [Routeur FHIR](CapabilityStatement-FHIRRouterMediator.html) |
| OpenCR | Registre national (`itechuw/opencr:develop`, appariement par Elasticsearch) | Apparie les dossiers de site avec cinq règles déterministes et conserve un dossier maître (golden record) par personne | [OpenCR](CapabilityStatement-OpenCRviaOpenHIM.html) |
| Shared Health Record | Médiateur SHR ([DIGI-UW/shared-health-record](https://github.com/DIGI-UW/shared-health-record) `develop`) devant HAPI FHIR 7.0.3 | Conserve les données cliniques avec des Patient stubs ; sert le résumé consolidé | [SHR](CapabilityStatement-SharedHealthRecord.html) |
| Service national de dédoublonnage biométrique | Service JSON appelé par le module d'enregistrement | Attribue l'identifiant national par empreinte digitale (fpnid) sur lequel la règle 1 d'OpenCR établit le lien | aucune |

### Voie A : identité en temps réel {#path-a-real-time-identity}

1. Un agent enregistre un patient, ou un clinicien enregistre une rencontre comportant des observations.
2. Après la validation (commit) en base de données, mpi-client lance un thread en arrière-plan. Ce thread construit
   le Patient avec le PatientTranslator de fhir2 et filtre ses identifiants. Il ajoute ensuite la clé source et envoie
   `PUT /CR/fhir/Patient/{OpenMRS uuid}`, en authentification Basic sous `isanteplus-<MSPP code>`.
3. OpenCR conserve le dossier source et l'étiquette avec l'identifiant du client émetteur. Il exécute ses règles de
   décision et relie le dossier à un dossier maître, existant ou nouveau.
4. Le DME lit l'identifiant SEDISH (CRUID) dans la réponse : d'abord l'étiquette CRUID, puis un lien `refer`. Si
   aucun des deux n'est présent, il vérifie que l'ECID conservé est toujours lié à ce dossier, et seulement ensuite
   interroge OpenCR par clé source. Il conserve l'identifiant SEDISH comme identifiant ECID du patient.

Les échecs sont journalisés puis abandonnés, et rien ne les relance. Le dossier parvient à OpenCR lors de
l'enregistrement suivant ou par la voie B.

### Voie B : voie consolidée planifiée {#path-b-scheduled-consolidated}

1. **Du site vers Consolidé (hors FHIR).** Sur chaque site, une tâche cron envoie des lots de lignes non
   synchronisées en JSON sur HTTPS au serveur central, qui les écrit dans la base de données de Consolidé. La documentation de
   CHARESS indique une fréquence de 10 minutes. Les programmes de synchronisation ne se trouvent dans aucun des
   dépôts à partir desquels ce guide a été établi.
2. **De Consolidé vers FHIR.** Toutes les 30 secondes, le pipeline effectue les opérations suivantes :
   * il copie les lignes modifiées dans sa propre base MySQL (mode SYNC), en comparant les horodatages lorsqu'une
     table en possède et une empreinte (hash) de la ligne dans le cas contraire ;
   * il exécute les modèles SQLMesh ;
   * il envoie par POST `Bundle.type = transaction` à OpenHIM `/consolidated/fhir` en tant que client OpenHIM
     `consolidated`. Il envoie des pages d'au plus 100 Patients modifiés, puis un bundle par patient dont les
     données cliniques ont changé, puis toutes les Locations.
3. **Routeur.** Pour chaque Patient, le routeur envoie `GET /CR/fhir/Patient/{id}`. Si un autre client (un DME) a
   écrit ce dossier, le routeur n'ajoute que ce qui manque. Sinon, il envoie le Patient entier par PUT. Si le bundle
   contient des ressources cliniques, le routeur envoie ensuite par POST le bundle entier, Patients compris, à
   `/SHR/fhir` en une seule transaction.
4. **SHR.** Le SHR résout chaque Patient dans OpenCR, identifiant par identifiant, et ajoute un lien `refer` vers le
   dossier maître. Il réduit le Patient à un [stub](StructureDefinition-shr-patient-stub.html) et ajoute un stub
   pour le dossier maître. Il conserve ensuite le bundle dans HAPI. Les ressources cliniques gardent leur sujet
   local `Patient/{id}`.

En option, le rapprochement (`RECONCILE_RETRACT_EVERY`, 3600 s dans la PR 10) marque comme `entered-in-error` toute
ressource clinique du SHR que le pipeline ne produit plus.

### Voie C : résumé dans un autre site {#path-c-summary-at-another-site}

Les routes `/ips` du SHR trouvent le dossier maître dans OpenCR à partir de n'importe quel identifiant d'un dossier
de site. Elles lisent ensuite dans HAPI les données cliniques de chaque dossier de site lié et renvoient un seul
Bundle de résumé. Dans ce Bundle, les références `subject` et `patient` sont réécrites vers le dossier maître. Voir
[Transactions](api.html#consolidated-summary).

### Convergence des voies {#how-the-paths-converge}

| | Voie A (DME) | Voie B (pipeline) |
|---|---|---|
| Client OpenHIM | `isanteplus-<MSPP code>` | `consolidated` |
| `Patient.id` | uuid de la personne dans OpenMRS | le même uuid, issu de `person_openmrs.uuid` dans Consolidé |
| Clé source | `<registration.msppCode>-<patient_id>` | `<mspp_code>-<patient_id>` |
| Étiquette de site MSPP | aucune | `meta.tag` `http://sedish-haiti.org/fhir/mspp-site` |
| Identifiant national biométrique | l'identifiant du DME, si son type a une ligne de système | `national_fingerprint_mapping`, statut UNIQUE ou DOUBLON |
| Sur un dossier OpenCR existant | fusionne : chaque tableau envoyé (identifiants, noms, `meta.tag`, …) remplace celui conservé ; les champs omis sont préservés | ajoute ce qui manque si un DME l'a écrit, sinon envoie le dossier entier par PUT |

`registration.msppCode` sur chaque DME doit être égal au `mspp_code` que Consolidé détient pour ce site. Sinon, les
deux flux produisent deux clés sources différentes pour un même dossier.
