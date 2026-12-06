# Configuration du déploiement - SEDISH Roaming Care Implementation Guide v0.1.0

## Configuration du déploiement

 
Cette page comprend des traductions de la langue source originale dans laquelle le guide a été rédigé. Des informations sur ces traductions et des instructions sur la manière de fournir un retour d'information sur les traductions sont disponibles [ici](translationinfo.md). 

Cette page liste les paramètres qui déterminent ce qui est échangé tel que ce guide le spécifie. Un déploiement DOIT les définir comme indiqué pour que ses systèmes interopèrent. Les détails de déploiement qui n'affectent pas les échanges, ainsi que tous les secrets, sortent du cadre de ce guide.

### Chaque DME iSantePlus

À définir sous Administration → Advanced Settings (propriétés globales), sauf indication contraire.

| | | |
| :--- | :--- | :--- |
| `mpi-client.endpoint.format` | `fhir` | Sélectionne le flux FHIR (par défaut`hl7`) |
| `mpi-client.endpoint.cr.addr` | `https://openhimcore.<domain>/CR/fhir` | Active le flux ; base des lectures de la recherche dans le registre |
| `mpi-client.endpoint.pix.addr` | identique | URL de base du PUT de Patient |
| `mpi-client.endpoint.pdq.addr` | identique | URL de base de chaque recherche dans le registre |
| `mpi-client.security.authType` | `basic` |   |
| `mpi-client.msg.sendingApplication` | `isanteplus-<MSPP code>` | Utilisateur de l'authentification Basic ; devient l'étiquette d'id client d'OpenCR |
| `mpi-client.security.authtoken` | le mot de passe OpenHIM de ce client | Mot de passe de l'authentification Basic |
| `registration.msppCode` | le code MSPP du site | Préfixe de la clé source. Doit être égal au`mspp_code`du site dans Consolidé. Vide, il n'y a pas de clé source et OpenCR rejette le patient |
| `mpi-client.source.keySystem` | `http://sedish-haiti.org/fhir/source-key` | Système de la clé source |
| `mpi-client.reg.mothersName` | `First Name of Mother` | Attribut de personne envoyé comme contact de la mère (règle 3 d'OpenCR) |
| `mpi-client.reg.patientTelephoneNumber` | `Telephone Number` | Attribut de personne envoyé comme téléphone (règle 4 d'OpenCR) |
| `fhir_patient_identifier_system`(table de la base de données) | une ligne par type d'identifiant | Seuls les types d'identifiant ayant une ligne sont envoyés |
| `ips.url`,`ips.username`,`ips.password` | `https://openhimcore.<domain>/SHR/ips`,`ips`, … | Récupération du résumé du patient par le module ips |

`mpi-client.endpoint.match.addr` n'est pas utilisé.

### Hôte HIE

| | | |
| :--- | :--- | :--- |
| `NATIONAL_ID_SYSTEM` | `http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code` | `config.json`d'OpenCR,`fpnidSystem`du SHR |
| `SOURCE_KEY_SYSTEM` | `http://sedish-haiti.org/fhir/source-key` | `internalid`d'OpenCR,`mpiSystem`du SHR,`mpi-client.source.keySystem`du DME |
| `MSPP_SITE_SYSTEM` | `http://sedish-haiti.org/fhir/mspp-site` |   |
| `DRUG_SYSTEM` | `http://isanteplus.org/openmrs/drug` |   |
| `PHONE_ATTRIBUTE_NAME` | `Telephone Number` | `mpi-client.reg.patientTelephoneNumber`du DME |
| `OPENHIM_USER` | `consolidated` | Client OpenHIM du pipeline et du routeur ;`SELF_CLIENT_ID`du routeur |
| Version du SHR | une version qui fournit la route du résumé par clé source | La récupération du résumé du patient par le module ips |
| `mpiLinkOnly`du`config.json`du SHR | `true` | Fait que le SHR ne conserve que des stubs de Patient |
| `matching.boostMode`d'OpenCR | `replace` | Les seuils de`decisionRules.json`le supposent |

### Règles de décision d'OpenCR

Toutes les règles sont déterministes. Un dossier est une correspondance potentielle à 3 champs concordants sur 4 et il est lié automatiquement à 4, sauf avec la règle 1, qui lie automatiquement à elle seule.

| | |
| :--- | :--- |
| 1 | Code national biométrique, exact |
| 2 | Prénom et nom de famille officiels exacts, sexe exact, date de naissance Damerau-Levenshtein 0,8 |
| 3 | Prénom et nom de famille exacts, date de naissance exacte, nom de la mère (`contact.name.text`) Jaro-Winkler 0,8 |
| 4 | Téléphone, prénom, nom de famille et sexe, exacts |
| 5 | Prénom et nom de famille intervertis, date de naissance et sexe exacts |

