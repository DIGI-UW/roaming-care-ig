Cette page présente ce qu'un lecteur doit savoir avant d'aborder le reste du guide : les notions de base de FHIR sur
lesquelles il s'appuie, la façon dont il emploie le langage de conformité et must support, et les termes du domaine.

### Avant de lire {#prerequisites}

Ce guide suppose une certaine familiarité avec HL7 FHIR R4. Si FHIR est nouveau pour vous, commencez par ces pages :

* [Présentation de FHIR pour les développeurs](https://hl7.org/fhir/R4/overview-dev.html) : ce qu'est une ressource et comment fonctionne l'API REST
* [Ressources](https://hl7.org/fhir/R4/resourcelist.html), en particulier [Patient](https://hl7.org/fhir/R4/patient.html),
  [Encounter](https://hl7.org/fhir/R4/encounter.html), [Observation](https://hl7.org/fhir/R4/observation.html) et
  [Bundle](https://hl7.org/fhir/R4/bundle.html)
* [Transactions](https://hl7.org/fhir/R4/http.html#transaction) : comment un seul Bundle transporte plusieurs écritures
* [Profils](https://hl7.org/fhir/R4/profiling.html) et [extensions](https://hl7.org/fhir/R4/extensibility.html) :
  comment un guide comme celui-ci restreint une ressource pour un usage donné
* [Recherche](https://hl7.org/fhir/R4/search.html) : les paramètres de requête que les DME utilisent auprès du registre

Le déploiement décrit par ce guide est configuré dans
[charess-org/sedish PR #10](https://github.com/charess-org/sedish/pull/10) ; voir [Configuration du déploiement](configuration.html).

### Nature de ce guide {#nature}

La plupart des guides d'implémentation indiquent ce que les systèmes **doivent** faire. Celui-ci consigne d'abord ce
que les systèmes SEDISH **font aujourd'hui**, d'après leur code (voir [Accueil](index.html#status) pour les versions
exactes). Ses profils sont rédigés de façon à accepter tout ce que ces systèmes envoient. Lorsqu'un système s'écarte
de FHIR ou d'un autre système, l'écart est indiqué dans [Problèmes connus](known-issues.html), et non intégré à un
profil.

Lorsque le guide emploie DOIT, DEVRAIT et PEUT, ces termes ont le sens défini dans le
[langage de conformité FHIR](https://hl7.org/fhir/R4/conformance-rules.html#conflang). Un nouveau système rejoignant
SEDISH (par exemple un autre DME) DOIT envoyer ce que les profils exigent, car OpenCR et le SHR en dépendent.

### Must support {#must-support}

Les éléments marqués **must support** (prise en charge obligatoire, MS) sont ceux dont SEDISH dépend. Leur
signification dépend du rôle :

| Rôle | Systèmes | Must support signifie |
|---|---|---|
| Émetteur | DME iSantePlus, pipeline consolidé, routeur FHIR | DOIT envoyer l'élément chaque fois que le dossier source contient la donnée. NE DOIT PAS envoyer de valeur fictive à sa place. |
| Registre | OpenCR | DOIT conserver l'élément et, lorsqu'une règle de décision le lit, l'utiliser pour l'appariement. |
| Stockage | Shared Health Record | DOIT conserver l'élément sans modification, à l'exception des données démographiques du Patient qu'il supprime à dessein ([Patient stub du SHR](StructureDefinition-shr-patient-stub.html)). |
| Lecteur | Recherche dans le registre du DME, consommateurs du résumé | DOIT pouvoir afficher ou traiter l'élément, et NE DOIT PAS échouer lorsqu'un élément must support est absent. |

Must support ne rend jamais un élément obligatoire : c'est la cardinalité qui le fait. La plupart des éléments must
support sont `0..1` ou `0..*`, car les dossiers anciens n'ont souvent pas la donnée.

Les éléments que les systèmes n'envoient jamais ne sont pas interdits dans les profils. Ils portent une note d'usage
(« Non envoyé aujourd'hui ») afin qu'un récepteur sache ne pas les attendre, tandis qu'un émetteur qui dispose de la
donnée reste libre de l'envoyer.

### Termes {#terms}

| Terme | Signification |
|---|---|
| iSantePlus | Le DME basé sur OpenMRS utilisé dans les sites haïtiens, maintenu par CHARESS. Son interface utilisateur est en français. |
| Code MSPP | L'identifiant d'un établissement attribué par le Ministère de la Santé Publique et de la Population, par exemple `75101` pour Ste Anne. |
| Dossier local | Un patient tel qu'enregistré dans un site. Une personne enregistrée dans trois sites en a trois. |
| Clé source | `{MSPP code}-{OpenMRS patient_id}` : l'identifiant SEDISH d'un dossier local. Voir [Identifiants](identifiers.html). |
| OpenCR | Le registre national. Il apparie les dossiers locaux qui appartiennent à la même personne. |
| Dossier maître (golden record), CRUID | Le dossier qu'OpenCR conserve pour une personne, reliant tous les dossiers locaux de cette personne. Son identifiant est le CRUID (Client Registry Unique ID). Le DME le conserve comme identifiant ECID. |
| fpnid | L'identifiant national par empreinte digitale, attribué par le service de dédoublonnage biométrique. |
| Consolidé | La base de données MySQL nationale de CHARESS, qui contient une copie des données de chaque site. |
| SHR | Le Shared Health Record (dossier de santé partagé) : le dépôt national des données cliniques, construit sur HAPI FHIR. |
| OpenHIM | La couche d'interopérabilité par laquelle passe chaque appel. Elle authentifie chaque système et achemine selon l'URL. |
| Résumé du patient | Le résumé du patient multisite que le SHR assemble à `/SHR/ips`. |

### Guides apparentés {#related}

Ce guide dépend uniquement de FHIR R4 et du pack d'extensions HL7. Il est proche des guides suivants, sans toutefois
s'y conformer :

* [IHE PIXm](https://profiles.ihe.net/ITI/PIXm/) et [IHE PDQm](https://profiles.ihe.net/ITI/PDQm/) : référencement
  croisé des identifiants de patient et interrogation des données démographiques. Les appels de SEDISH au registre
  leur ressemblent, mais utilisent la recherche FHIR simple.
* [IHE PMIR](https://profiles.ihe.net/ITI/PMIR/) : identité maîtresse du patient. SEDISH n'envoie pas de bundles PMIR (ITI-93).
* [International Patient Summary](https://hl7.org/fhir/uv/ips/) : le résumé du SHR reprend ses codes de section,
  mais n'est pas conforme à l'IPS (voir [Problèmes connus](known-issues.html)).
* [OpenELIS Global FHIR IG](https://digi-uw.github.io/openelis-global2-fhir-ig/) : le guide de DIGI pour l'échange de
  laboratoire, qui n'entre pas dans le périmètre de ce guide.

D'autres guides sont répertoriés dans le [registre des IG FHIR](https://fhir.org/guides/registry).
