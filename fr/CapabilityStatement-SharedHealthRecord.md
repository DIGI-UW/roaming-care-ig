# Shared Health Record - SEDISH Roaming Care Implementation Guide v0.1.0

## CapabilityStatement: Shared Health Record 

 [Fichier de définition d'OpenAPI-Swagger](../SharedHealthRecord.openapi.json) | [Télécharger](../SharedHealthRecord.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "SharedHealthRecord",
  "url" : "https://digi-uw.github.io/roaming-care-ig/CapabilityStatement/SharedHealthRecord",
  "version" : "0.1.0",
  "name" : "SharedHealthRecord",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SharedHealthRecord"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "Shared Health Record",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Dossier de santé partagé (SHR)"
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
  "description" : "The SHR mediator in front of HAPI FHIR, behind the OpenHIM channel `^/SHR/fhir.*$`. Runs with mpiLinkOnly: Patients are reduced to SHR Patient stubs linked to their golden record; clinical resources are stored unchanged and keep their site-local subject. The consolidated summary at `/SHR/ips` is described in Transactions and Endpoints.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Le médiateur SHR devant HAPI FHIR, derrière le canal OpenHIM `^/SHR/fhir.*$`. Fonctionne avec mpiLinkOnly : les Patients sont réduits à des Patients SHR minimaux (stubs) liés à leur dossier maître (golden record) ; les ressources cliniques sont stockées sans modification et conservent leur sujet local au site. Le résumé consolidé à `/SHR/ips` est décrit dans Transactions et points de terminaison."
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
    "description" : "SHR mediator with HAPI FHIR",
    "_description" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "Médiateur SHR avec HAPI FHIR"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "url" : "https://openhimcore.example.org/SHR/fhir"
  },
  "fhirVersion" : "4.0.1",
  "format" : ["json"],
  "rest" : [{
    "mode" : "server",
    "documentation" : "POST [base] with a Bundle: each Patient is looked up in OpenCR identifier by identifier, given a refer link to its golden record and stripped to a stub; a stub for each golden record is added; the bundle is then stored in HAPI as-is. HAPI allows client-assigned ids, enforces referential integrity on write and auto-creates placeholder targets for references it cannot resolve.",
    "_documentation" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "POST [base] avec un Bundle : chaque Patient est recherché dans OpenCR identifiant par identifiant, reçoit un lien refer vers son dossier maître et est réduit à un stub ; un stub est ajouté pour chaque dossier maître ; le bundle est ensuite stocké tel quel dans HAPI. HAPI autorise les id attribués par le client, impose l'intégrité référentielle à l'écriture et crée automatiquement des cibles de substitution pour les références qu'il ne peut pas résoudre."
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "resource" : [{
      "type" : "Patient",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/shr-patient-stub"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }]
    },
    {
      "type" : "Encounter",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-encounter",
      "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-visit"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }]
    },
    {
      "type" : "Observation",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-observation"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }]
    },
    {
      "type" : "Condition",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-condition"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }]
    },
    {
      "type" : "AllergyIntolerance",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-allergyintolerance"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }]
    },
    {
      "type" : "MedicationRequest",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-medicationrequest"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }]
    },
    {
      "type" : "MedicationStatement",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-medicationstatement"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }]
    },
    {
      "type" : "Immunization",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-immunization"],
      "interaction" : [{
        "code" : "read"
      },
      {
        "code" : "search-type"
      }]
    },
    {
      "type" : "Location",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-location"],
      "interaction" : [{
        "code" : "read"
      }]
    }],
    "interaction" : [{
      "code" : "transaction"
    }]
  }]
}

```
