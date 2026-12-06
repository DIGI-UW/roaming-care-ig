# Biometrics National Reference Code (fpnid) - SEDISH Roaming Care Implementation Guide v0.1.0

## NamingSystem: Biometrics National Reference Code (fpnid) 



## Resource Content

```json
{
  "resourceType" : "NamingSystem",
  "id" : "BiometricNationalNamingSystem",
  "extension" : [{
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url",
    "valueUri" : "https://digi-uw.github.io/roaming-care-ig/NamingSystem/BiometricNationalNamingSystem"
  },
  {
    "url" : "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.version",
    "valueString" : "0.1.0"
  }],
  "name" : "BiometricsNationalReferenceCode",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "BiometricsNationalReferenceCode"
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
  "description" : "The national fingerprint identifier (fpnid) returned by the national biometric deduplication service and stored on the Biometrics National Reference Code identifier type (uuid `5a597bcc-26ad-11e8-b467-0ed5f89f718b`). OpenCR decision rule 1 links two records on this value alone. The pipeline sends it only for status UNIQUE or DOUBLON in `national_fingerprint_mapping`.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "L'identifiant national d'empreinte digitale (fpnid) renvoyé par le service national de déduplication biométrique et stocké dans le type d'identifiant Biometrics National Reference Code (uuid `5a597bcc-26ad-11e8-b467-0ed5f89f718b`). La règle de décision 1 d'OpenCR lie deux dossiers sur cette seule valeur. Le pipeline ne l'envoie que pour le statut UNIQUE ou DOUBLON dans `national_fingerprint_mapping`."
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
    "value" : "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code",
    "_value" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code"
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "preferred" : true
  }]
}

```
