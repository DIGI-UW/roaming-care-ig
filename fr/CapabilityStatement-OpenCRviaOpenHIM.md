# OpenCR tel que SEDISH l'utilise - SEDISH Roaming Care Implementation Guide v0.1.0

## CapabilityStatement: OpenCR tel que SEDISH l'utilise 

 [Fichier de définition d'OpenAPI-Swagger](../OpenCRviaOpenHIM.openapi.json) | [Télécharger](../OpenCRviaOpenHIM.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "OpenCRviaOpenHIM",
  "url" : "https://digi-uw.github.io/roaming-care-ig/CapabilityStatement/OpenCRviaOpenHIM",
  "version" : "0.1.0",
  "name" : "OpenCRviaOpenHIM",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "OpenCRviaOpenHIM"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "OpenCR as SEDISH uses it",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "OpenCR tel que SEDISH l'utilise"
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
  "description" : "The part of OpenCR's FHIR API that SEDISH uses, reached through the OpenHIM channel `^/CR/fhir.*$` (GET, POST, PUT; roles emr, shr, test). OpenCR matches every Patient written to it against its decision rules and links it to a golden record. It does not support conditional update.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "La partie de l'API FHIR d'OpenCR que SEDISH utilise, accessible par le canal OpenHIM `^/CR/fhir.*$` (GET, POST, PUT ; rôles emr, shr, test). OpenCR compare chaque Patient qui y est écrit à ses règles de décision et le lie à un dossier maître (golden record). Il ne prend pas en charge la mise à jour conditionnelle."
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
  "kind" : "instance",
  "implementation" : {
    "description" : "OpenCR, behind OpenHIM",
    "_description" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "OpenCR, derrière OpenHIM"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "url" : "https://openhimcore.example.org/CR/fhir"
  },
  "fhirVersion" : "4.0.1",
  "format" : ["json"],
  "rest" : [{
    "mode" : "server",
    "security" : {
      "description" : "HTTP Basic against an OpenHIM client. OpenCR records which client wrote each source record as a meta.tag in the clientid system.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "HTTP Basic auprès d'un client OpenHIM. OpenCR enregistre quel client a écrit chaque dossier source sous la forme d'un meta.tag dans le système clientid."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    "resource" : [{
      "type" : "Patient",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient"],
      "documentation" : "A PUT creates or updates one source record and links it to a golden record. On an update every array in the body, meta.tag included, replaces the stored one. The source key is one of OpenCR's internalid systems; a Patient with none of them is rejected with a 500 OperationOutcome. The reply echoes the submitted Patient with its id, version and (client-registry-fork develop) the CRUID tag.",
      "_documentation" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Un PUT crée ou met à jour un dossier source et le lie à un dossier maître. Lors d'une mise à jour, chaque tableau du corps, meta.tag compris, remplace celui qui est stocké. La clé source est l'un des systèmes internalid d'OpenCR ; un Patient qui n'en a aucun est rejeté avec une OperationOutcome 500. La réponse renvoie le Patient soumis avec son id, sa version et (client-registry-fork develop) l'étiquette CRUID."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "interaction" : [{
        "code" : "update"
      },
      {
        "code" : "read"
      },
      {
        "code" : "search-type"
      }],
      "updateCreate" : true,
      "conditionalUpdate" : false,
      "searchInclude" : ["Patient:link"]
    }]
  }]
}

```
