# Clé source SEDISH - SEDISH Roaming Care Implementation Guide v0.1.0

## NamingSystem: Clé source SEDISH 



## Resource Content

```json
{
  "resourceType" : "NamingSystem",
  "id" : "SourceKeyNamingSystem",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url",
    "valueUri" : "https://digi-uw.github.io/roaming-care-ig/NamingSystem/SourceKeyNamingSystem"
  },
  {
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.version",
    "valueString" : "0.1.0"
  }],
  "name" : "SEDISHSourceKey",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHSourceKey"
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
  "responsible" : "Digital Initiatives Group, University of Washington (DIGI)",
  "_responsible" : {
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
  "description" : "The key SEDISH uses to say which site-local patient record a Patient is: `{MSPP site code}-{OpenMRS patient_id}`, for example `00001-1234`. The EMR's mpi-client and the consolidated pipeline build it the same way, so both feeds land on one OpenCR source record. It is one of OpenCR's `internalid` systems, and the SHR's `/ips/Patient/source-key/{key}` lookup key.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "La clé que SEDISH utilise pour indiquer à quel dossier local de patient correspond un Patient : `{MSPP site code}-{OpenMRS patient_id}`, par exemple `00001-1234`. Le mpi-client du DME et le pipeline consolidé la construisent de la même manière, de sorte que les deux flux aboutissent au même dossier source OpenCR. C'est l'un des systèmes `internalid` d'OpenCR, et la clé de recherche `/ips/Patient/source-key/{key}` du SHR."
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
    "value" : "http://sedish-haiti.org/fhir/source-key",
    "_value" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "http://sedish-haiti.org/fhir/source-key"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "preferred" : true
  }]
}

```
