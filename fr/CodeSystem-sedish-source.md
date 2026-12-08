# Source des dossiers SEDISH - SEDISH Roaming Care Implementation Guide v0.1.0

## CodeSystem: Source des dossiers SEDISH 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* Cette terminologie de référence (CodeSystem) n'est pas utilisée ici; elle peut être utilisée ailleurs (par exemple spécifications et/ou implémentations qui utilisent ce contenu)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "sedish-source",
  "url" : "http://sedish-haiti.org/fhir/source",
  "version" : "0.1.0",
  "name" : "SourceTagCodeSystem",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SourceTagCodeSystem"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH record source",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Source des enregistrements SEDISH"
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
  "description" : "Tags the consolidated pipeline adds to every resource it sends, so its records can be found again (for example by reconciliation, which retracts what the source no longer produces).",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Étiquettes que le pipeline consolidé ajoute à chaque ressource qu'il envoie, afin que ses enregistrements puissent être retrouvés (par exemple par la réconciliation, qui retire ce que la source ne produit plus)."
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
  "count" : 1,
  "concept" : [{
    "code" : "consolidated-pipeline",
    "display" : "Consolidated pipeline",
    "definition" : "Written by the consolidated pipeline from the Consolidé database.",
    "_definition" : {
      "extension" : [{
        "extension" : [{
          "url" : "lang",
          "valueCode" : "fr"
        },
        {
          "url" : "content",
          "valueString" : "Écrit par le pipeline consolidé à partir de la base de données Consolidé."
        }],
        "url" : "http://hl7.org/fhir/StructureDefinition/translation"
      }]
    },
    "designation" : [{
      "language" : "fr",
      "value" : "Pipeline consolidé"
    }]
  }]
}

```
