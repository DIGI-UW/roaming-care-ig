Cette page liste les limites connues des composants que couvre ce guide : les points où ce qu'un composant envoie ou
accepte s'écarte de FHIR R4, des profils de ce guide ou de ce qu'attend un autre composant. Les implémenteurs
DEVRAIENT en tenir compte lorsqu'ils construisent ou connectent un système. Chaque limite devrait être levée dans une
version ultérieure du composant concerné, et ce guide sera mis à jour à ce moment-là.

### Conformité FHIR {#fhir-conformance}

| # | Limite | Composant | Effet |
|---|---|---|---|
| 1 | Les dateTime sont envoyés sans fuseau horaire (par exemple `2026-11-20T10:15:00`), y compris `Observation.issued`, qui est un `instant` | Pipeline consolidé | Pas du FHIR valide quand une heure est présente. HAPI les accepte ; un validateur strict les rejette. Les exemples de ce guide incluent un décalage horaire. |
| 2 | Les valeurs source manquantes sont envoyées sous forme de `null` JSON (par exemple `"address": null`) | Pipeline consolidé | Pas du JSON FHIR valide. Les parties d'adresse et de lieu de naissance vides sont le cas le plus fréquent. |
| 3 | Les codes de concept et de type de rencontre portent un uuid de concept OpenMRS sans `system` (les codes de médicament en ont un) | Pipeline consolidé | Les codes ne peuvent être ni liés à un jeu de valeurs ni traduits. Lorsque le concept n'a pas d'uuid, le code est l'id du concept complété par des `A`. |
| 4 | Les entrées du Bundle de résumé sont des ressources nues, sans `fullUrl` ni `resource` | Shared Health Record | Pas un Bundle document FHIR valide, ni conforme à l'IPS. Ce guide décrit le résumé du patient sur la page [Transactions](api.html#consolidated-summary) au lieu d'en faire un profil. |
| 5 | Les Bundles de transaction ne portent pas d'`entry.fullUrl`. Le SHR transmet un Bundle reçu tel quel ; les entrées qu'il ajoute lui-même n'en ont pas | Pipeline consolidé, routeur FHIR, Shared Health Record | Les validateurs FHIR R4 signalent chaque entrée comme une erreur, et les références relatives à l'intérieur du Bundle ne peuvent pas être résolues par rapport à lui. HAPI les accepte. Les exemples de ce guide incluent un `fullUrl`. |
| 6 | La réponse du routeur n'est pas une `transaction-response` conforme : elle contient une entrée par Patient distinct, plus une pour le SHR lorsque le Bundle porte des ressources cliniques, et aucune pour les ressources cliniques | Routeur FHIR | Les clients ne peuvent pas faire correspondre les entrées de la réponse à celles de la requête lorsqu'un Bundle porte des ressources cliniques ou répète un Patient. |

### Identité {#identity}

| # | Limite | Composant | Effet |
|---|---|---|---|
| 7 | Un PUT de Patient en échec est journalisé et n'est pas relancé | DME iSantePlus | OpenCR n'a pas le dossier avant le prochain enregistrement, ou avant que la voie consolidée l'envoie. |
| 8 | Le DME exporte le Patient dans un thread en arrière-plan après la validation (commit) en base de données | DME iSantePlus | Une page qui résout l'identifiant SEDISH juste après l'enregistrement peut s'exécuter avant la réponse d'OpenCR. |
| 9 | La réponse d'OpenCR à une écriture porte un lien `refer` seulement lorsque le dossier source est nouveau, que son dossier maître le soit ou non ; l'étiquette CRUID figure sur chaque réponse réussie, toujours en HTTP 200, créations comprises | OpenCR | Un client qui s'appuie sur le lien `refer` DOIT, lors d'une mise à jour, relire le dossier ou rechercher par clé source. Le DME lit d'abord l'étiquette CRUID. |
| 10 | L'étiquette de dossier maître (golden record) n'a pas de système, et certains lecteurs détectent les dossiers maîtres par ce seul code | OpenCR, Shared Health Record, xds-sender | Toute étiquette portant ce code est prise pour un dossier maître par ces lecteurs. xds-sender ne regarde en outre que la première étiquette, et manque donc un dossier maître dont l'étiquette n'est pas la première. Le DME se fie d'abord au sens des liens. |
| 11 | La recherche de patients similaires n'envoie aucun identifiant de site, et envoie l'id biométrique du sujet avec la valeur à la place du système et un nom de type d'identifiant à la place de la valeur | DME iSantePlus | La recherche ne peut pas trouver un patient par identifiant. |
| 12 | Le téléphone peut être envoyé deux fois | DME iSantePlus | `telecom` contient un doublon lorsque l'attribut du téléphone est aussi l'attribut de point de contact de fhir2. |
| 13 | Code PC n'est envoyé que là où son système d'identifiant a été configuré à la main | DME iSantePlus | Ailleurs, Code PC n'atteint pas OpenCR. |
| 14 | OpenCR ajoute son étiquette clientid à chaque soumission, puis remplace le tableau `meta.tag` conservé par celui de la soumission | OpenCR | Les étiquettes de site MSPP et de source du pipeline sont supprimées à chaque enregistrement dans le DME, si bien que la recherche dans le registre n'affiche souvent aucun site pour un dossier. |
| 15 | Le DME abandonne, au lieu de le mettre en file d'attente, un export qui démarre pendant qu'un autre pour le même patient est en cours | DME iSantePlus | Une modification enregistrée pendant un export, comme une rencontre avec observations issue d'un formulaire d'enregistrement, n'atteint OpenCR qu'au prochain enregistrement. |
| 16 | Lorsque la lecture du dossier OpenCR existant par le routeur renvoie autre chose qu'un Patient (délai dépassé, erreur du serveur, 401 ou 403, 404), il remplace le dossier | Routeur FHIR | Un dossier écrit par un DME peut être remplacé par la version du pipeline. |

### Voie consolidée {#consolidated-path}

| # | Limite | Composant | Effet |
|---|---|---|---|
| 17 | Lorsqu'un appel en aval échoue, les Patient déjà écrits dans OpenCR ne sont pas annulés | Routeur FHIR | Le routeur répond 502. OpenCR et le SHR divergent jusqu'à ce que le Bundle soit renvoyé. |
| 18 | Observation, MedicationRequest et Immunization peuvent référencer une Encounter annulée, et une Encounter une visite annulée | Pipeline consolidé | Lorsque l'Encounter a été annulée avant d'avoir jamais été envoyée, HAPI crée une Encounter de substitution vide au lieu d'échouer. Sinon, la référence pointe vers une Encounter marquée `entered-in-error`. |
| 19 | Les Location sont envoyées après les Bundles cliniques de chaque cycle | Pipeline consolidé | Lors d'un premier chargement, HAPI crée une Location de substitution vide, que le Bundle de Location remplit ensuite. |
| 20 | Les id de Condition sont dérivés du site, de la rencontre, du code et de la date du diagnostic ; ceux de MedicationRequest du site, de la rencontre et du médicament | Pipeline consolidé | Modifier le code ou la date d'un diagnostic crée une nouvelle Condition, et l'ancienne reste (problème connu 23). Deux prescriptions d'un même médicament dans une même rencontre n'en font plus qu'une. |
| 21 | Les Patient sont envoyés au SHR avec toutes leurs données démographiques, que le SHR supprime ensuite | Routeur FHIR | Des données démographiques traversent le canal `/SHR/fhir` alors que le SHR ne les conserve pas. |
| 22 | Le pipeline envoie chaque site que contient la base Consolidé, et pas seulement les sites participants | Pipeline consolidé | Des dossiers de sites de test ou de démonstration peuvent atteindre OpenCR et le SHR, où OpenCR peut les apparier à de vrais patients. |
| 23 | Un dossier dont l'id change, ou qui est supprimé plutôt qu'annulé à la source, n'est jamais retiré. Les dossiers annulés sont envoyés marqués `entered-in-error`, et un Patient annulé avec `active: false` | Pipeline consolidé | La Condition qu'un diagnostic corrigé a remplacée reste dans le SHR et dans le résumé du patient. |

### Récupération du résumé du patient {#summary-retrieval}

| # | Limite | Composant | Effet |
|---|---|---|---|
| 24 | Lorsqu'un DME récupère le résumé du patient via xds-sender plutôt que par le module ips, il recherche le patient par iSantePlus ID | DME iSantePlus | Les iSantePlus ID se répètent d'un site à l'autre, donc le résumé du patient peut appartenir à quelqu'un d'autre. |
| 25 | `GET /SHR/ips/Patient/cruid/{id}` renvoie 200 avec un Bundle vide quand rien n'est trouvé ; les autres routes renvoient 404 | Shared Health Record | Les appelants DOIVENT vérifier si le Bundle est vide. |
| 26 | Le résumé du patient ne trouve des données cliniques que si l'id du dossier source dans OpenCR est égal à l'id du Patient que les données cliniques référencent | Shared Health Record | Les deux flux DOIVENT utiliser l'uuid de la personne dans OpenMRS comme `Patient.id`. |
| 27 | Le SHR lie un Patient au dossier maître trouvé par le premier de ses identifiants qui correspond, dans l'ordre d'envoi, et le pipeline envoie les identifiants dans un ordre non défini | Shared Health Record, pipeline consolidé | Un iSantePlus ID partagé par des personnes différentes dans deux sites peut lier le dossier au mauvais dossier maître, et l'opération `$summary` du SHR fusionne alors deux personnes. `/SHR/ips` n'est pas concerné : il résout le patient dans OpenCR à chaque appel. |
| 28 | Les Conditions et les allergies annulées à la source apparaissent encore dans le résumé du patient | Shared Health Record | Le résumé n'écarte que les ressources dont le `status` est `entered-in-error`. Condition et AllergyIntolerance n'ont pas de `status` ; le pipeline les marque donc par `verificationStatus`, que le résumé ne vérifie pas. |

### OpenHIM {#openhim-and-security}

| # | Limite | Composant | Effet |
|---|---|---|---|
| 29 | Un DME dont `mpi-client.msg.sendingApplication` ne désigne pas un client OpenHIM doté d'un rôle autorisé est refusé | OpenHIM, DME iSantePlus | La voie en temps réel ne fonctionne pas pour ce site, et ses patients n'atteignent OpenCR que par la voie consolidée. Chaque DME DOIT avoir son propre client `isanteplus-<code MSPP>` ; OpenHIM n'impose pas ce nom. |
