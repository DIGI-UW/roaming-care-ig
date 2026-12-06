# SEDISH MedicationStatement - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: SEDISH MedicationStatement 

**Utilisations:**

* Utilise ce/t/te Profil: [Consolidated pipeline transaction Bundle](StructureDefinition-consolidated-transaction-bundle.md)
* CapabilityStatements utilisant ce Profil: [Shared Health Record](CapabilityStatement-SharedHealthRecord.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-sedish-medicationstatement.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [MedicationStatement](http://hl7.org/fhir/R4/medicationstatement.html) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [MedicationStatement](http://hl7.org/fhir/R4/medicationstatement.html) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [MedicationStatement](http://hl7.org/fhir/R4/medicationstatement.html) 

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [MedicationStatement](http://hl7.org/fhir/R4/medicationstatement.html) 

 

Autres représentations du profil : [CSV](../StructureDefinition-sedish-medicationstatement.csv), [Excel](../StructureDefinition-sedish-medicationstatement.xlsx), [Schematron](../StructureDefinition-sedish-medicationstatement.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "sedish-medicationstatement",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-medicationstatement",
  "version" : "0.1.0",
  "name" : "SEDISHMedicationStatement",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHMedicationStatement"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH MedicationStatement",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISH MedicationStatement"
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
  "description" : "A medication recorded on a form as an obs group (concepts 1442, 163711, 1281, 160741), recomposed by the pipeline. Dosage is a text join of strength, frequency and duration.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Un médicament enregistré sur un formulaire comme groupe d'obs (concepts 1442, 163711, 1281, 160741), recomposé par le pipeline. La posologie est une concaténation textuelle du dosage, de la fréquence et de la durée."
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
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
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
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "MedicationStatement",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/MedicationStatement",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "MedicationStatement.id",
      "path" : "MedicationStatement.id",
      "short" : "uuid of the obs group",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "uuid du groupe d'obs"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.meta",
      "path" : "MedicationStatement.meta",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.meta.tag",
      "path" : "MedicationStatement.meta.tag",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slice by tag system",
        "rules" : "open"
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.meta.tag:msppSite",
      "path" : "MedicationStatement.meta.tag",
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
      "id" : "MedicationStatement.meta.tag:msppSite.system",
      "path" : "MedicationStatement.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/mspp-site"
    },
    {
      "id" : "MedicationStatement.meta.tag:msppSite.code",
      "path" : "MedicationStatement.meta.tag.code",
      "min" : 1
    },
    {
      "id" : "MedicationStatement.meta.tag:source",
      "path" : "MedicationStatement.meta.tag",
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
      "min" : 0,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.meta.tag:source.system",
      "path" : "MedicationStatement.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/source"
    },
    {
      "id" : "MedicationStatement.meta.tag:source.code",
      "path" : "MedicationStatement.meta.tag.code",
      "patternCode" : "consolidated-pipeline"
    },
    {
      "id" : "MedicationStatement.status",
      "path" : "MedicationStatement.status",
      "short" : "completed for history groups (1281, 160741), else active",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "completed pour les groupes d'antécédents (1281, 160741), sinon active"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.medication[x]",
      "path" : "MedicationStatement.medication[x]",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.medication[x].coding",
      "path" : "MedicationStatement.medication[x].coding",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.medication[x].coding.system",
      "path" : "MedicationStatement.medication[x].coding.system",
      "comment" : "Not populated by SEDISH senders: the code is an OpenMRS uuid with no system (see Known Issues).",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Non renseigné par les émetteurs SEDISH : le code est un uuid OpenMRS sans système (voir Problèmes connus)."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "MedicationStatement.medication[x].coding.code",
      "path" : "MedicationStatement.medication[x].coding.code",
      "short" : "OpenMRS concept uuid (or concept_id right-padded with A to 36 characters)",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "uuid du concept OpenMRS (ou concept_id complété à droite par des A jusqu'à 36 caractères)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.medication[x].coding.display",
      "path" : "MedicationStatement.medication[x].coding.display",
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.medication[x].text",
      "path" : "MedicationStatement.medication[x].text",
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.subject",
      "path" : "MedicationStatement.subject",
      "short" : "Patient/{OpenMRS person uuid}: the site-local patient, never the golden record",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Patient/{uuid de la personne OpenMRS} : le patient local au site, jamais le dossier maître (golden record)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "comment" : "The same reference resolves to a full SEDISH Patient where the pipeline sends it, and to an SHR Patient stub once stored in the SHR.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "La même référence se résout en un SEDISH Patient complet là où le pipeline l'envoie, et en une stub de Patient SHR une fois stockée dans le SHR."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient",
        "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/shr-patient-stub"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.subject.reference",
      "path" : "MedicationStatement.subject.reference",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.context",
      "path" : "MedicationStatement.context",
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
    },
    {
      "id" : "MedicationStatement.effective[x]",
      "path" : "MedicationStatement.effective[x]",
      "min" : 1,
      "type" : [{
        "code" : "dateTime"
      }],
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.reasonCode",
      "path" : "MedicationStatement.reasonCode",
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.dosage",
      "path" : "MedicationStatement.dosage",
      "mustSupport" : true
    },
    {
      "id" : "MedicationStatement.dosage.text",
      "path" : "MedicationStatement.dosage.text",
      "mustSupport" : true
    }]
  }
}

```
