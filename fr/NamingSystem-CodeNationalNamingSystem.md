# Code National - SEDISH Roaming Care Implementation Guide v0.1.0

## NamingSystem: Code National 



## Resource Content

```json
{
  "resourceType" : "NamingSystem",
  "id" : "CodeNationalNamingSystem",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url",
    "valueUri" : "https://digi-uw.github.io/roaming-care-ig/NamingSystem/CodeNationalNamingSystem"
  },
  {
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.version",
    "valueString" : "0.1.0"
  }],
  "name" : "CodeNational",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "CodeNational"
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
  "description" : "The Code National OpenMRS identifier type (uuid `9fb4533d-4fd5-4276-875b-2ab41597f5dd`). The EMR generates a new local value when a patient is registered at a second site, so it does not identify a person across sites.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Le type d'identifiant OpenMRS Code National (uuid `9fb4533d-4fd5-4276-875b-2ab41597f5dd`). Le DME génère une nouvelle valeur locale lorsqu'un patient est enregistré sur un deuxième site ; il n'identifie donc pas une personne d'un site à l'autre."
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
    "value" : "http://isanteplus.org/openmrs/fhir2/5-code-national",
    "_value" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "http://isanteplus.org/openmrs/fhir2/5-code-national"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "preferred" : true
  }]
}

```
