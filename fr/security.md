# Sécurité et confidentialité - SEDISH Roaming Care Implementation Guide v0.1.0

## Sécurité et confidentialité

 
Cette page comprend des traductions de la langue source originale dans laquelle le guide a été rédigé. Des informations sur ces traductions et des instructions sur la manière de fournir un retour d'information sur les traductions sont disponibles [ici](translationinfo.md). 

Cette section s'adresse au personnel chargé de la sécurité et de la confidentialité des systèmes qui participent à SEDISH. Elle expose comment les échanges de ce guide sont protégés, ce qu'ils laissent exposé et ce qui doit être traité dans le déploiement ou dans les politiques. Pour le contexte, voir le [module sécurité et confidentialité](https://hl7.org/fhir/R4/secpriv-module.html) et la [liste de contrôle de sécurité](https://hl7.org/fhir/R4/security.html) de FHIR.

### Données échangées

Chaque échange de ce guide transporte des informations de santé personnelles :

* Les données démographiques du patient (nom, sexe, date de naissance, adresse, téléphone, nom de la mère, lieu de naissance et contacts), envoyées à OpenCR et conservées par lui.
* Les identifiants, dont l'identifiant national par empreinte digitale (fpnid).
* Les données cliniques (rencontres, observations, diagnostics, allergies, médicaments, vaccinations), conservées dans le SHR.

Le SHR ne conserve aucune donnée démographique : il réduit chaque Patient à un [stub](StructureDefinition-shr-patient-stub.md). Le routeur envoie pourtant des Patient complets au SHR, si bien que des données démographiques traversent le canal `/SHR/fhir` (problème connu 22).

### Contrôles en place

| | | |
| :--- | :--- | :--- |
| TLS sur chaque point de terminaison public | Proxy inverse nginx | L'écoute entre les sites et le HIE |
| Authentification HTTP Basic avec un client OpenHIM par système | OpenHIM | Les appels de systèmes inconnus |
| Accès aux canaux par client | Canaux OpenHIM | Un client qui appelle un service pour lequel il n'est pas configuré |
| OpenCR enregistre quel client a écrit chaque dossier (étiquette`clientid`) | OpenCR | La perte de la provenance des dossiers du registre |
| Aucune donnée démographique conservée dans le SHR | Médiateur SHR | La duplication des données d'identité hors du registre |
| Le résumé du patient n'est affiché que s'il contient la clé source de ce site, ou une date de naissance et un nom de famille concordants | Module ips | L'affichage du résumé d'un autre patient (là où le module ips est installé ; voir le problème connu 25) |

### Risques résiduels

Les échanges eux-mêmes ne traitent pas ces risques, qui doivent être corrigés dans le déploiement ou dans les politiques :

1. **Le résumé du patient peut appartenir à quelqu'un d'autre.**Lorsque le DME récupère le résumé du patient via xds-sender, celui-ci recherche le patient par iSantePlus ID, qui se répète d'un site à l'autre (problème connu 25). L'opération`$summary`du SHR peut aussi fusionner deux personnes par un tel identifiant (problème connu 28).
1. **Aucun audit au niveau de l'utilisateur.**OpenHIM journalise quel système a appelé ; rien n'enregistre quelle personne du site a recherché un patient. L'audit des accès des utilisateurs reste à la charge de chaque DME.
1. **Authentification Basic.**Les mots de passe accompagnent chaque appel (à l'intérieur de TLS) et sont stockés dans les propriétés globales. mpi-client prend aussi en charge les identifiants client OAuth (`mpi-client.security.authType=oauth`), que SEDISH n'utilise pas.
1. **La synchronisation site-Consolidé sort du cadre de ce guide.**Elle transporte les mêmes données en JSON sur HTTPS avec sa propre authentification, que ce guide ne spécifie pas.

### Exigences pour les nouveaux participants

Chaque système qui participe à SEDISH :

* DOIT utiliser son propre client OpenHIM, et NE DOIT PAS partager ses identifiants de connexion avec un autre système ;
* DOIT n'avoir accès qu'aux canaux et méthodes OpenHIM qu'il utilise ;
* DOIT appeler OpenHIM uniquement via TLS ;
* NE DOIT PAS exposer ses identifiants de connexion OpenHIM par aucune interface, authentifiée ou non, ni les écrire dans un journal ;
* DEVRAIT voir ses identifiants de connexion changés dès qu'ils ont pu être exposés.

