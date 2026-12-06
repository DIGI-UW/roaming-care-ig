# Bundle de transaction du pipeline consolidé - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: Bundle de transaction du pipeline consolidé 

**Utilisations:**

* Ce/t/te Profil n'est utilisé/e par aucun autre profil dans ce guide d'implémentation

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-consolidated-transaction-bundle.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Bundle](http://hl7.org/fhir/R4/bundle.html) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Bundle](http://hl7.org/fhir/R4/bundle.html) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [Bundle](http://hl7.org/fhir/R4/bundle.html) 

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Bundle](http://hl7.org/fhir/R4/bundle.html) 

 

Autres représentations du profil : [CSV](../StructureDefinition-consolidated-transaction-bundle.csv), [Excel](../StructureDefinition-consolidated-transaction-bundle.xlsx), [Schematron](../StructureDefinition-consolidated-transaction-bundle.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "consolidated-transaction-bundle",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/consolidated-transaction-bundle",
  "version" : "0.1.0",
  "name" : "ConsolidatedTransactionBundle",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "ConsolidatedTransactionBundle"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "Consolidated pipeline transaction Bundle",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Bundle de transaction du pipeline consolidé"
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
  "description" : "What the consolidated pipeline POSTs to OpenHIM `/consolidated/fhir`. Every entry\nis a plain `PUT {type}/{id}` with no `fullUrl`; references between entries are literal `Type/id`. Each cycle sends\npages of up to 100 changed Patients, then one bundle per patient with changed clinical data (that Patient first,\nthen its changed resources), then every Location.\n\nThe FHIR router ignores `Bundle.type`, `entry.fullUrl` and `entry.request`: it rebuilds each entry as `PUT\n{type}/{id}`, so a sender has to use client-assigned ids and literal references.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Ce que le pipeline consolidé envoie par POST à OpenHIM `/consolidated/fhir`. Chaque entrée\nest un simple `PUT {type}/{id}` sans `fullUrl` ; les références entre entrées sont des `Type/id` littéraux. Chaque cycle envoie\ndes pages de 100 Patients modifiés au plus, puis un bundle par patient ayant des données cliniques modifiées (ce Patient d'abord,\npuis ses ressources modifiées), puis chaque Location.\n\nLe routeur FHIR ignore `Bundle.type`, `entry.fullUrl` et `entry.request` : il reconstruit chaque entrée en `PUT\n{type}/{id}`, de sorte qu'un émetteur doit utiliser des ids attribués par le client et des références littérales."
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
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Bundle",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Bundle",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Bundle",
      "path" : "Bundle"
    },
    {
      "id" : "Bundle.type",
      "path" : "Bundle.type",
      "patternCode" : "transaction"
    },
    {
      "id" : "Bundle.entry",
      "path" : "Bundle.entry",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry.fullUrl",
      "path" : "Bundle.entry.fullUrl",
      "comment" : "The pipeline sends no fullUrl, which FHIR R4 validators report as an error (see Known Issues). The examples carry one so that they validate.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le pipeline n'envoie pas de fullUrl, ce que les validateurs FHIR R4 signalent comme une erreur (voir Problèmes connus). Les exemples en portent un afin d'être valides."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Bundle.entry.resource",
      "path" : "Bundle.entry.resource",
      "min" : 1,
      "type" : [{
        "code" : "Patient",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient-consolidated"]
      },
      {
        "code" : "Location",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-location"]
      },
      {
        "code" : "Encounter",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-visit",
        "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-encounter"]
      },
      {
        "code" : "Observation",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-observation"]
      },
      {
        "code" : "Condition",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-condition"]
      },
      {
        "code" : "AllergyIntolerance",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-allergyintolerance"]
      },
      {
        "code" : "MedicationRequest",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-medicationrequest"]
      },
      {
        "code" : "MedicationStatement",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-medicationstatement"]
      },
      {
        "code" : "Immunization",
        "profile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-immunization"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry.request",
      "path" : "Bundle.entry.request",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Bundle.entry.request.method",
      "path" : "Bundle.entry.request.method",
      "patternCode" : "PUT"
    },
    {
      "id" : "Bundle.entry.request.url",
      "path" : "Bundle.entry.request.url",
      "short" : "{resourceType}/{id}",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "{resourceType}/{id}"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    }]
  }
}

```
