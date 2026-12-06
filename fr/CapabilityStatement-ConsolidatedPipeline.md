# Pipeline consolidé (client) - SEDISH Roaming Care Implementation Guide v0.1.0

## CapabilityStatement: Pipeline consolidé (client) 

 [Fichier de définition d'OpenAPI-Swagger](../ConsolidatedPipeline.openapi.json) | [Télécharger](../ConsolidatedPipeline.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "ConsolidatedPipeline",
  "url" : "https://digi-uw.github.io/roaming-care-ig/CapabilityStatement/ConsolidatedPipeline",
  "version" : "0.1.0",
  "name" : "ConsolidatedPipeline",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "ConsolidatedPipeline"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "Consolidated pipeline (client)",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Pipeline consolidé (client)"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "status" : "active",
  "date" : "2026-12-04",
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
  "description" : "The consolidated pipeline. On each cycle it syncs changed rows from Consolidé, rebuilds the FHIR models and POSTs transaction bundles to OpenHIM `/consolidated/fhir` as the OpenHIM client `consolidated`.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Le pipeline consolidé. À chaque cycle, il synchronise les lignes modifiées depuis Consolidé, reconstruit les modèles FHIR et envoie par POST des bundles de transaction à OpenHIM `/consolidated/fhir` en tant que client OpenHIM `consolidated`."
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
  "kind" : "requirements",
  "fhirVersion" : "4.0.1",
  "format" : ["json"],
  "rest" : [{
    "mode" : "client",
    "documentation" : "POST Bundle (type transaction, PUT entries) to https://openhimcore.{domain}/consolidated/fhir, or http://openhim-core:5001/consolidated/fhir inside the stack. Up to three attempts on a 5xx or a network error; none more on a 4xx. A row is marked sent only after a 200 or 201.",
    "_documentation" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "POST d'un Bundle (type transaction, entrées PUT) vers https://openhimcore.{domain}/consolidated/fhir, ou http://openhim-core:5001/consolidated/fhir à l'intérieur de la pile. Jusqu'à trois tentatives en cas de 5xx ou d'erreur réseau ; aucune de plus en cas de 4xx. Une ligne n'est marquée comme envoyée qu'après un 200 ou un 201."
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "security" : {
      "description" : "HTTP Basic, OpenHIM client consolidated.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "HTTP Basic, client OpenHIM consolidated."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    "interaction" : [{
      "code" : "transaction"
    }]
  }]
}

```
