# Site A - SEDISH Roaming Care Implementation Guide v0.1.0

## Example Location: Site A

-------

**English**

-------

Site A

-------

| | |
| :--- | :--- |
| Status: | Active |
| Address: | Port-au-Prince Ouest |



## Resource Content

```json
{
  "resourceType" : "Location",
  "id" : "id-00001",
  "status" : "active",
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
  "address" : {
    "city" : "Port-au-Prince",
    "state" : "Ouest"
  }
}

```
