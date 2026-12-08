# SEDISH Encounter - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: SEDISH Encounter 

**Utilisations:**

* Utilise ce/t/te Profil: [Consolidated pipeline transaction Bundle](StructureDefinition-consolidated-transaction-bundle.md)
* Référence ce Profil: [SEDISH Immunization](StructureDefinition-sedish-immunization.md), [SEDISH MedicationRequest](StructureDefinition-sedish-medicationrequest.md) and [SEDISH Observation](StructureDefinition-sedish-observation.md)
* CapabilityStatements utilisant ce Profil: [Shared Health Record](CapabilityStatement-SharedHealthRecord.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-sedish-encounter.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Encounter](http://hl7.org/fhir/R4/encounter.html) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Encounter](http://hl7.org/fhir/R4/encounter.html) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [Encounter](http://hl7.org/fhir/R4/encounter.html) 

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Encounter](http://hl7.org/fhir/R4/encounter.html) 

 

Autres représentations du profil : [CSV](../StructureDefinition-sedish-encounter.csv), [Excel](../StructureDefinition-sedish-encounter.xlsx), [Schematron](../StructureDefinition-sedish-encounter.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "sedish-encounter",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-encounter",
  "version" : "0.1.0",
  "name" : "SEDISHEncounter",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHEncounter"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH Encounter",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISH Encounter"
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
  "description" : "An OpenMRS encounter, tagged `encounter` as OpenMRS fhir2 does.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Une rencontre OpenMRS, étiquetée `encounter` comme le fait OpenMRS fhir2."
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
  "type" : "Encounter",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Encounter",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Encounter.id",
      "path" : "Encounter.id",
      "short" : "OpenMRS encounter uuid",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "uuid de la rencontre OpenMRS"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.meta",
      "path" : "Encounter.meta",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.meta.tag",
      "path" : "Encounter.meta.tag",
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
      "id" : "Encounter.meta.tag:msppSite",
      "path" : "Encounter.meta.tag",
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
      "id" : "Encounter.meta.tag:msppSite.system",
      "path" : "Encounter.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/mspp-site"
    },
    {
      "id" : "Encounter.meta.tag:msppSite.code",
      "path" : "Encounter.meta.tag.code",
      "min" : 1
    },
    {
      "id" : "Encounter.meta.tag:source",
      "path" : "Encounter.meta.tag",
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
      "id" : "Encounter.meta.tag:source.system",
      "path" : "Encounter.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/source"
    },
    {
      "id" : "Encounter.meta.tag:source.code",
      "path" : "Encounter.meta.tag.code",
      "patternCode" : "consolidated-pipeline"
    },
    {
      "id" : "Encounter.meta.tag:encounterTag",
      "path" : "Encounter.meta.tag",
      "sliceName" : "encounterTag",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.meta.tag:encounterTag.system",
      "path" : "Encounter.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://fhir.openmrs.org/ext/encounter-tag"
    },
    {
      "id" : "Encounter.meta.tag:encounterTag.code",
      "path" : "Encounter.meta.tag.code",
      "fixedCode" : "encounter"
    },
    {
      "id" : "Encounter.status",
      "path" : "Encounter.status",
      "comment" : "SEDISH senders always send finished.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les émetteurs SEDISH envoient toujours finished."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Encounter.class",
      "path" : "Encounter.class",
      "patternCoding" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "AMB"
      }
    },
    {
      "id" : "Encounter.type",
      "path" : "Encounter.type",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.type.coding.system",
      "path" : "Encounter.type.coding.system",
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
      "id" : "Encounter.type.coding.code",
      "path" : "Encounter.type.coding.code",
      "short" : "OpenMRS encounter type uuid",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "uuid du type de rencontre OpenMRS"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Encounter.subject",
      "path" : "Encounter.subject",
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
      "id" : "Encounter.subject.reference",
      "path" : "Encounter.subject.reference",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.participant",
      "path" : "Encounter.participant",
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
      "id" : "Encounter.period",
      "path" : "Encounter.period",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.period.start",
      "path" : "Encounter.period.start",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Encounter.period.end",
      "path" : "Encounter.period.end",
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
      "id" : "Encounter.location",
      "path" : "Encounter.location",
      "mustSupport" : true
    },
    {
      "id" : "Encounter.location.location",
      "path" : "Encounter.location.location",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-location"]
      }]
    },
    {
      "id" : "Encounter.serviceProvider",
      "path" : "Encounter.serviceProvider",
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
      "id" : "Encounter.partOf",
      "path" : "Encounter.partOf",
      "type" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-hierarchy",
          "valueBoolean" : true
        }],
        "code" : "Reference",
        "targetProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-visit"]
      }],
      "mustSupport" : true
    }]
  }
}

```
