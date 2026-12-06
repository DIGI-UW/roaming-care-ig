Lorsqu'un patient enregistré dans une clinique en Haïti se rend dans une autre, la seconde clinique doit pouvoir le
reconnaître et consulter ses soins antérieurs. Ce guide d'implémentation spécifie comment les DME iSantePlus des
cliniques et SEDISH, l'échange national d'informations de santé, échangent des ressources FHIR R4 pour rendre cela
possible. Il s'adresse aux développeurs qui construisent, maintiennent et connectent les systèmes qui y participent.

### Objet {#purpose}

La continuité des soins entre sites permet à un patient enregistré dans un site iSantePlus d'être reconnu, et son
historique consulté, dans un autre site. SEDISH la fournit au moyen d'une couche d'interopérabilité OpenHIM, d'un
registre national OpenCR et d'un dossier de santé partagé (Shared Health Record, SHR).

Ce guide définit :

* les ressources Patient que les DME et le pipeline consolidé envoient au registre ;
* les ressources cliniques que le pipeline consolidé envoie au SHR ;
* les transactions entre les DME, le pipeline, le routeur FHIR, OpenCR et le SHR ;
* les systèmes d'identifiants et les étiquettes que ces systèmes partagent ;
* le résumé du patient multisite que renvoie le SHR.

Ses profils acceptent ce que les systèmes participants envoient. Lorsqu'un système s'écarte de FHIR R4 ou de ce
qu'attend un autre système, le guide l'indique dans [Problèmes connus](known-issues.html) plutôt que de l'intégrer à
un profil.

### Deux voies complémentaires {#two-complementary-paths}

<figure>
<img src="architecture.svg" alt="Architecture de la continuité des soins entre sites de SEDISH : la voie d'identité en temps réel et la voie consolidée planifiée" style="width:100%;max-width:1010px"/>
</figure>

SEDISH alimente le registre et le SHR par deux voies. Elles se complètent.

**A. Identité en temps réel (DME, OpenHIM, OpenCR).** Lorsqu'un patient est enregistré, le DME envoie
`PUT /CR/fhir/Patient/{uuid}` via OpenHIM. OpenCR apparie le dossier et renvoie l'identifiant du dossier maître
(golden record), le CRUID, que le DME conserve comme ECID du patient. L'agent d'enregistrement peut alors voir dans
quels autres sites la personne est enregistrée. Cette voie fournit les services d'identité au moment de
l'enregistrement.

**B. Voie consolidée planifiée (synchronisation des sites, Consolidé, pipeline, routeur, OpenCR et SHR).** Chaque
site copie les lignes de sa base de données vers la base nationale Consolidé. Le pipeline consolidé convertit
Consolidé en FHIR et envoie des Bundles de transaction à OpenHIM `/consolidated/fhir`. Le routeur FHIR envoie chaque
Patient à OpenCR et les données cliniques au SHR. Cette voie fait foi pour le rapprochement : elle complète ce que la
voie en temps réel a manqué, et elle est la seule à écrire des données cliniques dans le SHR.

Les deux voies aboutissent à un seul dossier source OpenCR par dossier local de patient. Toutes deux utilisent le
même `Patient.id` (l'uuid de la personne dans OpenMRS) et la même clé source, `<MSPP site code>-<patient_id>`.
Lorsque le DME a déjà écrit un dossier, le routeur n'ajoute que ce qui manque.

**C. Résumé dans un autre site.** Un site récupère le résumé du patient multisite depuis `/SHR/ips`. Le SHR
l'assemble à partir du dossier maître d'OpenCR et de chaque dossier de site lié.

### Périmètre {#scope}

| Inclus | Exclu |
|---|---|
| Identité du patient : le flux en temps réel du DME, le flux du pipeline, l'appariement OpenCR, les dossiers maîtres | La synchronisation des sites vers Consolidé, qui n'est pas du FHIR (décrite sur la page [Architecture](architecture.html)) |
| Les données cliniques envoyées par le pipeline : Encounter, visite, Observation, Condition, AllergyIntolerance, MedicationRequest, MedicationStatement, Immunization, Location | L'échange de documents cliniques par IHE XDS.b |
| Les canaux, clients et l'authentification OpenHIM qu'elles utilisent | L'échange de laboratoire (HL7 v2, XDS.b) |
| Le résumé consolidé servi à `/SHR/ips` | Le service national de dédoublonnage biométrique ; seul son résultat, l'identifiant fpnid, est inclus |

### Comment lire ce guide {#reading}

* [Contexte](background.html) présente les prérequis, le langage de conformité et le sens de must support.
* [Architecture](architecture.html) présente les acteurs et les trois voies.
* [Flux de travail](workflows.html) suit un patient de son enregistrement à une visite dans un second site, puis au résumé du patient.
* [Transactions](api.html) spécifie chaque interaction.
* [Identifiants](identifiers.html) liste les systèmes d'identifiants, les étiquettes et les codes.
* [Configuration du déploiement](configuration.html) liste les paramètres qui déterminent ce qui est échangé.
* [Sécurité et confidentialité](security.html) décrit les protections et les risques résiduels.
* [Artefacts](artifacts.html) liste les profils, la terminologie, les CapabilityStatement et les exemples.

### Statut {#status}

Ce guide est une version provisoire (version 0.1.0) soumise à la revue des implémenteurs de SEDISH. Ce n'est pas
une publication HL7 soumise au vote (ballot).

### Commentaires et contributions {#feedback}

Signalez les erreurs, lacunes ou questions sous forme d'issues sur [DIGI-UW/roaming-care-ig](https://github.com/DIGI-UW/roaming-care-ig/issues),
ou proposez une modification sous forme de pull request. Pour les questions générales sur FHIR, la communauté se
trouve sur [chat.fhir.org](https://chat.fhir.org). Les autres guides d'implémentation sont répertoriés dans le
[registre des IG FHIR](https://fhir.org/guides/registry).
