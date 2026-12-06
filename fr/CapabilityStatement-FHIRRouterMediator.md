# Médiateur du routeur FHIR - SEDISH Roaming Care Implementation Guide v0.1.0

## CapabilityStatement: Médiateur du routeur FHIR 

 [Fichier de définition d'OpenAPI-Swagger](../FHIRRouterMediator.openapi.json) | [Télécharger](../FHIRRouterMediator.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "FHIRRouterMediator",
  "url" : "https://digi-uw.github.io/roaming-care-ig/CapabilityStatement/FHIRRouterMediator",
  "version" : "0.1.0",
  "name" : "FHIRRouterMediator",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "FHIRRouterMediator"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "FHIR router mediator",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Médiateur routeur FHIR"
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
  "description" : "DIGI-UW/fhir-router-mediator, behind the OpenHIM channel `^/consolidated/fhir.*$` (POST, role emr). It splits each incoming bundle: every Patient is PUT to OpenCR one at a time, then, if the bundle has any clinical resource, the whole bundle (Patients included) is POSTed to the SHR as one transaction. It never rewrites references.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "DIGI-UW/fhir-router-mediator, derrière le canal OpenHIM `^/consolidated/fhir.*$` (POST, rôle emr). Il divise chaque bundle reçu : chaque Patient est envoyé par PUT à OpenCR un par un, puis, si le bundle contient au moins une ressource clinique, le bundle entier (Patients compris) est envoyé par POST au SHR en une seule transaction. Il ne réécrit jamais les références."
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
    "description" : "ghcr.io/digi-uw/fhir-router-mediator:main",
    "_description" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "ghcr.io/digi-uw/fhir-router-mediator:main"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    }
  },
  "fhirVersion" : "4.0.1",
  "format" : ["json"],
  "rest" : [{
    "mode" : "server",
    "documentation" : "POST [base] with a Bundle. Bundle.type, entry.fullUrl and entry.request are ignored; entries without resourceType or id are dropped; duplicates by type/id keep the first. Replies 200 only when every downstream call succeeded, else 502; OpenCR writes are not rolled back.",
    "_documentation" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "POST [base] avec un Bundle. Bundle.type, entry.fullUrl et entry.request sont ignorés ; les entrées sans resourceType ou id sont écartées ; parmi les doublons par type/id, seul le premier est conservé. Répond 200 uniquement si chaque appel en aval a réussi, sinon 502 ; les écritures dans OpenCR ne sont pas annulées."
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "interaction" : [{
      "code" : "transaction"
    }]
  },
  {
    "mode" : "client",
    "documentation" : "To OpenCR (http://openhim-core:5001/CR/fhir): GET Patient/{id}, then PUT Patient/{id}. When another OpenHIM client (an EMR) already wrote the record, only missing identifiers, extensions, phones, contacts and (if none) an address are added. To the SHR (http://openhim-core:5001/SHR/fhir): POST one transaction Bundle of PUT entries.",
    "_documentation" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "Vers OpenCR (http://openhim-core:5001/CR/fhir) : GET Patient/{id}, puis PUT Patient/{id}. Lorsqu'un autre client OpenHIM (un DME) a déjà écrit le dossier, seuls les identifiants, extensions, téléphones et contacts manquants et (s'il n'y en a pas) une adresse sont ajoutés. Vers le SHR (http://openhim-core:5001/SHR/fhir) : POST d'un seul Bundle de transaction composé d'entrées PUT."
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "resource" : [{
      "type" : "Patient",
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "update"
      }]
    }],
    "interaction" : [{
      "code" : "transaction"
    }]
  }]
}

```
