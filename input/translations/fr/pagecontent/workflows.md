Les exemples de cette page suivent une patiente fictive, Marie Exemple. Elle est enregistrée à Ste Anne (MSPP
75101, `patient_id` OpenMRS 1234), puis à Sainte Claire d'Assise (MSPP 54111, `patient_id` 5678).

### 1. Premier enregistrement (site A) {#1-first-registration-site-a}

1. L'agent enregistre la patiente sur la page d'enregistrement d'iSantePlus. Le module d'enregistrement crée la
   patiente avec l'adresse haïtienne, puis la rencontre d'enregistrement et ses observations.
2. Après la validation (commit), mpi-client envoie
   [`PUT /CR/fhir/Patient/93f54453-…`](Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.html) en tant que `isanteplus-75101`. La
   rencontre d'enregistrement déclenche un second export, qui ajoute le lieu de naissance et les contacts. mpi-client
   ignore un export tant qu'un autre pour le même patient est encore en cours, de sorte que ce second PUT peut être perdu.
3. Si des empreintes digitales ont été capturées, le module d'enregistrement les envoie au service national de
   dédoublonnage. Le service peut renvoyer un fpnid, qui est conservé comme Biometrics National Reference Code. Sa
   conservation enregistre de nouveau la patiente, ce qui envoie un autre PUT.
4. OpenCR crée un dossier maître (golden record), faute de correspondance à ce stade, et y relie le dossier source.
   Le DME conserve l'identifiant SEDISH (CRUID) comme ECID.
5. La page **Registre national (SEDISH)** (`isanteplus/registrationResult.page`, accessible depuis le tableau de bord
   du patient) affiche l'identifiant SEDISH et les dossiers de la patiente dans chaque site. Avec un seul site, elle
   affiche un seul dossier.

Le DME exporte dans un thread après la validation. Une page qui résout l'identifiant SEDISH immédiatement après
l'enregistrement peut donc s'exécuter avant qu'OpenCR ait répondu.

### 2. La patiente arrive au site B {#2-the-patient-arrives-at-site-b}

1. Sur *« Rechercher dossier de patient »*, l'agent saisit au moins deux caractères et clique sur la recherche dans le registre
   national.
2. Le serveur du DME interroge OpenCR via OpenHIM en tant que `isanteplus-54111` :
   * `GET /CR/fhir/Patient?_format=json&identifier={text}` lorsque le texte contient un chiffre et aucune espace ;
   * sinon `GET /CR/fhir/Patient?_format=json&name:contains={word}`, répété pour chaque mot.
3. Les dossiers maîtres sont masqués. Chaque dossier de site est listé avec les informations suivantes :
   * iSantePlus ID, Code National, Code ST, Code PC, code national biométrique et clé source ;
   * le site, tiré de l'étiquette `mspp-site` du dossier. Seul le pipeline ajoute cette étiquette, et le PUT suivant du
     DME la supprime (voir [Problèmes connus](known-issues.html)), si bien que le site est souvent vide.
4. **Créer le dossier local** envoie `GET /CR/fhir/Patient/{id}`. Il récupère ensuite le dossier maître du dossier et
   ses dossiers frères avec `GET /CR/fhir/Patient?_id={golden}&_include=Patient:link`
   ([exemple de réponse](Bundle-opencr-golden-search.html)). Il cherche une correspondance locale dans cet ordre :
   1. une clé source portant le préfixe MSPP de ce site ;
   2. la même clé sur un dossier frère, mais seulement lorsque les données démographiques concordent entièrement ;
   3. un patient local dont l'ECID est égal à l'identifiant SEDISH ;
   4. exactement un patient local ayant la même valeur d'identifiant, le même nom de famille, le même prénom et la
      même date de naissance.
5. S'il existe une correspondance locale, les identifiants sont rattachés à ce site et le dossier s'ouvre. Sinon, le
   formulaire d'enregistrement s'ouvre prérempli à partir du dossier du registre ; l'agent le vérifie et l'enregistre.
6. L'enregistrement crée un nouveau patient local avec un nouvel uuid, un nouvel iSantePlus ID et un nouveau Code
   National locaux, et une nouvelle clé source (`54111-5678`). mpi-client envoie
   [`PUT /CR/fhir/Patient/5cf6f96e-…`](Patient-5cf6f96e-4b24-4459-b040-afb6d2878258.html). OpenCR le relie au même dossier
   maître : dans cet exemple sur le code national biométrique (règle 1), sinon sur les règles démographiques.

Aucune donnée clinique n'est copiée dans la base de données du site B. Seuls l'identité saisie ou confirmée par
l'agent et l'ECID sont écrits localement.

### 3. La voie planifiée rattrape son retard {#3-the-scheduled-path-catches-up}

1. La tâche de synchronisation du site A copie les lignes de Marie Exemple vers Consolidé.
2. Le pipeline construit [son Patient](Bundle-consolidated-bundle-steanne.html) (même id, même clé source, avec en
   plus les étiquettes de site MSPP et du pipeline) et ses ressources cliniques, et envoie le
   [bundle de transaction](Bundle-consolidated-bundle-steanne.html) à `/consolidated/fhir`.
3. Le routeur constate que `isanteplus-75101` a écrit le dossier OpenCR ; il n'ajoute donc que ce que le DME n'a pas
   envoyé : identifiants, extensions (par exemple un lieu de naissance que seul Consolidé détient), téléphones,
   contacts, et une adresse si le dossier n'en a pas. Lorsqu'il ajoute quelque chose, les étiquettes du pipeline
   (site MSPP, source) et l'identifiant du client `consolidated` sont ajoutés avec. Lorsque rien ne manque, il n'écrit
   rien dans OpenCR. Il envoie ensuite le bundle au SHR par POST.
4. Le SHR [conserve](Bundle-shr-store-transaction-steanne.html) un Patient stub lié au dossier maître ainsi que les
   ressources cliniques sans modification.

Si le PUT du DME a échoué lors de l'enregistrement, cette voie crée tout de même le dossier source OpenCR. Il est
créé sous le même id et la même clé source, de sorte qu'un PUT ultérieur du DME le met à jour au lieu de le dupliquer.

### 4. Consultation du résumé au site B {#4-viewing-the-summary-at-site-b}

Sur la page du patient, **Continuité des Soins → Importer** récupère le résumé consolidé via `/SHR/ips`. Ce qui
s'exécute aujourd'hui dépend des modules installés (voir [Problèmes connus](known-issues.html)) :

* **module ips (`openmrs-module-ips`)** : `GET /SHR/ips/Patient/source-key/54111-5678` en tant que client OpenHIM
  `ips`. Le résumé n'est affiché que s'il contient un Patient portant la clé source de ce site ou, à défaut, ayant
  la même date de naissance et le même nom de famille.
* **xds-sender (déployé aujourd'hui)** : recherche le patient par iSantePlus ID. Les iSantePlus ID sont attribués par
  site, de sorte qu'une même valeur peut appartenir à des personnes différentes dans des sites différents.

Le SHR effectue les opérations suivantes :

1. il trouve le dossier maître à partir de l'identifiant ;
2. il lit chaque dossier de site lié dans OpenCR ;
3. il collecte dans HAPI les ressources cliniques de chaque dossier de site ;
4. il écarte tout ce qui est marqué `entered-in-error` ;
5. il réécrit `subject` et `patient` vers le dossier maître, dans sa réponse uniquement ;
6. il renvoie un seul Bundle dont le Patient sujet fusionne les données démographiques et conserve la clé source de
   chaque site.

Le résumé est affiché, non importé. Il n'est conservé comme obs que lorsque `ips.concept` est défini.
