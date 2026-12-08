# OpenCR client id tag - SEDISH Roaming Care Implementation Guide v0.1.0

## CodeSystem: OpenCR client id tag 

This Code system is referenced in the definition of the following value sets:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Description of the above table(s)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "opencr-clientid",
  "url" : "http://openclientregistry.org/fhir/clientid",
  "version" : "0.1.0",
  "name" : "ClientIdTagCodeSystem",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "ClientIdTagCodeSystem"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "OpenCR client id tag",
  "_title" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Étiquette d'identifiant client OpenCR"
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
  "description" : "Tag OpenCR adds to a source record naming the OpenHIM client that wrote it (for example `isanteplus-00001`, or the pipeline's client). The FHIR router reads it to tell an EMR-written record from one the pipeline owns. Its URI is `systems.CRBaseURI` + `/clientid`.",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "Étiquette qu'OpenCR ajoute à un dossier source pour nommer le client OpenHIM qui l'a écrit (par exemple `isanteplus-00001`, ou le client du pipeline). Le routeur FHIR la lit pour distinguer un dossier écrit par un DME d'un dossier qui appartient au pipeline. Son URI est `systems.CRBaseURI` + `/clientid`."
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
  "content" : "not-present"
}

```
