Voici les points où un composant de SEDISH s'écarte de FHIR R4, d'un autre composant ou de sa propre
documentation. Chaque point cite le code. Les points marqués **confirmé en production** ont aussi été observés dans le trafic
réel : un échantillon de 22 bundles du pipeline consolidé, extrait du journal des transactions d'OpenHIM le
2026-12-04 et validé contre les profils de ce guide. Les chemins sont relatifs au dépôt nommé, au commit indiqué sur la page
[Accueil](index.html).

### Conformité FHIR de ce qui est envoyé {#fhir-conformance-of-what-is-sent}

| # | Problème | Où | Effet |
|---|---|---|---|
| 1 | Le pipeline écrit des dateTime sans fuseau horaire (`2026-11-20T10:15:00`), y compris `Observation.issued`, qui est un `instant` | sedish-fhir-pipeline `models/fhir/encounter.sql:55`, `models/fhir/observation.sql:95` | Pas du FHIR valide quand une heure est présente. HAPI l'a accepté ; un validateur strict ne l'accepte pas. Les exemples de ce guide ajoutent `-05:00`. **Confirmé en production** : chaque Encounter et chaque Observation de l'échantillon. |
| 2 | Le pipeline envoie un `null` JSON pour les valeurs source manquantes (p. ex. `"address": null`, `"valueString": null`) | `examples/patient-no-national-id.json:23`, `models/fhir/patient.sql:50-52` | Pas du JSON FHIR valide. **Confirmé en production** : parties d'adresse et de lieu de naissance vides sur des Patients, valeurs `city` (27) et `state` (9) vides, `address3` vide sur 9 Locations sur 150. |
| 3 | Les codages de concepts n'ont pas de `system` | `models/fhir/allergy_intolerance.sql:21-24`, `models/fhir/encounter.sql:59` | Les codes ne peuvent être ni liés à un jeu de valeurs ni traduits. En attente des tables de référence des concepts dans Consolidé (`README.md:138-141`). |
| 4 | La réconciliation retire en définissant `status = entered-in-error` sur tous les types, y compris Condition et AllergyIntolerance, qui n'ont pas de `status` | `loader/reconcile.py:56-62` | Ces retraits ne sont pas du FHIR valide. HAPI rejette l'élément inconnu ou l'ignore, si bien que la Condition ou l'allergie peut rester dans le résumé du patient (non vérifié). |
| 5 | Les entrées du Bundle de résumé du SHR sont des ressources nues, sans `fullUrl` ni `resource` | shared-health-record `src/workflows/ipsWorkflows.ts:593-610` | Pas un Bundle document FHIR valide, ni conforme à l'IPS. Non profilé ici. |
| 6a | Les bundles de transaction ne portent pas d'`entry.fullUrl` : ceux du pipeline, ceux du routeur vers le SHR et ceux du SHR vers HAPI | sedish-fhir-pipeline `loader/push_to_openhim.py:220` ; fhir-router-mediator `src/router.js:54-63` | Les validateurs FHIR R4 signalent chaque entrée comme une erreur, et les références relatives à l'intérieur d'un tel bundle ne peuvent pas être résolues par rapport à lui. HAPI l'accepte. Les exemples de ce guide ajoutent un `fullUrl`. **Confirmé en production** : chaque entrée de chaque bundle de l'échantillon. |
| 6 | La réponse du routeur n'est pas une `transaction-response` conforme : une entrée par Patient plus une pour le SHR | fhir-router-mediator `src/router.js:180-189` | Les clients ne peuvent pas faire correspondre les entrées de la réponse à celles de la requête. |

### Identité {#identity}

| # | Problème | Où | Effet |
|---|---|---|---|
| 7 | Le PUT de Patient du DME n'est pas relancé. Les échecs sont journalisés puis abandonnés | iSantePlus mpi-client `FhirMpiClientServiceImpl.java:789-800` | OpenCR ne reçoit pas le dossier avant le prochain enregistrement ou avant que la voie B l'envoie. |
| 8 | Le DME exporte après le commit, dans un thread | mpi-client `aop/ApresCommit.java:29-47` | Une page qui résout l'identifiant SEDISH juste après l'enregistrement peut s'exécuter avant la réponse d'OpenCR. |
| 9 | La réponse d'OpenCR à une écriture porte l'étiquette CRUID, mais un lien `refer` seulement si le dossier vient d'être créé | client-registry-fork `server/lib/routes/fhir.js:325-342`, `server/lib/mixins/matchMixin.js:1238-1240` | Pas un problème pour le DME, qui lit d'abord l'étiquette CRUID. Un client qui s'appuie sur le lien `refer` doit, lors d'une mise à jour, relire le dossier ou rechercher par clé source. |
| 10 | L'étiquette de dossier maître (golden record) n'a pas de système, et le SHR et xds-sender détectent les dossiers maîtres par ce seul code | client-registry-fork `server/lib/fhir.js:287-291` ; shared-health-record `src/routes/fhir.ts:82`, `:300` ; xds-sender `ShrRetriever.java:69-73` | Toute étiquette portant ce code y est prise pour un dossier maître. Le mpi-client du DME et la recherche dans le registre se fient d'abord au sens des liens (`GoldenRecords.java:35-66`). |
| 11 | Dans la recherche de patients similaires, le système et la valeur sont passés dans l'ordre inverse pour chaque identifiant, y compris les identifiants biométriques | mpi-client `FhirMpiClientServiceImpl.java:383-384`, `:395-400` (d'après l'API HAPI, non exécuté) | La recherche envoie `identifier={value}\|{type name}` et ne trouve aucune correspondance sur les identifiants. |
| 12 | Le téléphone peut être envoyé deux fois : une fois depuis l'attribut de point de contact de fhir2, une fois ajouté par mpi-client | mpi-client `FhirMpiClientServiceImpl.java:714-722` | `telecom` en double, quand les deux pointent vers `Telephone Number`. |
| 13 | Code PC n'a pas de ligne de système créée par fhir2 | fhir2 1.11.0 personnalisé `liquibase.xml:1077-1130` | Code PC n'est pas envoyé si la ligne n'est pas ajoutée à la main. |

| 13a | Un PUT du DME remplace le tableau `meta.tag` conservé, car OpenCR fusionne les mises à jour en remplaçant chaque tableau conservé par le tableau soumis | client-registry-fork `server/lib/mixins/matchMixin.js:1202`, `:1354-1360` ; le DME n'envoie aucune étiquette | Les étiquettes de site MSPP et de source du pipeline sont supprimées à chaque enregistrement dans le DME. Le routeur n'écrit pas dans le seul but d'ajouter des étiquettes (fhir-router-mediator `src/router.js:232-235`), si bien que la recherche dans le registre n'affiche souvent aucun site pour un dossier. |
| 13b | mpi-client saute un export tant qu'un autre pour le même patient est en cours | mpi-client `aop/PatientUpdateWorker.java:74-78` | Le PUT de la rencontre d'enregistrement, qui porte le lieu de naissance et les contacts, peut être perdu. |
| 13c | Le routeur envoie un PUT complet quand son GET du dossier existant échoue (délai dépassé, 5xx, 401) | fhir-router-mediator `src/router.js:115-145` | Un dossier écrit par un DME peut être remplacé par la version du pipeline. |

### Voie consolidée {#consolidated-path}

| # | Problème | Où | Effet |
|---|---|---|---|
| 14 | Un envoi en échec ne fait pas sortir le chargeur avec un code non nul, donc le cycle n'est pas marqué en attente | sedish-fhir-pipeline `loader/push_to_openhim.py:371-381`, `loader/run_continuous.sh:49-53` | Après un échec, rien n'est relancé tant qu'aucune ligne source ne change. |
| 15 | Quand l'appel au SHR échoue, le routeur a déjà écrit les Patient dans OpenCR et ne les annule pas | fhir-router-mediator `src/router.js:110-188` | Le routeur répond 502 et le pipeline renvoie plus tard le bundle entier, donc OpenCR est réécrit ; les PUT sont idempotents, mais OpenCR et le SHR divergent jusqu'à ce que le renvoi réussisse. |
| 16 | Observation, MedicationRequest et Immunization peuvent référencer une Encounter annulée | `models/fhir/observation.sql:131-132` | HAPI tourne avec `auto_create_placeholder_reference_targets=true`, donc au lieu d'échouer il crée une Encounter de substitution vide (déduit du comportement documenté de HAPI, non exécuté). |
| 17 | Les Location sont envoyées après les bundles cliniques à chaque cycle | `loader/push_to_openhim.py:371-375` | Lors d'un premier chargement, HAPI crée une Location de substitution vide, que le bundle de Location remplit ensuite (déduit, non exécuté). |
| 18 | Les id de Condition et de MedicationRequest sont des hachages de leur contenu | `models/fhir/condition.sql:38-39`, `models/fhir/medication_request.sql:36` | Modifier la date d'un diagnostic crée une nouvelle Condition. Deux prescriptions d'un même médicament dans une même rencontre sont fusionnées en une seule. |
| 19 | Le routeur envoie les Patient au SHR avec toutes leurs données démographiques, que le SHR supprime ensuite | fhir-router-mediator `src/router.js:165` ; shared-health-record `src/routes/fhir.ts:342` | Des données démographiques traversent le canal `/SHR/fhir` alors que le SHR ne les conserve pas. |
| 19a | Le pipeline ne filtre pas les sites : chaque site que contient Consolidé arrive dans OpenCR et le SHR, pas seulement les trois de sedish PR 10 | sedish-fhir-pipeline `models/fhir/patient.sql:299` (n'écarte que les lignes annulées) | **Confirmé en production** : 8 des 25 écritures du routeur vers OpenCR échantillonnées (2026-12-03) venaient du site 92109, dont la Location dans Consolidé s'appelle « DEMO 4 ». Si ce site contient des patients de test, OpenCR peut les apparier à de vrais patients. Le site 92109 ne figure pas dans la liste des [sites MSPP](CodeSystem-mspp-site.html) de ce guide. |
| 20 | Les programmes de synchronisation site-Consolidé ne figurent dans aucun des dépôts à partir desquels ce guide a été construit | charess-org/isalteplus-consolidated `ARCHITECTURE_REFERENCE.md:25` | Le calendrier de synchronisation et la gestion des échecs sont tels que documentés, non tels que vérifiés. **Nécessite un accès** au code de Facility-Server et Central-Server de CHARESS. |

### Récupération du résumé du patient {#summary-retrieval}

| # | Problème | Où | Effet |
|---|---|---|---|
| 21 | Le module ips n'est installé sur aucune instance SEDISH. Ce qui tourne est xds-sender 2.5.8-SNAPSHOT, qui recherche par iSantePlus ID | sedish PR 10 `CONFIGURATION.md:144`, `:209-218` | Les iSantePlus ID se répètent d'un site à l'autre, donc un résumé du patient peut appartenir à quelqu'un d'autre. |
| 22 | Ni le code source de xds-sender 2.5.8-SNAPSHOT dans charess-org/iSantePlus ni l'omod 2.6.1 ne lit `xdssender.ipsEndpoint`. La récupération du résumé dans ce source recherche dans `xdssender.mpiEndpoint` par iSantePlus ID, puis dans `xdssender.exportCcdEndpoint` avec `_revinclude=*` | iSantePlus `openmrs-module-xds-sender-2.5.8-SNAPSHOT/.../ShrRetriever.java:44-131` | Soit la version déployée diffère de ce source, soit le bouton Importer n'utilise pas `/SHR/ips`. **Nécessite un accès** à l'omod déployé. |
| 23 | `/SHR/ips/Patient/cruid/{id}` renvoie 200 avec un Bundle vide quand rien n'est trouvé ; les autres routes renvoient 404 | shared-health-record `src/routes/ips.ts:68-77` | Les appelants doivent vérifier si le Bundle est vide. |
| 24 | Le résumé du patient ne trouve des données cliniques que si l'id du dossier source dans OpenCR est égal à l'id du Patient que les données cliniques référencent dans HAPI | shared-health-record `src/workflows/ipsWorkflows.ts:533-564` | C'est le cas parce que les deux voies utilisent l'uuid OpenMRS comme `Patient.id`. |

| 24a | Le SHR lie un Patient au dossier maître trouvé par le premier de ses identifiants qui en trouve un, en les essayant dans l'ordre d'envoi. Le pipeline envoie les identifiants de site (iSantePlus ID en premier) avant la clé source | shared-health-record `src/routes/fhir.ts:63-91` ; sedish-fhir-pipeline `models/fhir/patient.sql:65-135` | Un iSantePlus ID qui appartient à des personnes différentes dans deux sites peut lier le stub au dossier maître d'une autre personne, et le résumé du patient fusionne alors deux personnes (déduit du code, non exécuté). |

### OpenHIM et sécurité {#openhim-and-security}

| # | Problème | Où | Effet |
|---|---|---|---|
| 25 | Chaque client de site a le rôle `emr`, que `/consolidated/fhir` et `/SHR/fhir` autorisent tous deux | sedish PR 10 `packages/interoperability-layer-openhim/importer/volume/openhim-import.json:760`, `:356` | Les identifiants de connexion de n'importe quel site permettent de publier des bundles du pipeline ou d'écrire dans le SHR. |
| 25a | L'OpenHIM de production n'a pas de client `isanteplus-54111`, bien que le `openhim-import.json` de la PR 10 en définisse un. Le seul client de Sainte Claire d'Assise y est `claire`, qui transporte le trafic de laboratoire | OpenHIM `/clients` le 2026-12-04 ; PR 10 `openhim-import.json:189`, `CONFIGURATION.md:122` | Le mpi-client de Sainte Claire s'authentifie comme `isanteplus-54111`, donc ses PUT de Patient sont refusés et la voie en temps réel ne fonctionne pas pour ce site. Ses patients n'atteignent OpenCR que par la voie consolidée. |
| 26 | `/SHR/fhir` autorise le rôle `pipeline`, qu'aucun client ne possède | `openhim-import.json:356` | Configuration morte. |
| 27 | Les DME répondent à `GET /openmrs/ws/rest/v1/systemsetting` sans authentification, y compris pour `mpi-client.security.authtoken` | PR 10 `CONFIGURATION.md:367-370` (vérifié le 2026-11-19) | Les mots de passe des clients OpenHIM sont lisibles par quiconque peut atteindre le port 8080. Les changer après la correction. |
| 28 | mpi-client journalise la valeur de chaque propriété globale au niveau INFO, mot de passe compris | mpi-client `MpiClientConfiguration.java:117` | Des secrets dans les journaux du DME. |

### Documentation en désaccord avec le code {#documentation-that-disagrees-with-the-code}

| # | Ce que dit le document | Ce que fait le code |
|---|---|---|
| 29 | PR 10 `CONFIGURATION.md:183`, `:264`, `:288` décrivent le flux du DME comme `POST /CR/fhir` | `PUT /CR/fhir/Patient/{uuid}` (mpi-client `FhirMpiClientServiceImpl.java:775-779`) |
| 30 | PR 10 `CONFIGURATION.md:185` indique que `mpi-client.endpoint.match.addr` affiche les candidats du registre et n'est défini que sur 44 | Aucun code ne le lit. Il est défini sur les instances 18 et 44, à `https://openhimcore.test.sedish.net/CR/match`, et non sur l'hôte de production (lu via REST, 2026-12-04) |
| 31 | PR 10 `CONFIGURATION.md:152-167` insère dans la colonne `patient_identifier_type` | La colonne est `patient_identifier_type_id` (fhir2 `liquibase.xml:934`), donc le SQL tel qu'écrit échoue |
| 32 | PR 10 `CONFIGURATION.md:192` indique qu'un `mpi-client.goldenRecordUuid` vide ne conserve aucun identifiant SEDISH | Une valeur vide est remplacée par la valeur par défaut intégrée, et les dossiers maîtres sont détectés par leurs liens (`MpiClientConfiguration.java:122-133`, `GoldenRecords.java:35-48`) |
| 33 | sedish-fhir-pipeline `models/fhir/patient.sql:122-125` indique que le chargeur utilise un PUT conditionnel | Il envoie `PUT Patient/{id}` (`loader/push_to_openhim.py:220`) |
| 34 | Le `README.md` de fhir-router-mediator indique que seules les ressources cliniques vont au SHR, et que le SHR réécrit les sujets vers le dossier maître | Les Patient sont inclus (`src/router.js:165`). Le SHR déployé (`mpiLinkOnly: true`) ne réécrit les sujets que dans la réponse de résumé du patient |
