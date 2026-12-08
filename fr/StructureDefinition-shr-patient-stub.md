# Patient stub du SHR - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: Patient stub du SHR 

**Utilisations:**

* Référence ce Profil: [SEDISH AllergyIntolerance](StructureDefinition-sedish-allergyintolerance.md), [SEDISH Condition](StructureDefinition-sedish-condition.md), [SEDISH Encounter](StructureDefinition-sedish-encounter.md), [SEDISH Immunization](StructureDefinition-sedish-immunization.md)... Show 4 more, [SEDISH MedicationRequest](StructureDefinition-sedish-medicationrequest.md), [SEDISH MedicationStatement](StructureDefinition-sedish-medicationstatement.md), [SEDISH Observation](StructureDefinition-sedish-observation.md) and [SEDISH Visit](StructureDefinition-sedish-visit.md)
* CapabilityStatements utilisant ce Profil: [Shared Health Record](CapabilityStatement-SharedHealthRecord.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-shr-patient-stub.json)

### Vues formelles du contenu du profil

 [Description des profils, des différentiels, des instantanés et de leurs représentations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

*  [Tableau des éléments clés](#tabs-key) 
*  [Tableau différentiel (differential)](#tabs-diff) 
*  [Tableau récapitulatif (snapshot)](#tabs-snap) 
*  [Statistiques/Références](#tabs-summ) 
*  [Tous](#tabs-all) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Patient](http://hl7.org/fhir/R4/patient.html) 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Patient](http://hl7.org/fhir/R4/patient.html) 

 **Vue des éléments clés** 

#### Bindings terminologiques

#### Contraintes

 **Vue différentielle** 

Cette structure est dérivée de [Patient](http://hl7.org/fhir/R4/patient.html) 

 **Vue d'ensembleView** 

#### Bindings terminologiques

#### Contraintes

Cette structure est dérivée de [Patient](http://hl7.org/fhir/R4/patient.html) 

 

Autres représentations du profil : [CSV](../StructureDefinition-shr-patient-stub.csv), [Excel](../StructureDefinition-shr-patient-stub.xlsx), [Schematron](../StructureDefinition-shr-patient-stub.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "shr-patient-stub",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/shr-patient-stub",
  "version" : "0.1.0",
  "name" : "SHRPatientStub",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SHRPatientStub"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SHR Patient stub",
  "_title" : {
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
  "status" : "draft",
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
  "description" : "What the Shared Health Record stores for a patient. The SHR mediator runs with `mpiLinkOnly: true`: on every\nincoming bundle it looks each Patient up in OpenCR identifier by identifier, in the order sent, and stops at the\nfirst identifier that finds a golden record (which can be another person's when that identifier is not unique;\nsee Known Issues). It adds a `refer` link to that golden record, and strips everything else, so no demographics are stored in the SHR. In the same transaction it adds a\nstub for the golden record itself, tagged with the OpenCR golden-record code and no tag system.\n\nClinical resources keep referring to the site-local `Patient/{id}`. Golden-record grouping happens only when the\nsummary is read.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Ce que le Shared Health Record stocke pour un patient. Le médiateur SHR fonctionne avec `mpiLinkOnly: true` : pour chaque\nbundle entrant, il recherche chaque Patient dans OpenCR identifiant par identifiant, dans l'ordre d'envoi, et s'arrête au\npremier identifiant qui trouve un dossier maître (qui peut être celui d'une autre personne lorsque cet identifiant n'est pas unique ;\nvoir Problèmes connus). Il ajoute un lien `refer` vers ce dossier maître et supprime tout le reste, si bien qu'aucune donnée démographique n'est stockée dans le SHR. Dans la même transaction, il ajoute une\nstub pour le dossier maître lui-même, étiquetée avec le code de dossier maître d'OpenCR et sans système d'étiquette.\n\nLes ressources cliniques continuent de faire référence au `Patient/{id}` local au site. Le regroupement par dossier maître n'a lieu qu'à la\nlecture du résumé."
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
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "cda",
    "uri" : "http://hl7.org/v3/cda",
    "name" : "CDA (R2)"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  },
  {
    "identity" : "loinc",
    "uri" : "http://loinc.org",
    "name" : "LOINC code for the element"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Patient",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Patient",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Patient",
      "path" : "Patient"
    },
    {
      "id" : "Patient.id",
      "path" : "Patient.id",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Patient.meta",
      "path" : "Patient.meta",
      "mustSupport" : true
    },
    {
      "id" : "Patient.extension",
      "path" : "Patient.extension",
      "comment" : "Stripped by the SHR (mpiLinkOnly), so never stored.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Supprimé par le SHR (mpiLinkOnly), donc jamais stocké."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.identifier",
      "path" : "Patient.identifier",
      "mustSupport" : true
    },
    {
      "id" : "Patient.active",
      "path" : "Patient.active",
      "min" : 1,
      "patternBoolean" : true,
      "mustSupport" : true
    },
    {
      "id" : "Patient.name",
      "path" : "Patient.name",
      "comment" : "Stripped by the SHR (mpiLinkOnly), so never stored.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Supprimé par le SHR (mpiLinkOnly), donc jamais stocké."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.telecom",
      "path" : "Patient.telecom",
      "comment" : "Stripped by the SHR (mpiLinkOnly), so never stored.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Supprimé par le SHR (mpiLinkOnly), donc jamais stocké."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.gender",
      "path" : "Patient.gender",
      "comment" : "Stripped by the SHR (mpiLinkOnly), so never stored.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Supprimé par le SHR (mpiLinkOnly), donc jamais stocké."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.birthDate",
      "path" : "Patient.birthDate",
      "comment" : "Stripped by the SHR (mpiLinkOnly), so never stored.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Supprimé par le SHR (mpiLinkOnly), donc jamais stocké."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.deceased[x]",
      "path" : "Patient.deceased[x]",
      "comment" : "Stripped by the SHR (mpiLinkOnly), so never stored.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Supprimé par le SHR (mpiLinkOnly), donc jamais stocké."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.address",
      "path" : "Patient.address",
      "comment" : "Stripped by the SHR (mpiLinkOnly), so never stored.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Supprimé par le SHR (mpiLinkOnly), donc jamais stocké."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.contact",
      "path" : "Patient.contact",
      "comment" : "Stripped by the SHR (mpiLinkOnly), so never stored.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Supprimé par le SHR (mpiLinkOnly), donc jamais stocké."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.link",
      "path" : "Patient.link",
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Patient.link.other",
      "path" : "Patient.link.other",
      "short" : "Patient/{golden record id (CRUID)}",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Patient/{id du dossier maître (CRUID)}"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "type" : [{
        "extension" : [{
          "url" : "http://hl7.org/fhir/StructureDefinition/structuredefinition-hierarchy",
          "valueBoolean" : false
        }],
        "code" : "Reference",
        "targetProfile" : ["http://hl7.org/fhir/StructureDefinition/Patient"]
      }]
    },
    {
      "id" : "Patient.link.type",
      "path" : "Patient.link.type",
      "patternCode" : "refer"
    }]
  }
}

```
