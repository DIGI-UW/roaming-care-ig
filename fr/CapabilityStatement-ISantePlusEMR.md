# DME iSantePlus (client du registre) - SEDISH Roaming Care Implementation Guide v0.1.0

## CapabilityStatement: DME iSantePlus (client du registre) 

 [Fichier de définition d'OpenAPI-Swagger](../ISantePlusEMR.openapi.json) | [Télécharger](../ISantePlusEMR.openapi.json) 



## Resource Content

```json
{
  "resourceType" : "CapabilityStatement",
  "id" : "ISantePlusEMR",
  "url" : "https://digi-uw.github.io/roaming-care-ig/CapabilityStatement/ISantePlusEMR",
  "version" : "0.1.0",
  "name" : "ISantePlusEMR",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "ISantePlusEMR"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "iSantePlus EMR (registry client)",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "DME iSantePlus (client du registre)"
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
  "description" : "What an iSantePlus EMR does against OpenHIM `/CR/fhir` through its mpi-client and the iSantePlus registry search. All calls use HTTP Basic auth with the site's OpenHIM client (`mpi-client.msg.sendingApplication` / `mpi-client.security.authtoken`). The summary fetch from `/SHR/ips` is not a FHIR RESTful interaction; see Transactions and Endpoints.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Ce qu'un DME iSantePlus fait auprès d'OpenHIM `/CR/fhir` par son mpi-client et la recherche dans le registre d'iSantePlus. Tous les appels utilisent l'authentification HTTP Basic avec le client OpenHIM du site (`mpi-client.msg.sendingApplication` / `mpi-client.security.authtoken`). La récupération du résumé depuis `/SHR/ips` n'est pas une interaction FHIR RESTful ; voir Transactions et points de terminaison."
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
    "documentation" : "Base: https://openhimcore.{domain}/CR/fhir (mpi-client.endpoint.pix.addr for writes, mpi-client.endpoint.pdq.addr for searches, mpi-client.endpoint.cr.addr for the registry search's reads).",
    "_documentation" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "Base : https://openhimcore.{domain}/CR/fhir (mpi-client.endpoint.pix.addr pour les écritures, mpi-client.endpoint.pdq.addr pour les recherches, mpi-client.endpoint.cr.addr pour les lectures de la recherche dans le registre)."
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "security" : {
      "description" : "HTTP Basic, OpenHIM client isanteplus-{MSPP code}.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "HTTP Basic, client OpenHIM isanteplus-{MSPP code}."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    "resource" : [{
      "type" : "Patient",
      "supportedProfile" : ["https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient-emr"],
      "documentation" : "PUT Patient/{OpenMRS uuid} after commit, in a background thread, on every patient save and every encounter save with observations. Not retried on failure. The golden id is read from the reply (CRUID tag or refer link) or, failing that, by re-checking the stored ECID and then searching on the source key, and stored as the ECID identifier. An export is skipped while one for the same patient is still running.",
      "_documentation" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "PUT Patient/{OpenMRS uuid} après le commit, dans un thread d'arrière-plan, à chaque enregistrement d'un patient et à chaque enregistrement d'une rencontre avec des observations. Aucune nouvelle tentative en cas d'échec. L'identifiant SEDISH (CRUID) est lu dans la réponse (étiquette CRUID ou lien refer) ou, à défaut, en revérifiant l'ECID stocké puis en recherchant par la clé source, et il est stocké comme identifiant ECID. Un export est ignoré tant qu'un autre pour le même patient est encore en cours."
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
      "searchInclude" : ["Patient:link"],
      "searchParam" : [{
        "name" : "identifier",
        "definition" : "http://hl7.org/fhir/SearchParameter/Patient-identifier",
        "type" : "token",
        "documentation" : "Registry search box (value only), golden-id resolution by source key (system|value).",
        "_documentation" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Champ de recherche du registre (valeur seule), résolution de l'identifiant SEDISH (CRUID) par clé source (system|value)."
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        }
      },
      {
        "name" : "name",
        "definition" : "http://hl7.org/fhir/SearchParameter/Patient-name",
        "type" : "string",
        "documentation" : "Registry search box, with the :contains modifier, one parameter per word.",
        "_documentation" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Champ de recherche du registre, avec le modificateur :contains, un paramètre par mot."
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        }
      },
      {
        "name" : "_id",
        "definition" : "http://hl7.org/fhir/SearchParameter/Resource-id",
        "type" : "token",
        "documentation" : "With _include=Patient:link, to fetch a golden record and every site record linked to it.",
        "_documentation" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Avec _include=Patient:link, pour récupérer un dossier maître (golden record) et chaque dossier local qui lui est lié."
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        }
      },
      {
        "name" : "family",
        "definition" : "http://hl7.org/fhir/SearchParameter/individual-family",
        "type" : "string",
        "documentation" : "registrationapp similar-patient search (where enabled), with :contains.",
        "_documentation" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Recherche de patients similaires de registrationapp (là où elle est activée), avec :contains."
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        }
      },
      {
        "name" : "given",
        "definition" : "http://hl7.org/fhir/SearchParameter/individual-given",
        "type" : "string"
      },
      {
        "name" : "birthdate",
        "definition" : "http://hl7.org/fhir/SearchParameter/individual-birthdate",
        "type" : "date"
      },
      {
        "name" : "gender",
        "definition" : "http://hl7.org/fhir/SearchParameter/individual-gender",
        "type" : "token"
      },
      {
        "name" : "phone",
        "definition" : "http://hl7.org/fhir/SearchParameter/individual-phone",
        "type" : "token"
      },
      {
        "name" : "address-state",
        "definition" : "http://hl7.org/fhir/SearchParameter/individual-address-state",
        "type" : "string"
      },
      {
        "name" : "address-city",
        "definition" : "http://hl7.org/fhir/SearchParameter/individual-address-city",
        "type" : "string"
      }]
    }]
  }]
}

```
