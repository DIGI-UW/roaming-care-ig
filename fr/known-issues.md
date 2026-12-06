# Problèmes connus - SEDISH Roaming Care Implementation Guide v0.1.0

## Problèmes connus

 
Cette page comprend des traductions de la langue source originale dans laquelle le guide a été rédigé. Des informations sur ces traductions et des instructions sur la manière de fournir un retour d'information sur les traductions sont disponibles [ici](translationinfo.md). 

Cette page liste les limites connues des composants que couvre ce guide : les points où ce qu'un composant envoie ou accepte s'écarte de FHIR R4, des profils de ce guide ou de ce qu'attend un autre composant. Les implémenteurs DEVRAIENT en tenir compte lorsqu'ils construisent ou connectent un système. Chaque limite devrait être levée dans une version ultérieure du composant concerné, et ce guide sera mis à jour à ce moment-là.

### Conformité FHIR

| | | | |
| :--- | :--- | :--- | :--- |
| 1 | Les dateTime sont envoyés sans fuseau horaire (par exemple`2026-11-20T10:15:00`), y compris`Observation.issued`, qui est un`instant` | Pipeline consolidé | Pas du FHIR valide quand une heure est présente. HAPI les accepte ; un validateur strict les rejette. Les exemples de ce guide incluent un décalage horaire. |
| 2 | Les valeurs source manquantes sont envoyées sous forme de`null`JSON (par exemple`"address": null`) | Pipeline consolidé | Pas du JSON FHIR valide. Les parties d'adresse et de lieu de naissance vides sont le cas le plus fréquent. |
| 3 | Les valeurs codées portent un uuid de concept OpenMRS sans`system` | Pipeline consolidé | Les codes ne peuvent être ni liés à un jeu de valeurs ni traduits. |
| 4 | Le retrait définit`status = entered-in-error`sur tous les types de ressources, y compris Condition et AllergyIntolerance, qui n'ont pas d'élément`status` | Pipeline consolidé | Ces retraits ne sont pas du FHIR valide, et la Condition ou l'allergie retirée peut rester dans le résumé du patient. |
| 5 | Les entrées du Bundle de résumé sont des ressources nues, sans`fullUrl`ni`resource` | Shared Health Record | Pas un Bundle document FHIR valide, ni conforme à l'IPS. Ce guide décrit le résumé du patient sur la page[Transactions](api.md#consolidated-summary)au lieu d'en faire un profil. |
| 6 | Les Bundles de transaction ne portent pas d'`entry.fullUrl` | Pipeline consolidé, routeur FHIR, Shared Health Record | Les validateurs FHIR R4 signalent chaque entrée comme une erreur, et les références relatives à l'intérieur du Bundle ne peuvent pas être résolues par rapport à lui. HAPI les accepte. Les exemples de ce guide incluent un`fullUrl`. |
| 7 | La réponse du routeur n'est pas une`transaction-response`conforme : elle contient une entrée par Patient plus une pour le SHR | Routeur FHIR | Les clients ne peuvent pas faire correspondre les entrées de la réponse à celles de la requête. |

### Identité

| | | | |
| :--- | :--- | :--- | :--- |
| 8 | Un PUT de Patient en échec est journalisé et n'est pas relancé | DME iSantePlus | OpenCR n'a pas le dossier avant le prochain enregistrement, ou avant que la voie consolidée l'envoie. |
| 9 | Le DME exporte le Patient dans un thread en arrière-plan après la validation (commit) en base de données | DME iSantePlus | Une page qui résout l'identifiant SEDISH juste après l'enregistrement peut s'exécuter avant la réponse d'OpenCR. |
| 10 | La réponse d'OpenCR à une écriture porte un lien`refer`seulement lorsque le dossier est nouveau ; l'étiquette CRUID est toujours présente | OpenCR | Un client qui s'appuie sur le lien`refer`DOIT, lors d'une mise à jour, relire le dossier ou rechercher par clé source. Le DME lit d'abord l'étiquette CRUID. |
| 11 | L'étiquette de dossier maître (golden record) n'a pas de système, et certains lecteurs détectent les dossiers maîtres par ce seul code | OpenCR, Shared Health Record, xds-sender | Toute étiquette portant ce code est prise pour un dossier maître par ces lecteurs. La recherche dans le registre du DME se fie d'abord au sens des liens. |
| 12 | La recherche de patients similaires envoie le système et la valeur de l'identifiant dans l'ordre inverse | DME iSantePlus | Les critères d'identifiant de cette recherche ne trouvent aucune correspondance. |
| 13 | Le téléphone peut être envoyé deux fois | DME iSantePlus | `telecom`contient un doublon lorsque deux sources désignent le même attribut de personne. |
| 14 | Code PC n'est envoyé que là où son système d'identifiant a été configuré à la main | DME iSantePlus | Ailleurs, Code PC n'atteint pas OpenCR. |
| 15 | Une mise à jour du DME remplace le tableau`meta.tag`conservé, car OpenCR remplace chaque tableau que porte une mise à jour | DME iSantePlus, OpenCR | Les étiquettes de site MSPP et de source du pipeline sont supprimées à chaque enregistrement dans le DME, si bien que la recherche dans le registre n'affiche souvent aucun site pour un dossier. |
| 16 | Le DME saute un export tant qu'un autre pour le même patient est en cours | DME iSantePlus | L'export de la rencontre d'enregistrement, qui porte le lieu de naissance et les contacts, peut être perdu. |
| 17 | Lorsque le routeur ne parvient pas à lire le dossier OpenCR existant (délai dépassé, erreur du serveur, échec d'authentification), il remplace le dossier | Routeur FHIR | Un dossier écrit par un DME peut être remplacé par la version du pipeline. |

### Voie consolidée

| | | | |
| :--- | :--- | :--- | :--- |
| 18 | Un envoi en échec ne marque pas le cycle comme en attente | Pipeline consolidé | Rien n'est renvoyé tant qu'une ligne source ne change pas de nouveau. |
| 19 | Lorsque l'appel au SHR échoue, les Patient déjà écrits dans OpenCR ne sont pas annulés | Routeur FHIR | Le routeur répond 502 et le pipeline renvoie plus tard le Bundle entier. Les PUT de Patient sont idempotents, mais OpenCR et le SHR divergent jusqu'à ce que le renvoi réussisse. |
| 20 | Observation, MedicationRequest et Immunization peuvent référencer une Encounter annulée | Pipeline consolidé | Au lieu d'échouer, HAPI crée une Encounter de substitution vide. |
| 21 | Les Location sont envoyées après les Bundles cliniques de chaque cycle | Pipeline consolidé | Lors d'un premier chargement, HAPI crée une Location de substitution vide, que le Bundle de Location remplit ensuite. |
| 22 | Les id de Condition et de MedicationRequest sont dérivés de leur contenu | Pipeline consolidé | Modifier la date d'un diagnostic crée une nouvelle Condition. Deux prescriptions d'un même médicament dans une même rencontre n'en font plus qu'une. |
| 23 | Les Patient sont envoyés au SHR avec toutes leurs données démographiques, que le SHR supprime ensuite | Routeur FHIR | Des données démographiques traversent le canal`/SHR/fhir`alors que le SHR ne les conserve pas. |
| 24 | Le pipeline envoie chaque site que contient la base Consolidé, et pas seulement les sites participants | Pipeline consolidé | Des dossiers de sites de test ou de démonstration peuvent atteindre OpenCR et le SHR, où OpenCR peut les apparier à de vrais patients. |
| 25 | La synchronisation site-Consolidé sort du cadre de ce guide | Synchronisation des sites | Son calendrier, sa gestion des échecs et son authentification ne sont pas spécifiés ici. |

### Récupération du résumé du patient

| | | | |
| :--- | :--- | :--- | :--- |
| 26 | Lorsqu'un DME récupère le résumé du patient via xds-sender plutôt que par le module ips, il recherche le patient par iSantePlus ID | DME iSantePlus | Les iSantePlus ID se répètent d'un site à l'autre, donc le résumé du patient peut appartenir à quelqu'un d'autre. |
| 27 | `GET /SHR/ips/Patient/cruid/{id}`renvoie 200 avec un Bundle vide quand rien n'est trouvé ; les autres routes renvoient 404 | Shared Health Record | Les appelants DOIVENT vérifier si le Bundle est vide. |
| 28 | Le résumé du patient ne trouve des données cliniques que si l'id du dossier source dans OpenCR est égal à l'id du Patient que les données cliniques référencent | Shared Health Record | Les deux flux DOIVENT utiliser l'uuid de la personne dans OpenMRS comme`Patient.id`. |
| 29 | Le SHR lie un Patient au dossier maître trouvé par le premier de ses identifiants qui correspond, dans l'ordre d'envoi, et le pipeline envoie les identifiants de site avant la clé source | Shared Health Record, pipeline consolidé | Un iSantePlus ID partagé par des personnes différentes dans deux sites peut lier le dossier au mauvais dossier maître, et le résumé du patient fusionne alors deux personnes. |

### OpenHIM et sécurité

| | | | |
| :--- | :--- | :--- | :--- |
| 30 | Chaque client de site a le rôle`emr`, que`/consolidated/fhir`et`/SHR/fhir`autorisent aussi | OpenHIM | Les identifiants de connexion de n'importe quel site permettent de publier des Bundles du pipeline ou d'écrire dans le SHR. |
| 31 | Un DME dont le client`isanteplus-<code MSPP>`manque dans OpenHIM est refusé | OpenHIM, DME iSantePlus | La voie en temps réel ne fonctionne pas pour ce site, et ses patients n'atteignent OpenCR que par la voie consolidée. Chaque DME DOIT avoir son propre client. |
| 32 | Les DME exposent les identifiants de leur client OpenHIM sans authentification | DME iSantePlus | Quiconque peut atteindre un DME peut obtenir ses identifiants OpenHIM. Il faut changer les mots de passe une fois ce problème corrigé. |
| 33 | mpi-client journalise la valeur de chaque propriété globale, mot de passe OpenHIM compris | DME iSantePlus | Des identifiants de connexion apparaissent dans les journaux du DME. |

