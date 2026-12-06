# Marie Exemple à Site A, telle que le DME l'envoie - SEDISH Roaming Care Implementation Guide v0.1.0

## Exemple Patient: Marie Exemple à Site A, telle que le DME l'envoie

-------

**French**

-------

Marie Exemple (official) Female, Date de Naissance :1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))

-------

| | | | |
| :--- | :--- | :--- | :--- |
| Actif : | true | Décédé : | false |
| Autres identifiants : | * SEDISH Source Key/00001-1234 (utilisation : official)
* iSantePlus ID/1012R (utilisation : official)
* Biometrics National Reference Code/FP-000418273 (utilisation : usual)
 | | |
| Coordonnées | * [+509 3700 0000](tel:+50937000000)
* Port-au-Prince Ouest Haïti (home)
 | | |
| mother: | * Josette
 | | |
| [Patient Mother's Maiden Name](http://hl7.org/fhir/extensions/5.4.1/StructureDefinition-patient-mothersMaidenName.html) | Josette | | |



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "93f54453-8b22-4fb9-af60-ac887fead6fb",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/patient-mothersMaidenName",
    "valueString" : "Josette"
  }],
  "identifier" : [{
    "use" : "official",
    "type" : {
      "text" : "SEDISH Source Key"
    },
    "system" : "http://sedish-haiti.org/fhir/source-key",
    "value" : "00001-1234"
  },
  {
    "use" : "official",
    "type" : {
      "coding" : [{
        "code" : "05a29f94-c0ed-11e2-94be-8c13b969e334"
      }],
      "text" : "iSantePlus ID"
    },
    "system" : "http://isanteplus.org/openmrs/fhir2/3-isanteplus-id",
    "value" : "1012R"
  },
  {
    "use" : "usual",
    "type" : {
      "coding" : [{
        "code" : "9fb4533d-4fd5-4276-875b-2ab41597f5dd"
      }],
      "text" : "Code National"
    },
    "system" : "http://isanteplus.org/openmrs/fhir2/5-code-national",
    "value" : "EM0314A"
  },
  {
    "use" : "usual",
    "type" : {
      "coding" : [{
        "code" : "5a597bcc-26ad-11e8-b467-0ed5f89f718b"
      }],
      "text" : "Biometrics National Reference Code"
    },
    "system" : "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code",
    "value" : "FP-000418273"
  }],
  "active" : true,
  "name" : [{
    "use" : "official",
    "family" : "Exemple",
    "given" : ["Marie"]
  }],
  "telecom" : [{
    "system" : "phone",
    "value" : "+509 3700 0000",
    "use" : "mobile"
  }],
  "gender" : "female",
  "birthDate" : "1990-03-14",
  "deceasedBoolean" : false,
  "address" : [{
    "extension" : [{
      "extension" : [{
        "url" : "http://fhir.openmrs.org/ext/address#address1",
        "valueString" : "Bas Peu de Chose"
      },
      {
        "url" : "http://fhir.openmrs.org/ext/address#address3",
        "valueString" : "1ère Section Turgeau"
      }],
      "url" : "http://fhir.openmrs.org/ext/address"
    }],
    "use" : "home",
    "city" : "Port-au-Prince",
    "state" : "Ouest",
    "country" : "Haïti"
  }],
  "contact" : [{
    "relationship" : [{
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v3-RoleCode",
        "code" : "MTH"
      }]
    }],
    "name" : {
      "text" : "Josette"
    }
  }]
}

```
