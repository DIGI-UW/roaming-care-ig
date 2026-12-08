# Étiquette de rencontre OpenMRS - SEDISH Roaming Care Implementation Guide v0.1.0

## CodeSystem: Étiquette de rencontre OpenMRS 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* Cette terminologie de référence (CodeSystem) n'est pas utilisée ici; elle peut être utilisée ailleurs (par exemple spécifications et/ou implémentations qui utilisent ce contenu)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "openmrs-encounter-tag",
  "url" : "http://fhir.openmrs.org/ext/encounter-tag",
  "version" : "0.1.0",
  "name" : "OpenMRSEncounterTagCodeSystem",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "OpenMRSEncounterTagCodeSystem"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "OpenMRS encounter tag",
  "_title" : {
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
  "status" : "active",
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
  "description" : "The tag OpenMRS fhir2 puts on an Encounter to tell an OpenMRS encounter from an OpenMRS visit, both of which it maps to FHIR Encounter. The pipeline copies it.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "L'étiquette qu'OpenMRS fhir2 place sur une Encounter pour distinguer une rencontre OpenMRS d'une visite OpenMRS, qu'il convertit toutes deux en Encounter FHIR. Le pipeline la recopie."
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
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 2,
  "concept" : [{
    "code" : "encounter",
    "display" : "Encounter",
    "definition" : "An OpenMRS encounter.",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "Une rencontre OpenMRS."
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "designation" : [{
      "language" : "fr",
      "value" : "Rencontre"
    }]
  },
  {
    "code" : "visit",
    "display" : "Visit",
    "definition" : "An OpenMRS visit. Encounters point to it through Encounter.partOf.",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "Une visite OpenMRS. Les rencontres y renvoient par Encounter.partOf."
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "designation" : [{
      "language" : "fr",
      "value" : "Visite"
    }]
  }]
}

```
