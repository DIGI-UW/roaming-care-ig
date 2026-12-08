# Resource SEDISH Roaming Care Implementation Guide



## Resource Content

```json
{
  "resourceType" : "ImplementationGuide",
  "id" : "org.sedish-haiti.roamingcare",
  "language" : "en",
  "url" : "https://digi-uw.github.io/roaming-care-ig/ImplementationGuide/org.sedish-haiti.roamingcare",
  "version" : "0.1.0",
  "name" : "SEDISHRoamingCareImplementationGuide",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHRoamingCareImplementationGuide"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH Roaming Care Implementation Guide",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Guide d'implémentation SEDISH Roaming Care"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-08T14:36:12+00:00",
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
  "description" : "How patient identity and clinical records follow a patient between iSantePlus sites in Haiti through SEDISH: the real-time registration path (EMR to OpenHIM to OpenCR, with the golden record returned at registration), the scheduled consolidated path (site sync to the Consolidé database, the SQLMesh FHIR pipeline, the FHIR router, OpenCR and the Shared Health Record), and retrieval of a cross-site patient summary at another site.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Comment l'identité et les dossiers cliniques d'un patient le suivent d'un site iSantePlus à l'autre en Haïti grâce à SEDISH : la voie d'enregistrement en temps réel (du DME vers OpenHIM puis OpenCR, le dossier maître (golden record) étant renvoyé à l'enregistrement), la voie consolidée planifiée (synchronisation des sites vers la base de données Consolidé, le pipeline FHIR SQLMesh, le routeur FHIR, OpenCR et le Shared Health Record), et la récupération sur un autre site d'un résumé du patient couvrant tous les sites."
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
  "packageId" : "org.sedish-haiti.roamingcare",
  "license" : "CC-BY-SA-4.0",
  "fhirVersion" : ["4.0.1"],
  "dependsOn" : [{
    "id" : "hl7tx",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on HL7 Terminology"
    }],
    "uri" : "http://terminology.hl7.org/ImplementationGuide/hl7.terminology",
    "packageId" : "hl7.terminology.r4",
    "version" : "7.5.0"
  },
  {
    "id" : "hl7ext",
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/implementationguide-dependency-comment",
      "valueMarkdown" : "Automatically added as a dependency - all IGs depend on the HL7 Extension Pack"
    }],
    "uri" : "http://hl7.org/fhir/extensions/ImplementationGuide/hl7.fhir.uv.extensions",
    "packageId" : "hl7.fhir.uv.extensions.r4",
    "version" : "5.4.1"
  }],
  "definition" : {
    "extension" : [{
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-internal-dependency",
      "valueCode" : "hl7.fhir.uv.tools.r4#1.3.1"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "copyrightyear"
      },
      {
        "url" : "value",
        "valueString" : "2026+"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "releaselabel"
      },
      {
        "url" : "value",
        "valueString" : "ci-build"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-publisher"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-license"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-jurisdiction"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-version"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "show-inherited-invariants"
      },
      {
        "url" : "value",
        "valueString" : "false"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "pin-canonicals"
      },
      {
        "url" : "value",
        "valueString" : "pin-multiples"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "i18n-default-lang"
      },
      {
        "url" : "value",
        "valueString" : "en"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "i18n-lang"
      },
      {
        "url" : "value",
        "valueString" : "fr"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "translation-sources"
      },
      {
        "url" : "value",
        "valueString" : "input/translations/fr"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "extension-domain"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.openmrs.org"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://sedish-haiti.org/fhir/mspp-site"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://sedish-haiti.org/fhir/source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://fhir.openmrs.org/ext/encounter-tag"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://openclientregistry.org/fhir/cruid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://openclientregistry.org/fhir/clientid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://openhie.org/sedish/CodeSystem/ips-sections"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "special-url"
      },
      {
        "url" : "value",
        "valueString" : "http://isanteplus.org/openmrs/drug"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "autoload-resources"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid-template"
      },
      {
        "url" : "value",
        "valueString" : "template/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-liquid-template"
      },
      {
        "url" : "value",
        "valueString" : "input/liquid"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-image-source"
      },
      {
        "url" : "value",
        "valueString" : "input/images-source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-image-source"
      },
      {
        "url" : "value",
        "valueString" : "template/images-source"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-qa"
      },
      {
        "url" : "value",
        "valueString" : "temp/qa"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-temp"
      },
      {
        "url" : "value",
        "valueString" : "temp/pages"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-output"
      },
      {
        "url" : "value",
        "valueString" : "output"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-suppressed-warnings"
      },
      {
        "url" : "value",
        "valueString" : "input/ignoreWarnings.txt"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "path-history"
      },
      {
        "url" : "value",
        "valueString" : "https://digi-uw.github.io/roaming-care-ig/history.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-html"
      },
      {
        "url" : "value",
        "valueString" : "template-page.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "template-md"
      },
      {
        "url" : "value",
        "valueString" : "template-page-md.html"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-contact"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-context"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-copyright"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "apply-wg"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "active-tables"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "fmm-definition"
      },
      {
        "url" : "value",
        "valueString" : "http://hl7.org/fhir/versions.html#maturity"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "propagate-status"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "excludelogbinaryformat"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    },
    {
      "extension" : [{
        "url" : "code",
        "valueCode" : "tabbed-snapshots"
      },
      {
        "url" : "value",
        "valueString" : "true"
      }],
      "url" : "http://hl7.org/fhir/tools/StructureDefinition/ig-parameter"
    }],
    "resource" : [{
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-084c3a13-8572-45ad-8f95-88c409059687.html"
      }],
      "reference" : {
        "reference" : "Encounter/084c3a13-8572-45ad-8f95-88c409059687"
      },
      "name" : "Adult first-visit encounter at Site A",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Rencontre de première visite adulte à Site A"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The adult first-visit form filled in during that visit. It is sent as an Encounter tagged `encounter`, part of the visit.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le formulaire de première visite adulte rempli pendant cette visite. Il est envoyé comme une Encounter étiquetée `encounter`, rattachée à la visite."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-encounter"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-BiometricNationalNamingSystem.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/BiometricNationalNamingSystem"
      },
      "name" : "Biometrics National Reference Code (fpnid)",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Biometrics National Reference Code (fpnid)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The national fingerprint identifier (fpnid) returned by the national biometric deduplication service and stored on the Biometrics National Reference Code identifier type (uuid `5a597bcc-26ad-11e8-b467-0ed5f89f718b`). OpenCR decision rule 1 links two records on this value alone. The pipeline sends it only for status UNIQUE or DOUBLON in `national_fingerprint_mapping`.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "L'identifiant national d'empreinte digitale (fpnid) renvoyé par le service national de dédoublonnage biométrique et stocké dans le type d'identifiant Biometrics National Reference Code (uuid `5a597bcc-26ad-11e8-b467-0ed5f89f718b`). La règle de décision 1 d'OpenCR lie deux dossiers sur cette seule valeur. Le pipeline ne l'envoie que pour le statut UNIQUE ou DOUBLON dans `national_fingerprint_mapping`."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-CodeNationalNamingSystem.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/CodeNationalNamingSystem"
      },
      "name" : "Code National",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Code National"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The Code National OpenMRS identifier type (uuid `9fb4533d-4fd5-4276-875b-2ab41597f5dd`). The EMR generates a new local value when a patient is registered at a second site, so it does not identify a person across sites.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le type d'identifiant OpenMRS Code National (uuid `9fb4533d-4fd5-4276-875b-2ab41597f5dd`). Le DME génère une nouvelle valeur locale lorsqu'un patient est enregistré sur un deuxième site : il n'identifie donc pas une personne d'un site à l'autre."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-CodePCNamingSystem.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/CodePCNamingSystem"
      },
      "name" : "Code PC",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Code PC"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The Code PC OpenMRS identifier type. Unlike the other site identifier systems, no fhir2 migration seeds it on the EMR: it is sent only where the `fhir_patient_identifier_system` row was added by hand.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le type d'identifiant OpenMRS Code PC. Contrairement aux autres systèmes d'identifiants de site, aucune migration fhir2 ne le crée sur le DME : il n'est envoyé que là où la ligne `fhir_patient_identifier_system` a été ajoutée à la main."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-CodeSTNamingSystem.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/CodeSTNamingSystem"
      },
      "name" : "Code ST",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Code ST"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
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
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-ConsolidatedPipeline.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/ConsolidatedPipeline"
      },
      "name" : "Consolidated pipeline (client)",
      "_name" : {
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
      "description" : "The consolidated pipeline. On each cycle it syncs changed rows from Consolidé, rebuilds the FHIR models and POSTs transaction bundles to OpenHIM `/consolidated/fhir` as its own OpenHIM client.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le pipeline consolidé. À chaque cycle, il synchronise les lignes modifiées depuis Consolidé, reconstruit les modèles FHIR et envoie par POST des bundles de transaction à OpenHIM `/consolidated/fhir` en tant que son propre client OpenHIM."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-consolidated-transaction-bundle.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/consolidated-transaction-bundle"
      },
      "name" : "Consolidated pipeline transaction Bundle",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Bundle de transaction du pipeline consolidé"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "What the consolidated pipeline POSTs to OpenHIM `/consolidated/fhir`. Every entry\nis a plain `PUT {type}/{id}` with no `fullUrl`; references between entries are literal `Type/id`. Each cycle sends\npages of up to 100 changed Patients, then one bundle per patient with changed clinical data (that Patient first,\nthen its changed resources), then every Location.\n\nThe FHIR router ignores `Bundle.type`, `entry.fullUrl` and `entry.request`: it rebuilds each entry as `PUT\n{type}/{id}`, so a sender has to use client-assigned ids and literal references.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-FHIRRouterMediator.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/FHIRRouterMediator"
      },
      "name" : "FHIR router mediator",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Médiateur du routeur FHIR"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "DIGI-UW/fhir-router-mediator, behind the OpenHIM channel `/consolidated/fhir` (POST). It splits each incoming bundle: every Patient is PUT to OpenCR one at a time, then, if the bundle has any clinical resource, the whole bundle (Patients included) is POSTed to the SHR as one transaction. It never rewrites references.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "DIGI-UW/fhir-router-mediator, derrière le canal OpenHIM `/consolidated/fhir` (POST). Il découpe chaque bundle entrant : chaque Patient est envoyé par PUT à OpenCR un par un, puis, si le bundle contient au moins une ressource clinique, le bundle entier (Patients compris) est envoyé par POST au SHR en une seule transaction. Il ne réécrit jamais les références."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-isanteplus-drug.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/isanteplus-drug"
      },
      "name" : "iSantePlus drug",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Médicament iSantePlus"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "OpenMRS `drug.drug_id` values as sent by the pipeline for MedicationRequest and drug-valued Observations. Ids are local to the OpenMRS dictionary.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Valeurs `drug.drug_id` d'OpenMRS telles que le pipeline les envoie pour MedicationRequest et pour les Observations dont la valeur est un médicament. Les ids sont propres au dictionnaire OpenMRS."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-ISantePlusEMR.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/ISantePlusEMR"
      },
      "name" : "iSantePlus EMR (registry client)",
      "_name" : {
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
      "description" : "What an iSantePlus EMR does against OpenHIM `/CR/fhir` through its mpi-client and the iSantePlus registry search. All calls use HTTP Basic auth with the site's OpenHIM client (`mpi-client.msg.sendingApplication` / `mpi-client.security.authtoken`). The summary fetch from `/SHR/ips` is not a FHIR RESTful interaction; see Transactions and Endpoints.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Ce qu'un DME iSantePlus fait auprès d'OpenHIM `/CR/fhir` au moyen de son mpi-client et de la recherche dans le registre d'iSantePlus. Tous les appels utilisent l'authentification HTTP Basic avec le client OpenHIM du site (`mpi-client.msg.sendingApplication` / `mpi-client.security.authtoken`). La récupération du résumé depuis `/SHR/ips` n'est pas une interaction FHIR RESTful ; voir Transactions et points de terminaison."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-ISantePlusIdNamingSystem.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/ISantePlusIdNamingSystem"
      },
      "name" : "iSantePlus ID",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "iSantePlus ID"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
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
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.html"
      }],
      "reference" : {
        "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
      },
      "name" : "Marie Exemple at Site A, as the EMR sends it",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Marie Exemple à Site A, telle que le DME l'envoie"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "PUT /CR/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb from the Site A EMR (OpenHIM client isanteplus-00001), right after registration.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "PUT /CR/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb depuis le DME de Site A (client OpenHIM isanteplus-00001), juste après l'enregistrement."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient-emr"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Patient"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Patient-5cf6f96e-4b24-4459-b040-afb6d2878258.html"
      }],
      "reference" : {
        "reference" : "Patient/5cf6f96e-4b24-4459-b040-afb6d2878258"
      },
      "name" : "Marie Exemple at Site B, as the EMR sends it",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Marie Exemple à Site B, telle que le DME l'envoie"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The patient registered again at Site B (OpenHIM client isanteplus-00002) after the clerk found her in the national registry. New local uuid, new local iSantePlus ID and Code National, new source key. OpenCR links it to the same golden record on the biometric national code.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "La patiente enregistrée à nouveau à Site B (client OpenHIM isanteplus-00002) après que l'agent d'enregistrement l'a trouvée dans le registre national. Nouvel uuid local, nouveaux iSantePlus ID et Code National locaux, nouvelle clé source. OpenCR lie ce dossier au même dossier maître (golden record) grâce au code national biométrique."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient-emr"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationStatement-60eb4f70-7aa3-4580-9482-46aeb29ec822.html"
      }],
      "reference" : {
        "reference" : "MedicationStatement/60eb4f70-7aa3-4580-9482-46aeb29ec822"
      },
      "name" : "Medication recorded on a form",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Médicament enregistré sur un formulaire"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "Acetaminophen recorded on a form, 500 mg three times a day for 5 days, with the dosage as the form's text.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "De l'acétaminophène enregistré sur un formulaire, 500 mg trois fois par jour pendant 5 jours, avec la posologie telle que le formulaire la saisit."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-medicationstatement"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-mspp-site.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/mspp-site"
      },
      "name" : "MSPP site codes",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Codes de site MSPP"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "MSPP (Ministère de la Santé Publique et de la Population) facility codes, used as the `meta.tag` that says which site recorded a resource, as the prefix of the source key, and (with an `id-` prefix when all digits) as the Location id. The codes listed are placeholders for this guide's examples; the code system holds every MSPP facility code.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-OpenCRviaOpenHIM.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/OpenCRviaOpenHIM"
      },
      "name" : "OpenCR as SEDISH uses it",
      "_name" : {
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
      "description" : "The part of OpenCR's FHIR API that SEDISH uses, reached through the OpenHIM channel `/CR/fhir` (GET, POST, PUT). OpenCR matches every Patient written to it against its decision rules and links it to a golden record. It does not support conditional update.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "La partie de l'API FHIR d'OpenCR qu'utilise SEDISH, accessible par le canal OpenHIM `/CR/fhir` (GET, POST, PUT). OpenCR compare chaque Patient qui y est écrit à ses règles de décision et le lie à un dossier maître (golden record). Il ne prend pas en charge la mise à jour conditionnelle."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-opencr-clientid.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/opencr-clientid"
      },
      "name" : "OpenCR client id tag",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Étiquette d'id de client OpenCR"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "Tag OpenCR adds to a source record naming the OpenHIM client that wrote it (for example `isanteplus-00001`, or the pipeline's client). The FHIR router reads it to tell an EMR-written record from one the pipeline owns. Its URI is `systems.CRBaseURI` + `/clientid`.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Étiquette qu'OpenCR ajoute à un dossier source pour nommer le client OpenHIM qui l'a écrit (par exemple `isanteplus-00001`, ou le client du pipeline). Le routeur FHIR la lit pour distinguer un dossier écrit par un DME d'un dossier appartenant au pipeline. Son URI est `systems.CRBaseURI` + `/clientid`."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-opencr-cruid.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/opencr-cruid"
      },
      "name" : "OpenCR CRUID tag",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Étiquette CRUID OpenCR"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "Tag OpenCR adds to the Patient it returns from a write (never to the stored record). The code is the id of the golden record (the CRUID). The code system has no fixed codes.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Étiquette qu'OpenCR ajoute au Patient qu'il renvoie après une écriture (jamais au dossier stocké). Le code est l'id du dossier maître (le CRUID). Le système de codes n'a pas de codes fixes."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-opencr-golden-search.html"
      }],
      "reference" : {
        "reference" : "Bundle/opencr-golden-search"
      },
      "name" : "OpenCR: golden record with its site records",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "OpenCR : dossier maître (golden record) et ses dossiers de site"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "Reply to GET /CR/fhir/Patient?_id=f8205aeb-963e-45c8-9068-38c2a1280242&_include=Patient:link, the call the EMR's registry search and the SHR's summary make to list every site record of one person. The Site A record was written by the EMR and later enriched by the pipeline (which added a birthplace the EMR had not sent), so it also carries the MSPP site tag and the pipeline's client id; the EMR registry search shows the site from that tag. The next EMR save at Site A replaces `meta.tag` and drops them again. The Site B record was never enriched and has no site tag.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Réponse à GET /CR/fhir/Patient?_id=f8205aeb-963e-45c8-9068-38c2a1280242&_include=Patient:link, l'appel que font la recherche dans le registre du DME et le résumé du SHR pour lister tous les dossiers de site d'une personne. Le dossier de Site A a été écrit par le DME puis enrichi par le pipeline (qui a ajouté un lieu de naissance que le DME n'avait pas envoyé), si bien qu'il porte aussi l'étiquette de site MSPP et l'id de client du pipeline ; la recherche dans le registre du DME affiche le site d'après cette étiquette. Le prochain enregistrement du DME à Site A remplace `meta.tag` et les supprime à nouveau. Le dossier de Site B n'a jamais été enrichi et n'a pas d'étiquette de site."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-openmrs-encounter-tag.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/openmrs-encounter-tag"
      },
      "name" : "OpenMRS encounter tag",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Étiquette de rencontre OpenMRS"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The tag OpenMRS fhir2 puts on an Encounter to tell an OpenMRS encounter from an OpenMRS visit, both of which it maps to FHIR Encounter. The pipeline copies it.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "L'étiquette qu'OpenMRS fhir2 place sur un Encounter pour distinguer une rencontre OpenMRS d'une visite OpenMRS, qu'il convertit toutes deux en Encounter FHIR. Le pipeline la reprend."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "AllergyIntolerance"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "AllergyIntolerance-a990b793-f292-4ded-9c93-f9191b56ebe3.html"
      }],
      "reference" : {
        "reference" : "AllergyIntolerance/a990b793-f292-4ded-9c93-f9191b56ebe3"
      },
      "name" : "Penicillin allergy",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Allergie à la pénicilline"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "An active penicillin allergy with a rash, both coded by OpenMRS concept uuids with no system.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Une allergie active à la pénicilline avec éruption cutanée, toutes deux codées par des uuid de concept OpenMRS sans système."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-allergyintolerance"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-consolidated-bundle-site-a.html"
      }],
      "reference" : {
        "reference" : "Bundle/consolidated-bundle-site-a"
      },
      "name" : "Pipeline bundle for Marie Exemple at Site A",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Bundle du pipeline pour Marie Exemple à Site A"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "One per-patient clinical bundle as the pipeline POSTs it to OpenHIM /consolidated/fhir: the Patient first, then the resources that changed since the last cycle. The pipeline sends no `fullUrl`; this example adds one so that it validates.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Un bundle clinique par patient tel que le pipeline l'envoie par POST à OpenHIM /consolidated/fhir : le Patient d'abord, puis les ressources modifiées depuis le dernier cycle. Le pipeline n'envoie pas de `fullUrl` ; cet exemple en ajoute un afin d'être valide."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/consolidated-transaction-bundle"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "MedicationRequest"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "MedicationRequest-medreq-9738136e722335da2d854336fbff8676.html"
      }],
      "reference" : {
        "reference" : "MedicationRequest/medreq-9738136e722335da2d854336fbff8676"
      },
      "name" : "Prescription",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Prescription"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A prescription for iSantePlus drug 78, one tablet a day for 30 days. Its id is derived from its content.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Une prescription du médicament iSantePlus 78, un comprimé par jour pendant 30 jours. Son id est dérivé de son contenu."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-medicationrequest"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-allergyintolerance.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-allergyintolerance"
      },
      "name" : "SEDISH AllergyIntolerance",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH AllergyIntolerance"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "An OpenMRS allergy. Coded allergens carry the concept uuid; non-coded allergens are sent as `code.text` only.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Une allergie OpenMRS. Les allergènes codés portent l'uuid du concept ; les allergènes non codés sont envoyés uniquement en `code.text`."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-condition.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-condition"
      },
      "name" : "SEDISH Condition",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH Condition"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A diagnosis from iSantePlus's derived `diagnosis` table, as an encounter diagnosis. The id is derived from its content, so a changed diagnosis date produces a new Condition.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Un diagnostic issu de la table dérivée `diagnosis` d'iSantePlus, en tant que diagnostic de rencontre. L'id est dérivé de son contenu : une date de diagnostic modifiée produit donc une nouvelle Condition."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-encounter.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-encounter"
      },
      "name" : "SEDISH Encounter",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH Encounter"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "An OpenMRS encounter, tagged `encounter` as OpenMRS fhir2 does.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Une rencontre OpenMRS, étiquetée `encounter` comme le fait OpenMRS fhir2."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-immunization.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-immunization"
      },
      "name" : "SEDISH Immunization",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH Immunization"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A vaccination recorded as an obs group (concepts 1421 or 509165705 with a vaccine in concept 984), recomposed by the pipeline.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Une vaccination enregistrée comme groupe d'obs (concepts 1421 ou 509165705 avec un vaccin dans le concept 984), recomposée par le pipeline."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-sedish-ips-sections.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/sedish-ips-sections"
      },
      "name" : "SEDISH IPS local sections",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Sections locales IPS de SEDISH"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "Section codes the SHR uses in the consolidated patient summary where it has no LOINC section code.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Codes de section que le SHR utilise dans le résumé du patient consolidé lorsqu'il n'a pas de code de section LOINC."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-location.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-location"
      },
      "name" : "SEDISH Location (site)",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH Location (site)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "An iSantePlus site, built by the pipeline from Consolidé `locations`. One per MSPP facility code; all of them are re-sent on every pipeline cycle. Its id is not the EMR's Location uuid.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Un site iSantePlus, construit par le pipeline à partir de `locations` de Consolidé. Une par code d'établissement MSPP ; toutes sont renvoyées à chaque cycle du pipeline. Son id n'est pas l'uuid de la Location du DME."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-medicationrequest.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-medicationrequest"
      },
      "name" : "SEDISH MedicationRequest",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH MedicationRequest"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A prescription from iSantePlus's derived `patient_prescription` table. The drug is coded with the local iSantePlus drug id. Two prescriptions of the same drug in one encounter at one location get the same id.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Une prescription issue de la table dérivée `patient_prescription` d'iSantePlus. Le médicament est codé avec l'id local du médicament iSantePlus. Deux prescriptions du même médicament dans une même rencontre et un même lieu reçoivent le même id."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-medicationstatement.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-medicationstatement"
      },
      "name" : "SEDISH MedicationStatement",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH MedicationStatement"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A medication recorded on a form as an obs group (concepts 1442, 163711, 1281, 160741), recomposed by the pipeline. Dosage is a text join of strength, frequency and duration.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Un médicament enregistré sur un formulaire comme groupe d'obs (concepts 1442, 163711, 1281, 160741), recomposé par le pipeline. La posologie est une concaténation textuelle du dosage, de la fréquence et de la durée."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-observation.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-observation"
      },
      "name" : "SEDISH Observation",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH Observation"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "An OpenMRS obs. Obs groups become an Observation with `hasMember`. Demographic and\nsocial concepts that duplicate Patient data, and the obs groups the pipeline turns into Immunization and\nMedicationStatement, are not sent. Numeric values carry no unit.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-patient.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-patient"
      },
      "name" : "SEDISH Patient",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH Patient"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A site-local patient record as SEDISH exchanges it: one OpenMRS patient at one iSantePlus site. Both feeds\nsend this shape to OpenCR, the EMR in real time (SEDISH Patient (EMR real-time feed)) and the consolidated\npipeline on a schedule (SEDISH Patient (consolidated pipeline)). It is never the golden record.\n\n`Patient.id` is the OpenMRS person uuid. The consolidated database keeps the EMR's uuid, so both feeds PUT\nthe same `Patient/{id}`, and the source key makes them one OpenCR source record.\n\nThe elements marked must-support are what OpenCR's decision rules read: the biometric national code (rule 1),\nofficial given and family name, gender and birth date (rules 2 and 5), the mother's name in\n`contact.name.text` (rule 3) and the phone in `telecom` (rule 4).",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-patient-consolidated.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-patient-consolidated"
      },
      "name" : "SEDISH Patient (consolidated pipeline)",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH Patient (pipeline consolidé)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The Patient the consolidated pipeline builds from\nthe Consolidé database for each `(mspp_code, patient_id)` and sends to the FHIR router, which PUTs it to OpenCR.\nIf an EMR already wrote that OpenCR record, the router only adds what is missing (identifiers, extensions, phone,\ncontacts, and an address when the record has none) and never replaces it.\n\nDifferences from the EMR feed: it carries the MSPP site tag and the pipeline source tag; it sends the biometric\nnational code from `national_fingerprint_mapping` (only status UNIQUE or DOUBLON) instead of the EMR's identifier;\nidentifier systems are matched by identifier type name, so a site whose type is named differently sends no\nidentifier of that type.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-patient-emr.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-patient-emr"
      },
      "name" : "SEDISH Patient (EMR real-time feed)",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SEDISH Patient (flux DME en temps réel)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The Patient the iSantePlus EMR's mpi-client (`santedb-mpiclient` with `mpi-client.endpoint.format=fhir`) PUTs to\nOpenHIM `/CR/fhir/Patient/{id}` after every patient save and every encounter save that has observations.\nIt is OpenMRS fhir2's PatientTranslator output, then:\n\n* identifiers with no `system`, with a blank or uuid-shaped value, or repeating a system already seen are dropped,\n  so only identifier types with a `fhir_patient_identifier_system` row survive;\n* the source key `{registration.msppCode}-{patient_id}` is appended (omitted when `registration.msppCode` is blank,\n  in which case OpenCR rejects the record);\n* the phone, mother's name, birthplace and registration contacts are added from person attributes and obs.\n\nThe EMR sets no `meta.tag`: OpenCR tags the record with the OpenHIM client id that wrote it.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CodeSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CodeSystem-sedish-source.html"
      }],
      "reference" : {
        "reference" : "CodeSystem/sedish-source"
      },
      "name" : "SEDISH record source",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Source des dossiers SEDISH"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "Tags the consolidated pipeline adds to every resource it sends, so its records can be found again (for example by reconciliation, which retracts what the source no longer produces).",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Étiquettes que le pipeline consolidé ajoute à chaque ressource qu'il envoie, afin que ses dossiers puissent être retrouvés (par exemple par la réconciliation, qui retire ce que la source ne produit plus)."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "NamingSystem"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "NamingSystem-SourceKeyNamingSystem.html"
      }],
      "reference" : {
        "reference" : "NamingSystem/SourceKeyNamingSystem"
      },
      "name" : "SEDISH source key",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Clé source SEDISH"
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
            "valueString" : "La clé qu'utilise SEDISH pour indiquer à quel dossier patient local au site correspond un Patient : `{MSPP site code}-{OpenMRS patient_id}`, par exemple `00001-1234`. Le mpi-client du DME et le pipeline consolidé la construisent de la même façon : les deux flux aboutissent donc à un seul dossier source OpenCR. C'est l'un des systèmes `internalid` d'OpenCR, et la clé de recherche `/ips/Patient/source-key/{key}` du SHR."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-sedish-visit.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/sedish-visit"
      },
      "name" : "SEDISH Visit",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Visite SEDISH"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "An OpenMRS visit, sent as an Encounter tagged `visit` the way OpenMRS fhir2 does it. Encounters of the visit point to it through `partOf`.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Une visite OpenMRS, envoyée comme un Encounter étiqueté `visit` à la manière d'OpenMRS fhir2. Les Encounters de la visite pointent vers elle par `partOf`."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "CapabilityStatement"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "CapabilityStatement-SharedHealthRecord.html"
      }],
      "reference" : {
        "reference" : "CapabilityStatement/SharedHealthRecord"
      },
      "name" : "Shared Health Record",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Shared Health Record"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The SHR mediator in front of HAPI FHIR, behind the OpenHIM channel `^/SHR/fhir.*$`. Runs with mpiLinkOnly: Patients are reduced to SHR Patient stubs linked to their golden record; clinical resources are stored unchanged and keep their site-local subject. The consolidated summary at `/SHR/ips` is described in Transactions and Endpoints.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le médiateur SHR devant HAPI FHIR, derrière le canal OpenHIM `^/SHR/fhir.*$`. Il fonctionne avec mpiLinkOnly : les Patients sont réduits à des Patients stubs SHR liées à leur dossier maître (golden record) ; les ressources cliniques sont stockées sans modification et conservent leur sujet local au site. Le résumé consolidé à `/SHR/ips` est décrit dans Transactions et points de terminaison."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "StructureDefinition:resource"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "StructureDefinition-shr-patient-stub.html"
      }],
      "reference" : {
        "reference" : "StructureDefinition/shr-patient-stub"
      },
      "name" : "SHR Patient stub",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Patient stub du SHR"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "What the Shared Health Record stores for a patient. The SHR mediator runs with `mpiLinkOnly: true`: on every\nincoming bundle it looks each Patient up in OpenCR identifier by identifier, in the order sent, and stops at the\nfirst identifier that finds a golden record (which can be another person's when that identifier is not unique;\nsee Known Issues). It adds a `refer` link to that golden record, and strips everything else, so no demographics are stored in the SHR. In the same transaction it adds a\nstub for the golden record itself, tagged with the OpenCR golden-record code and no tag system.\n\nClinical resources keep referring to the site-local `Patient/{id}`. Golden-record grouping happens only when the\nsummary is read.",
      "exampleBoolean" : false
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Bundle"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Bundle-shr-store-transaction-site-a.html"
      }],
      "reference" : {
        "reference" : "Bundle/shr-store-transaction-site-a"
      },
      "name" : "SHR: what it stores in HAPI",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "SHR : ce qu'il stocke dans HAPI"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The transaction the SHR mediator sends to HAPI after receiving the router's bundle for Marie Exemple at Site A: the Patient reduced to a stub with a refer link, a stub for the golden record (tag code only, no system), and the clinical resources unchanged, still referring to Patient/93f54453-8b22-4fb9-af60-ac887fead6fb.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "La transaction que le médiateur SHR envoie à HAPI après avoir reçu le bundle du routeur pour Marie Exemple à Site A : le Patient réduit à une stub avec un lien refer, une stub pour le dossier maître (code d'étiquette seulement, sans système), et les ressources cliniques inchangées, qui font toujours référence à Patient/93f54453-8b22-4fb9-af60-ac887fead6fb."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleBoolean" : true
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Location"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Location-id-00001.html"
      }],
      "reference" : {
        "reference" : "Location/id-00001"
      },
      "name" : "Site A",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Site A"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "The Site A site, MSPP code 00001.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le site de Site A, code MSPP 00001."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-location"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Condition"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Condition-cond-8979cc0077452047892132bcee656af0.html"
      }],
      "reference" : {
        "reference" : "Condition/cond-8979cc0077452047892132bcee656af0"
      },
      "name" : "Tuberculosis diagnosis",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Diagnostic de tuberculose"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A confirmed tuberculosis diagnosis, coded by an OpenMRS concept uuid with no system. Its id is derived from its content.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Un diagnostic de tuberculose confirmé, codé par un uuid de concept OpenMRS sans système. Son id est dérivé de son contenu."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-condition"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Immunization"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Immunization-a5694210-e2e2-4768-87a6-f353ff275585.html"
      }],
      "reference" : {
        "reference" : "Immunization/a5694210-e2e2-4768-87a6-f353ff275585"
      },
      "name" : "Vaccination",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Vaccination"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A first BCG dose given during the encounter.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Une première dose de BCG administrée pendant la rencontre."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-immunization"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Encounter"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Encounter-026fd525-f798-4521-8ba1-15bc25699b77.html"
      }],
      "reference" : {
        "reference" : "Encounter/026fd525-f798-4521-8ba1-15bc25699b77"
      },
      "name" : "Visit at Site A",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Visite à Site A"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "Marie Exemple's visit at Site A, which groups the encounters there. It is sent as an Encounter tagged `visit`.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "La visite de Marie Exemple à Site A, qui regroupe les rencontres sur place. Elle est envoyée comme une Encounter étiquetée `visit`."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-visit"
    },
    {
      "extension" : [{
        "url" : "http://hl7.org/fhir/tools/StructureDefinition/resource-information",
        "valueString" : "Observation"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/implementationguide-page",
        "valueUri" : "Observation-13b9c147-fe21-4885-8687-1e153ca7a89f.html"
      }],
      "reference" : {
        "reference" : "Observation/13b9c147-fe21-4885-8687-1e153ca7a89f"
      },
      "name" : "Weight",
      "_name" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Poids"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "description" : "A weight of 61.5 kg recorded on that form, coded by an OpenMRS concept uuid with no system.",
      "_description" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Un poids de 61,5 kg enregistré sur ce formulaire, codé par un uuid de concept OpenMRS sans système."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "exampleCanonical" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-observation"
    }],
    "page" : {
      "nameUrl" : "toc.html",
      "title" : "Table of Contents",
      "_title" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Table des matières"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "generation" : "html",
      "page" : [{
        "nameUrl" : "index.html",
        "title" : "Home",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Accueil"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "background.html",
        "title" : "Background",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Contexte"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "architecture.html",
        "title" : "Architecture and Actors",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Architecture et acteurs"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "workflows.html",
        "title" : "Workflows",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Flux de travail"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "api.html",
        "title" : "Transactions and Endpoints",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Transactions et points de terminaison"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "identifiers.html",
        "title" : "Identifiers, Tags and Code Systems",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Identifiants, étiquettes et systèmes de codes"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "configuration.html",
        "title" : "Deployment Configuration",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Configuration du déploiement"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "security.html",
        "title" : "Security and Privacy",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Sécurité et confidentialité"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "known-issues.html",
        "title" : "Known Issues",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Problèmes connus"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "downloads.html",
        "title" : "Downloads",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Téléchargements"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "changes.html",
        "title" : "Change Log",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "Journal des modifications"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      },
      {
        "nameUrl" : "translationinfo.html",
        "title" : "About the Translation",
        "_title" : {
          "extension" : [{
            "extension" : [{
              "url" : "lang",
              "valueCode" : "fr"
            },
            {
              "url" : "content",
              "valueString" : "À propos de la traduction"
            }],
            "url" : "http://hl7.org/fhir/StructureDefinition/translation"
          }]
        },
        "generation" : "markdown"
      }]
    },
    "parameter" : [{
      "code" : "path-resource",
      "value" : "input/capabilities"
    },
    {
      "code" : "path-resource",
      "value" : "input/examples"
    },
    {
      "code" : "path-resource",
      "value" : "input/extensions"
    },
    {
      "code" : "path-resource",
      "value" : "input/models"
    },
    {
      "code" : "path-resource",
      "value" : "input/operations"
    },
    {
      "code" : "path-resource",
      "value" : "input/profiles"
    },
    {
      "code" : "path-resource",
      "value" : "input/resources"
    },
    {
      "code" : "path-resource",
      "value" : "input/vocabulary"
    },
    {
      "code" : "path-resource",
      "value" : "input/maps"
    },
    {
      "code" : "path-resource",
      "value" : "input/testing"
    },
    {
      "code" : "path-resource",
      "value" : "input/history"
    },
    {
      "code" : "path-resource",
      "value" : "fsh-generated/resources"
    },
    {
      "code" : "path-pages",
      "value" : "template/config"
    },
    {
      "code" : "path-pages",
      "value" : "input/assets"
    },
    {
      "code" : "path-pages",
      "value" : "input/images"
    },
    {
      "code" : "path-tx-cache",
      "value" : "input-cache/txcache"
    }]
  }
}

```
