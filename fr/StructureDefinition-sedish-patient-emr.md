# SEDISH Patient (flux DME en temps réel) - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: SEDISH Patient (flux DME en temps réel) 

**Utilisations:**

* CapabilityStatements utilisant ce Profil: [iSantePlus EMR (registry client)](CapabilityStatement-ISantePlusEMR.md)
* Ce/t/te Profil n'est utilisé/e par aucun autre profil dans ce guide d'implémentation

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-sedish-patient-emr.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [SEDISHPatient](StructureDefinition-sedish-patient.md) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [SEDISHPatient](StructureDefinition-sedish-patient.md) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [SEDISHPatient](StructureDefinition-sedish-patient.md) 

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [SEDISHPatient](StructureDefinition-sedish-patient.md) 

 

Autres représentations du profil : [CSV](../StructureDefinition-sedish-patient-emr.csv), [Excel](../StructureDefinition-sedish-patient-emr.xlsx), [Schematron](../StructureDefinition-sedish-patient-emr.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "sedish-patient-emr",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient-emr",
  "version" : "0.1.0",
  "name" : "SEDISHPatientEMR",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHPatientEMR"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH Patient (EMR real-time feed)",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISH Patient (flux DME en temps réel)"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "status" : "draft",
  "date" : "2026-12-06T12:55:03+00:00",
  "publisher" : "Digital Initiatives Group, University of Washington (DIGI)",
  "_publisher" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Digital Initiatives Group, University of Washington (DIGI)"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "contact" : [{
    "name" : "Digital Initiatives Group, University of Washington (DIGI)",
    "telecom" : [{
      "system" : "url",
      "value" : "https://github.com/DIGI-UW"
    }]
  }],
  "description" : "The Patient the iSantePlus EMR's mpi-client (`santedb-mpiclient` with `mpi-client.endpoint.format=fhir`) PUTs to\nOpenHIM `/CR/fhir/Patient/{id}` after every patient save and every encounter save that has observations.\nIt is OpenMRS fhir2's PatientTranslator output, then:\n\n* identifiers with no `system`, with a blank or uuid-shaped value, or repeating a system already seen are dropped,\n  so only identifier types with a `fhir_patient_identifier_system` row survive;\n* the source key `{registration.msppCode}-{patient_id}` is appended (omitted when `registration.msppCode` is blank,\n  in which case OpenCR rejects the record);\n* the phone, mother's name, birthplace and registration contacts are added from person attributes and obs.\n\nThe EMR sets no `meta.tag`: OpenCR tags the record with the OpenHIM client id that wrote it.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Le Patient que le mpi-client du DME iSantePlus (`santedb-mpiclient` avec `mpi-client.endpoint.format=fhir`) envoie par PUT à\nOpenHIM `/CR/fhir/Patient/{id}` après chaque sauvegarde de patient et chaque sauvegarde de rencontre comportant des observations.\nC'est la sortie du PatientTranslator d'OpenMRS fhir2, puis :\n\n* les identifiants sans `system`, avec une valeur vide ou en forme d'uuid, ou répétant un système déjà vu sont supprimés,\n  de sorte que seuls les types d'identifiants ayant une ligne `fhir_patient_identifier_system` subsistent ;\n* la clé source `{registration.msppCode}-{patient_id}` est ajoutée à la fin (omise lorsque `registration.msppCode` est vide,\n  auquel cas OpenCR rejette le dossier) ;\n* le téléphone, le nom de la mère, le lieu de naissance et les contacts de l'enregistrement sont ajoutés à partir des attributs de personne et des obs.\n\nLe DME ne définit aucun `meta.tag` : OpenCR étiquette le dossier avec l'id du client OpenHIM qui l'a écrit."
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "HT",
      "display" : "Haiti"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "loinc",
    "uri" : "http://loinc.org",
    "name" : "LOINC code for the element"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Patient",
  "baseDefinition" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Patient",
      "path" : "Patient"
    },
    {
      "id" : "Patient.meta.tag",
      "path" : "Patient.meta.tag",
      "comment" : "The EMR sends no tags. Tags seen on records read back (client id, CRUID, MSPP site) come from OpenCR or the pipeline.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le DME n'envoie aucune étiquette. Les étiquettes visibles sur les dossiers relus (id de client, CRUID, site MSPP) proviennent d'OpenCR ou du pipeline."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.identifier",
      "path" : "Patient.identifier"
    },
    {
      "id" : "Patient.identifier.type.coding.code",
      "path" : "Patient.identifier.type.coding.code",
      "short" : "OpenMRS identifier type uuid (no system)",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "uuid du type d'identifiant OpenMRS (sans système)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.identifier.type.text",
      "path" : "Patient.identifier.type.text",
      "short" : "OpenMRS identifier type name",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "nom du type d'identifiant OpenMRS"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.identifier:isantePlusId",
      "path" : "Patient.identifier",
      "sliceName" : "isantePlusId",
      "max" : "1"
    },
    {
      "id" : "Patient.identifier:codeNational",
      "path" : "Patient.identifier",
      "sliceName" : "codeNational",
      "max" : "1"
    },
    {
      "id" : "Patient.identifier:codeST",
      "path" : "Patient.identifier",
      "sliceName" : "codeST",
      "max" : "1"
    },
    {
      "id" : "Patient.identifier:codePC",
      "path" : "Patient.identifier",
      "sliceName" : "codePC",
      "max" : "1"
    },
    {
      "id" : "Patient.identifier:biometricNational",
      "path" : "Patient.identifier",
      "sliceName" : "biometricNational",
      "max" : "1"
    },
    {
      "id" : "Patient.name",
      "path" : "Patient.name",
      "comment" : "Each OpenMRS person name, with given = [given, middle]. The first name is forced to use = official. fhir2 may add its own name extension (`http://fhir.openmrs.org/ext/name`) for prefix and second family name.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Chaque nom de personne OpenMRS, avec given = [given, middle]. Le premier nom est forcé à use = official. fhir2 peut ajouter sa propre extension de nom (`http://fhir.openmrs.org/ext/name`) pour le préfixe et le second nom de famille."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.managingOrganization",
      "path" : "Patient.managingOrganization",
      "comment" : "Not populated by SEDISH senders.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Non renseigné par les émetteurs SEDISH."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    }]
  }
}

```
