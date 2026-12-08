# iSantePlus ID - SEDISH Roaming Care Implementation Guide v0.1.0

## NamingSystem: iSantePlus ID 



## Resource Content

```json
{
  "resourceType" : "NamingSystem",
  "id" : "ISantePlusIdNamingSystem",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url",
    "valueUri" : "https://digi-uw.github.io/roaming-care-ig/NamingSystem/ISantePlusIdNamingSystem"
  },
  {
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.version",
    "valueString" : "0.1.0"
  }],
  "name" : "ISantePlusID",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "ISantePlusID"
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
  "description" : "The iSantePlus ID OpenMRS identifier type (uuid `05a29f94-c0ed-11e2-94be-8c13b969e334`). Issued per site, so the same value can belong to different people at different sites. Not unique across SEDISH.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Le type d'identifiant OpenMRS iSantePlus ID (uuid `05a29f94-c0ed-11e2-94be-8c13b969e334`). Attribué par site : la même valeur peut donc appartenir à des personnes différentes sur des sites différents. Non unique dans SEDISH."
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
    "value" : "http://isanteplus.org/openmrs/fhir2/3-isanteplus-id",
    "_value" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "http://isanteplus.org/openmrs/fhir2/3-isanteplus-id"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "preferred" : true
  }]
}

```
