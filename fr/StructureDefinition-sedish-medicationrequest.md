# SEDISH MedicationRequest - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: SEDISH MedicationRequest 

**Utilisations:**

* Utilise ce/t/te Profil: [Consolidated pipeline transaction Bundle](StructureDefinition-consolidated-transaction-bundle.md)
* CapabilityStatements utilisant ce Profil: [Shared Health Record](CapabilityStatement-SharedHealthRecord.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-sedish-medicationrequest.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [MedicationRequest](http://hl7.org/fhir/R4/medicationrequest.html) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [MedicationRequest](http://hl7.org/fhir/R4/medicationrequest.html) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [MedicationRequest](http://hl7.org/fhir/R4/medicationrequest.html) 

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [MedicationRequest](http://hl7.org/fhir/R4/medicationrequest.html) 

 

Autres représentations du profil : [CSV](../StructureDefinition-sedish-medicationrequest.csv), [Excel](../StructureDefinition-sedish-medicationrequest.xlsx), [Schematron](../StructureDefinition-sedish-medicationrequest.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "sedish-medicationrequest",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-medicationrequest",
  "version" : "0.1.0",
  "name" : "SEDISHMedicationRequest",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHMedicationRequest"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH MedicationRequest",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISH MedicationRequest"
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
  "description" : "A prescription from iSantePlus's derived `patient_prescription` table. The drug is coded with the local iSantePlus drug id. Two prescriptions of the same drug in one encounter at one location get the same id.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Une prescription issue de la table dérivée `patient_prescription` d'iSantePlus. Le médicament est codé avec l'id local du médicament iSantePlus. Deux prescriptions du même médicament dans une même rencontre et un même lieu reçoivent le même id."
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
    "identity" : "script10.6",
    "uri" : "http://ncpdp.org/SCRIPT10_6",
    "name" : "Mapping to NCPDP SCRIPT 10.6"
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
  "type" : "MedicationRequest",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/MedicationRequest",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "MedicationRequest.id",
      "path" : "MedicationRequest.id",
      "short" : "medreq- + MD5 of site, encounter, location and drug",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "medreq- + MD5 du site, de la rencontre, du lieu et du médicament"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.meta",
      "path" : "MedicationRequest.meta",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.meta.tag",
      "path" : "MedicationRequest.meta.tag",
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
      "id" : "MedicationRequest.meta.tag:msppSite",
      "path" : "MedicationRequest.meta.tag",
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
      "id" : "MedicationRequest.meta.tag:msppSite.system",
      "path" : "MedicationRequest.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/mspp-site"
    },
    {
      "id" : "MedicationRequest.meta.tag:msppSite.code",
      "path" : "MedicationRequest.meta.tag.code",
      "min" : 1
    },
    {
      "id" : "MedicationRequest.meta.tag:source",
      "path" : "MedicationRequest.meta.tag",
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
      "id" : "MedicationRequest.meta.tag:source.system",
      "path" : "MedicationRequest.meta.tag.system",
      "min" : 1,
      "fixedUri" : "http://sedish-haiti.org/fhir/source"
    },
    {
      "id" : "MedicationRequest.meta.tag:source.code",
      "path" : "MedicationRequest.meta.tag.code",
      "patternCode" : "consolidated-pipeline"
    },
    {
      "id" : "MedicationRequest.status",
      "path" : "MedicationRequest.status",
      "comment" : "SEDISH senders always send active.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les émetteurs SEDISH envoient toujours active."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.intent",
      "path" : "MedicationRequest.intent",
      "comment" : "SEDISH senders always send order.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les émetteurs SEDISH envoient toujours order."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.priority",
      "path" : "MedicationRequest.priority",
      "comment" : "SEDISH senders always send routine.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les émetteurs SEDISH envoient toujours routine."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.medication[x]",
      "path" : "MedicationRequest.medication[x]",
      "type" : [{
        "code" : "CodeableConcept"
      }],
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.medication[x].coding",
      "path" : "MedicationRequest.medication[x].coding",
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.medication[x].coding.system",
      "path" : "MedicationRequest.medication[x].coding.system",
      "fixedUri" : "http://isanteplus.org/openmrs/drug"
    },
    {
      "id" : "MedicationRequest.subject",
      "path" : "MedicationRequest.subject",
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
      "id" : "MedicationRequest.subject.reference",
      "path" : "MedicationRequest.subject.reference",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.encounter",
      "path" : "MedicationRequest.encounter",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-encounter"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.authoredOn",
      "path" : "MedicationRequest.authoredOn",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.requester",
      "path" : "MedicationRequest.requester",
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
      "id" : "MedicationRequest.dosageInstruction",
      "path" : "MedicationRequest.dosageInstruction",
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.dosageInstruction.text",
      "path" : "MedicationRequest.dosageInstruction.text",
      "mustSupport" : true
    },
    {
      "id" : "MedicationRequest.dosageInstruction.timing.repeat.bounds[x]",
      "path" : "MedicationRequest.dosageInstruction.timing.repeat.bounds[x]",
      "slicing" : {
        "discriminator" : [{
          "type" : "type",
          "path" : "$this"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "MedicationRequest.dosageInstruction.timing.repeat.bounds[x]:boundsDuration",
      "path" : "MedicationRequest.dosageInstruction.timing.repeat.bounds[x]",
      "sliceName" : "boundsDuration",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Duration"
      }],
      "mustSupport" : true
    }]
  }
}

```
