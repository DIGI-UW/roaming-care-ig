# Codes de site MSPP - SEDISH Roaming Care Implementation Guide v0.1.0

## CodeSystem: Codes de site MSPP 

Ce système de codes est référencé dans la définition des ensembles de valeurs suivants :

* Cette terminologie de référence (CodeSystem) n'est pas utilisée ici; elle peut être utilisée ailleurs (par exemple spécifications et/ou implémentations qui utilisent ce contenu)

-------

 [Description du (des) tableau(x) ci-dessus](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "mspp-site",
  "url" : "http://sedish-haiti.org/fhir/mspp-site",
  "version" : "0.1.0",
  "name" : "MsppSiteCodeSystem",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "MsppSiteCodeSystem"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "MSPP site codes",
  "_title" : {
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
  "description" : "MSPP (Ministère de la Santé Publique et de la Population) facility codes, used as the `meta.tag` that says which site recorded a resource, as the prefix of the source key, and (with an `id-` prefix when all digits) as the Location id. The codes listed are placeholders for this guide's examples; the code system holds every MSPP facility code.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "HT",
      "display" : "Haiti"
    }]
  }],
  "caseSensitive" : true,
  "content" : "fragment",
  "concept" : [{
    "code" : "00002",
    "display" : "Site B",
    "designation" : [{
      "language" : "fr",
      "value" : "Site B"
    }]
  },
  {
    "code" : "00001",
    "display" : "Site A",
    "designation" : [{
      "language" : "fr",
      "value" : "Site A"
    }]
  },
  {
    "code" : "00003",
    "display" : "Site C",
    "designation" : [{
      "language" : "fr",
      "value" : "Site C"
    }]
  }]
}

```
