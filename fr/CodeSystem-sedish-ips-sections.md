# Sections locales IPS de SEDISH - SEDISH Roaming Care Implementation Guide v0.1.0

## CodeSystem: Sections locales IPS de SEDISH 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* Cette terminologie de référence (CodeSystem) n'est pas utilisée ici; elle peut être utilisée ailleurs (par exemple spécifications et/ou implémentations qui utilisent ce contenu)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "sedish-ips-sections",
  "url" : "http://openhie.org/sedish/CodeSystem/ips-sections",
  "version" : "0.1.0",
  "name" : "IpsSectionsCodeSystem",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "IpsSectionsCodeSystem"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH IPS local sections",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Sections IPS locales de SEDISH"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "status" : "active",
  "experimental" : false,
  "date" : "2026-12-06T12:55:03+00:00",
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
  "description" : "Section codes the SHR uses in the consolidated patient summary where it has no LOINC section code.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Codes de section que le SHR utilise dans le résumé du patient consolidé lorsqu'il n'existe pas de code de section LOINC."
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
  "count" : 3,
  "concept" : [{
    "code" : "patient-records",
    "display" : "Patient Records",
    "designation" : [{
      "language" : "fr",
      "value" : "Dossiers du patient"
    }]
  },
  {
    "code" : "service-requests",
    "display" : "Service Requests",
    "designation" : [{
      "language" : "fr",
      "value" : "Demandes de service"
    }]
  },
  {
    "code" : "observations",
    "display" : "Observations",
    "designation" : [{
      "language" : "fr",
      "value" : "Observations"
    }]
  }]
}

```
