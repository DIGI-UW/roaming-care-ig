Lorsqu'un patient en Haïti est enregistré dans une clinique puis se rend dans une autre, la seconde clinique doit
pouvoir le reconnaître et consulter ses soins antérieurs. Ce guide explique comment les systèmes de dossiers
iSantePlus des cliniques et SEDISH, l'échange national d'informations de santé, rendent cela possible, afin que les
développeurs puissent construire et maintenir les systèmes qui y participent.

### Objet {#purpose}

La continuité des soins entre sites permet à un patient enregistré dans un site iSantePlus en Haïti d'être reconnu,
et son historique consulté, dans un autre site. SEDISH, l'échange haïtien d'informations de santé, s'appuie pour
cela sur une couche d'interopérabilité OpenHIM, un registre national OpenCR et un dossier de santé partagé
(Shared Health Record, SHR).

Ce guide décrit ce que la pile de continuité des soins entre sites de SEDISH **envoie et accepte réellement
aujourd'hui**. Il couvre :

* les DME iSantePlus
* le pipeline FHIR consolidé
* le médiateur routeur FHIR
* OpenCR
* le SHR

Chaque profil, CapabilityStatement et exemple a été établi à partir du code et de la configuration de déploiement
indiqués sous [Sources](#sources). Lorsqu'un système s'écarte de FHIR ou de sa propre documentation, l'écart est
indiqué dans [Problèmes connus](known-issues.html) plutôt que dissimulé dans les profils.

### Deux voies complémentaires {#two-complementary-paths}

<img src="architecture.svg" alt="Architecture de la continuité des soins entre sites de SEDISH : la voie d'identité en temps réel et la voie consolidée planifiée" style="width:100%;max-width:1010px"/>

SEDISH alimente le registre et le SHR par deux voies. Elles se complètent ; elles ne sont pas en concurrence.

**A. Identité en temps réel (DME, OpenHIM, OpenCR).** Lorsqu'un patient est enregistré, le mpi-client du DME envoie
`PUT /CR/fhir/Patient/{uuid}` via OpenHIM. OpenCR apparie le dossier et renvoie l'identifiant du dossier maître
(golden record), le CRUID, que le DME conserve comme ECID du patient. L'agent d'enregistrement peut alors voir dans
quels autres sites la personne est enregistrée (A2). Cette voie fournit les services d'identité au moment de
l'enregistrement.

**B. Voie consolidée planifiée (synchronisation des sites, Consolidé, pipeline, routeur, OpenCR et SHR).** La tâche
de synchronisation CHARESS de chaque site copie les lignes de sa base de données vers la base nationale Consolidé.
Le pipeline consolidé convertit Consolidé en FHIR toutes les 30 secondes et envoie des bundles de transaction à
OpenHIM `/consolidated/fhir`. Le routeur FHIR envoie chaque Patient à OpenCR et les données cliniques au SHR. Cette
voie fait foi pour le rapprochement : elle complète ce que la voie en temps réel a manqué, et elle est la seule à
écrire des données cliniques dans le SHR.

Les deux voies aboutissent à un seul dossier source OpenCR par dossier local de patient. Toutes deux utilisent le
même `Patient.id` (l'uuid de la personne dans OpenMRS, que Consolidé conserve) et la même clé source,
`<MSPP site code>-<patient_id>`. Lorsque le DME a déjà écrit un dossier, le routeur n'ajoute que ce qui manque. Il
ne remplace le dossier que lorsqu'il ne parvient pas à le lire au préalable (par exemple en cas de délai dépassé).

**C. Résumé dans un autre site.** Un site récupère le résumé du patient multisite depuis `/SHR/ips`. Le SHR
l'assemble à partir du dossier maître d'OpenCR et de chaque dossier de site lié.

### Périmètre {#scope}

| Inclus | Exclu |
|---|---|
| Identité du patient : le flux en temps réel du DME, le flux du pipeline, l'appariement OpenCR, les dossiers maîtres | La synchronisation CHARESS des sites vers Consolidé, qui est du JSON sur HTTPS et non du FHIR (décrite uniquement sur la page [Architecture](architecture.html)) |
| Les données cliniques envoyées par le pipeline : Encounter, visite, Observation, Condition, AllergyIntolerance, MedicationRequest, MedicationStatement, Immunization, Location | L'envoi clinique XDS.b de xds-sender vers l'ancien dépôt national XDS.b, retiré du service |
| Les canaux, clients et l'authentification OpenHIM qu'elles utilisent | L'échange de laboratoire avec OpenELIS / LNSP (HL7 v2, XDS.b) |
| Le résumé consolidé servi à `/SHR/ips` | Le service national de dédoublonnage biométrique (JSON) ; seul son résultat, l'identifiant fpnid, est inclus |

### Statut {#status}

Ceci est une version provisoire (0.1.0). Elle décrit la pile telle que
[charess-org/sedish PR #10](https://github.com/charess-org/sedish/pull/10) (`hie` à `08dec62`) la déploie. Chaque
image tirée par la PR 10 a été vérifiée par rapport au commit à partir duquel elle a été construite, et le guide a été
établi à partir de ces commits :

| Composant | Image déployée par la PR 10 | Source lue |
|---|---|---|
| OpenCR | `itechuw/opencr:develop` (publiée le 2026-09-04) | [DIGI-UW/client-registry-fork](https://github.com/DIGI-UW/client-registry-fork) `develop` à `1a5a945` |
| Dossier de santé partagé (Shared Health Record) | `itechuw/shared-health-record:develop` (publiée le 2026-08-12) | [DIGI-UW/shared-health-record](https://github.com/DIGI-UW/shared-health-record) `develop` à `127f58a` |
| Routeur FHIR | `ghcr.io/digi-uw/fhir-router-mediator:main` (2026-08-06) | [DIGI-UW/fhir-router-mediator](https://github.com/DIGI-UW/fhir-router-mediator) `main` à `b7e7cf3` |
| Pipeline consolidé | `ghcr.io/digi-uw/sedish-fhir-pipeline:main` (2026-08-18) | [DIGI-UW/sedish-fhir-pipeline](https://github.com/DIGI-UW/sedish-fhir-pipeline) `main` à `871c35c` |
| DME iSantePlus | configurés manuellement, non déployés par la PR 10 | charess-org/iSantePlus à `a82e71c` : mpi-client 1.1.10-SNAPSHOT, fhir2 1.11.0, la recherche dans le registre, le module ips |

Le dépôt amont d'OpenCR, DIGI-UW/client-registry, a depuis intégré l'essentiel du fork (sa PR 18). La PR 10 ne le
déploie pas. Lorsque la PR 10 passe à une autre image, ou que l'une de ces images est reconstruite, mettez ce guide
à jour dans la même modification.

### Sources {#sources}

Chaque description de profil nomme le fichier dont elle décrit la sortie (par exemple
`models/fhir/patient.sql` dans le pipeline, ou `FhirMpiClientServiceImpl` dans mpi-client). La page
[Problèmes connus](known-issues.html) cite le code des deux côtés de chaque écart.

### Commentaires et contributions {#feedback}

Signalez les erreurs, lacunes ou questions sous forme d'issues sur [DIGI-UW/roaming-care-ig](https://github.com/DIGI-UW/roaming-care-ig/issues),
ou proposez une modification sous forme de pull request. Les questions sur le déploiement SEDISH lui-même relèvent de
[charess-org/sedish](https://github.com/charess-org/sedish). Pour les questions générales sur FHIR, la communauté se
trouve sur [chat.fhir.org](https://chat.fhir.org). Les autres guides d'implémentation sont répertoriés dans le
[registre des IG FHIR](https://fhir.org/guides/registry).
