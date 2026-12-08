# Code ST - SEDISH Roaming Care Implementation Guide v0.1.0

## NamingSystem: Code ST 



## Resource Content

```json
{
  "resourceType" : "NamingSystem",
  "id" : "CodeSTNamingSystem",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url",
    "valueUri" : "https://digi-uw.github.io/roaming-care-ig/NamingSystem/CodeSTNamingSystem"
  },
  {
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.version",
    "valueString" : "0.1.0"
  }],
  "name" : "CodeST",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "CodeST"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "status" : "active",
  "kind" : "identifier",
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
  "description" : "The Code ST OpenMRS identifier type (uuid `d059f6d0-9e42-4760-8de1-8316b48bc5f1`).",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Le type d'identifiant OpenMRS Code ST (uuid `d059f6d0-9e42-4760-8de1-8316b48bc5f1`)."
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
  "uniqueId" : [{
    "type" : "uri",
    "value" : "http://isanteplus.org/openmrs/fhir2/6-code-st",
    "_value" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "http://isanteplus.org/openmrs/fhir2/6-code-st"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "preferred" : true
  }]
}

```
