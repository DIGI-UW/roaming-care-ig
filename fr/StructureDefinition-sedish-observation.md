# SEDISH Observation - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: SEDISH Observation 

**Utilisations:**

* Utilise ce/t/te Profil: [Consolidated pipeline transaction Bundle](StructureDefinition-consolidated-transaction-bundle.md)
* Référence ce Profil: [SEDISH Observation](StructureDefinition-sedish-observation.md)
* CapabilityStatements utilisant ce Profil: [Shared Health Record](CapabilityStatement-SharedHealthRecord.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-sedish-observation.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Observation](http://hl7.org/fhir/R4/observation.html) 

#### Bindings terminologiques (différentiel)

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Observation](http://hl7.org/fhir/R4/observation.html) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [Observation](http://hl7.org/fhir/R4/observation.html) 

#### Bindings terminologiques (différentiel)

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Observation](http://hl7.org/fhir/R4/observation.html) 

 

Autres représentations du profil : [CSV](../StructureDefinition-sedish-observation.csv), [Excel](../StructureDefinition-sedish-observation.xlsx), [Schematron](../StructureDefinition-sedish-observation.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "sedish-observation",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-observation",
  "version" : "0.1.0",
  "name" : "SEDISHObservation",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHObservation"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH Observation",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISH Observation"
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
  "description" : "An OpenMRS obs. Obs groups become an Observation with `hasMember`. Demographic and\nsocial concepts that duplicate Patient data, and the obs groups the pipeline turns into Immunization and\nMedicationStatement, are not sent. Numeric values carry no unit.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Une obs OpenMRS. Les groupes d'obs deviennent une Observation avec `hasMember`. Les concepts\ndémographiques et sociaux qui dupliquent des données du Patient, ainsi que les groupes d'obs que le pipeline transforme en Immunization et\nMedicationStatement, ne sont pas envoyés. Les valeurs numériques n'ont pas d'unité."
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
    "identity" : "sct-concept",
    "uri" : "http://snomed.info/conceptdomain",
    "name" : "SNOMED CT Concept Domain Binding"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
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
    "identity" : "sct-attr",
    "uri" : "http://snomed.org/attributebinding",
    "name" : "SNOMED CT Attribute Binding"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Observation",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Observation",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Observation.id",
      "path" : "Observation.id",
      "short" : "OpenMRS obs uuid",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "uuid de l'obs OpenMRS"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Observation.meta",
      "path" : "Observation.meta",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Observation.meta.tag",
      "path" : "Observation.meta.tag",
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
      "id" : "Observation.meta.tag:msppSite",
      "path" : "Observation.meta.tag",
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
      "id" : "Observation.meta.tag:msppSite.system",
      "path" : "Observation.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/mspp-site"
    },
    {
      "id" : "Observation.meta.tag:msppSite.code",
      "path" : "Observation.meta.tag.code",
      "min" : 1
    },
    {
      "id" : "Observation.meta.tag:source",
      "path" : "Observation.meta.tag",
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
      "id" : "Observation.meta.tag:source.system",
      "path" : "Observation.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/source"
    },
    {
      "id" : "Observation.meta.tag:source.code",
      "path" : "Observation.meta.tag.code",
      "patternCode" : "consolidated-pipeline"
    },
    {
      "id" : "Observation.status",
      "path" : "Observation.status",
      "comment" : "SEDISH senders always send final.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les émetteurs SEDISH envoient toujours final."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Observation.category",
      "path" : "Observation.category",
      "short" : "laboratory, procedure, exam or survey, from the concept class",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "laboratory, procedure, exam ou survey, d'après la classe du concept"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "max" : "1",
      "mustSupport" : true,
      "binding" : {
        "strength" : "required",
        "valueSet" : "http://hl7.org/fhir/ValueSet/observation-category"
      }
    },
    {
      "id" : "Observation.code",
      "path" : "Observation.code",
      "mustSupport" : true
    },
    {
      "id" : "Observation.code.coding",
      "path" : "Observation.code.coding",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Observation.code.coding.system",
      "path" : "Observation.code.coding.system",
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
      "id" : "Observation.code.coding.code",
      "path" : "Observation.code.coding.code",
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
      "id" : "Observation.code.coding.display",
      "path" : "Observation.code.coding.display",
      "mustSupport" : true
    },
    {
      "id" : "Observation.code.text",
      "path" : "Observation.code.text",
      "mustSupport" : true
    },
    {
      "id" : "Observation.subject",
      "path" : "Observation.subject",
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
      "min" : 1,
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient",
        "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/shr-patient-stub"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Observation.subject.reference",
      "path" : "Observation.subject.reference",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Observation.encounter",
      "path" : "Observation.encounter",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-encounter"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Observation.effective[x]",
      "path" : "Observation.effective[x]",
      "min" : 1,
      "type" : [{
        "code" : "dateTime"
      }],
      "mustSupport" : true
    },
    {
      "id" : "Observation.issued",
      "path" : "Observation.issued",
      "mustSupport" : true
    },
    {
      "id" : "Observation.performer",
      "path" : "Observation.performer",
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
      "id" : "Observation.value[x]",
      "path" : "Observation.value[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "ordered" : false,
        "rules" : "open"
      },
      "mustSupport" : true
    },
    {
      "id" : "Observation.value[x]:valueQuantity",
      "path" : "Observation.value[x]",
      "sliceName" : "valueQuantity",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Quantity"
      }]
    },
    {
      "id" : "Observation.value[x]:valueQuantity.unit",
      "path" : "Observation.value[x].unit",
      "comment" : "Not populated by SEDISH senders: numeric values carry no unit (see Known Issues).",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Non renseigné par les émetteurs SEDISH : les valeurs numériques n'ont pas d'unité (voir Problèmes connus)."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Observation.value[x]:valueQuantity.system",
      "path" : "Observation.value[x].system",
      "comment" : "Not populated by SEDISH senders: numeric values carry no unit (see Known Issues).",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Non renseigné par les émetteurs SEDISH : les valeurs numériques n'ont pas d'unité (voir Problèmes connus)."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Observation.value[x]:valueQuantity.code",
      "path" : "Observation.value[x].code",
      "comment" : "Not populated by SEDISH senders: numeric values carry no unit (see Known Issues).",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Non renseigné par les émetteurs SEDISH : les valeurs numériques n'ont pas d'unité (voir Problèmes connus)."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Observation.interpretation",
      "path" : "Observation.interpretation",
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
      "id" : "Observation.referenceRange",
      "path" : "Observation.referenceRange",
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
      "id" : "Observation.hasMember",
      "path" : "Observation.hasMember",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-observation"]
      }],
      "mustSupport" : true
    }]
  }
}

```
