# SEDISH Patient (pipeline consolidé) - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: SEDISH Patient (pipeline consolidé) 

**Utilisations:**

* Utilise ce/t/te Profil: [Consolidated pipeline transaction Bundle](StructureDefinition-consolidated-transaction-bundle.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-sedish-patient-consolidated.json)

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

 

Autres représentations du profil : [CSV](../StructureDefinition-sedish-patient-consolidated.csv), [Excel](../StructureDefinition-sedish-patient-consolidated.xlsx), [Schematron](../StructureDefinition-sedish-patient-consolidated.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "sedish-patient-consolidated",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient-consolidated",
  "version" : "0.1.0",
  "name" : "SEDISHPatientConsolidated",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHPatientConsolidated"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH Patient (consolidated pipeline)",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISH Patient (pipeline consolidé)"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "status" : "draft",
  "date" : "2026-12-08T14:36:12+00:00",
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
  "description" : "The Patient the consolidated pipeline builds from\nthe Consolidé database for each `(mspp_code, patient_id)` and sends to the FHIR router, which PUTs it to OpenCR.\nIf an EMR already wrote that OpenCR record, the router only adds what is missing (identifiers, extensions, phone,\ncontacts, and an address when the record has none) and never replaces it.\n\nDifferences from the EMR feed: it carries the MSPP site tag and the pipeline source tag; it sends the biometric\nnational code from `national_fingerprint_mapping` (only status UNIQUE or DOUBLON) instead of the EMR's identifier;\nidentifier systems are matched by identifier type name, so a site whose type is named differently sends no\nidentifier of that type.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Le Patient que le pipeline consolidé construit à partir de\nla base de données Consolidé pour chaque `(mspp_code, patient_id)` et envoie au routeur FHIR, qui l'envoie par PUT à OpenCR.\nSi un DME a déjà écrit ce dossier OpenCR, le routeur n'ajoute que ce qui manque (identifiants, extensions, téléphone,\ncontacts, et une adresse lorsque le dossier n'en a pas) et ne le remplace jamais.\n\nDifférences avec le flux du DME : il porte l'étiquette de site MSPP et l'étiquette de source du pipeline ; il envoie le code\nnational biométrique depuis `national_fingerprint_mapping` (seulement pour le statut UNIQUE ou DOUBLON) au lieu de l'identifiant du DME ;\nles systèmes d'identifiants sont associés par nom de type d'identifiant, de sorte qu'un site dont le type porte un autre nom n'envoie aucun\nidentifiant de ce type."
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
      "id" : "Patient.meta",
      "path" : "Patient.meta",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Patient.meta.tag",
      "path" : "Patient.meta.tag",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slice by tag system",
        "rules" : "open"
      },
      "min" : 2,
      "mustSupport" : true
    },
    {
      "id" : "Patient.meta.tag:msppSite",
      "path" : "Patient.meta.tag",
      "sliceName" : "msppSite",
      "short" : "The MSPP code of the site that recorded the resource",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le code MSPP du site qui a enregistré la ressource"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Patient.meta.tag:msppSite.system",
      "path" : "Patient.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/mspp-site"
    },
    {
      "id" : "Patient.meta.tag:msppSite.code",
      "path" : "Patient.meta.tag.code",
      "min" : 1
    },
    {
      "id" : "Patient.meta.tag:msppSite.display",
      "path" : "Patient.meta.tag.display",
      "short" : "Facility name from Consolidé `locations`, else the code",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Nom de l'établissement provenant de `locations` de Consolidé, sinon le code"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.meta.tag:source",
      "path" : "Patient.meta.tag",
      "sliceName" : "source",
      "short" : "Added by the pipeline loader on every resource it sends",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Ajouté par le chargeur du pipeline à chaque ressource qu'il envoie"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Patient.meta.tag:source.system",
      "path" : "Patient.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/source"
    },
    {
      "id" : "Patient.meta.tag:source.code",
      "path" : "Patient.meta.tag.code",
      "patternCode" : "consolidated-pipeline"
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
