# SEDISH Patient - SEDISH Roaming Care Implementation Guide v0.1.0

## Profil de ressource: SEDISH Patient 

**Utilisations:**

* Dérivé de ce Profil: [SEDISH Patient (consolidated pipeline)](StructureDefinition-sedish-patient-consolidated.md) and [SEDISH Patient (EMR real-time feed)](StructureDefinition-sedish-patient-emr.md)
* Référence ce Profil: [SEDISH AllergyIntolerance](StructureDefinition-sedish-allergyintolerance.md), [SEDISH Condition](StructureDefinition-sedish-condition.md), [SEDISH Encounter](StructureDefinition-sedish-encounter.md), [SEDISH Immunization](StructureDefinition-sedish-immunization.md)... Show 4 more, [SEDISH MedicationRequest](StructureDefinition-sedish-medicationrequest.md), [SEDISH MedicationStatement](StructureDefinition-sedish-medicationstatement.md), [SEDISH Observation](StructureDefinition-sedish-observation.md) and [SEDISH Visit](StructureDefinition-sedish-visit.md)
* CapabilityStatements utilisant ce Profil: [OpenCR as SEDISH uses it](CapabilityStatement-OpenCRviaOpenHIM.md)

Vous pouvez également vérifier [les usages dans le FHIR IG Statistics](https://packages2.fhir.org/xig/resource/org.sedish-haiti.roamingcare|current/StructureDefinition/StructureDefinition-sedish-patient.json)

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

 

Autres représentations du profil : [CSV](../StructureDefinition-sedish-patient.csv), [Excel](../StructureDefinition-sedish-patient.xlsx), [Schematron](../StructureDefinition-sedish-patient.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "sedish-patient",
  "url" : "https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient",
  "version" : "0.1.0",
  "name" : "SEDISHPatient",
  "_name" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueString" : "SEDISHPatient"
      }],
      "url" : "http://hl7.org/fhir/StructureDefinition/translation"
    }]
  },
  "title" : "SEDISH Patient",
  "_title" : {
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
  "description" : "A site-local patient record as SEDISH exchanges it: one OpenMRS patient at one iSantePlus site. Both feeds\nsend this shape to OpenCR, the EMR in real time (SEDISH Patient (EMR real-time feed)) and the consolidated\npipeline on a schedule (SEDISH Patient (consolidated pipeline)). It is never the golden record.\n\n`Patient.id` is the OpenMRS person uuid. The consolidated database keeps the EMR's uuid, so both feeds PUT\nthe same `Patient/{id}`, and the source key makes them one OpenCR source record.\n\nThe elements marked must-support are what OpenCR's decision rules read: the biometric national code (rule 1),\nofficial given and family name, gender and birth date (rules 2 and 5), the mother's name in\n`contact.name.text` (rule 3) and the phone in `telecom` (rule 4).",
  "_description" : {
    "extension" : [{
      "extension" : [{
        "url" : "lang",
        "valueCode" : "fr"
      },
      {
        "url" : "content",
        "valueMarkdown" : "Un dossier patient local au site tel que SEDISH l'échange : un patient OpenMRS sur un site iSantePlus. Les deux flux\nenvoient cette forme à OpenCR, le DME en temps réel (SEDISH Patient (flux DME en temps réel)) et le pipeline consolidé\nselon un calendrier (SEDISH Patient (pipeline consolidé)). Ce n'est jamais le dossier maître (golden record).\n\n`Patient.id` est l'uuid de la personne OpenMRS. La base de données consolidée conserve l'uuid du DME : les deux flux font donc un PUT\nsur le même `Patient/{id}`, et la clé source en fait un seul dossier source OpenCR.\n\nLes éléments marqués must support (prise en charge obligatoire) sont ceux que lisent les règles de décision d'OpenCR : le code national biométrique (règle 1),\nle prénom et le nom de famille officiels, le sexe et la date de naissance (règles 2 et 5), le nom de la mère dans\n`contact.name.text` (règle 3) et le téléphone dans `telecom` (règle 4)."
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
      "id" : "Patient.id",
      "path" : "Patient.id",
      "short" : "OpenMRS person uuid at the recording site",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "uuid de la personne OpenMRS sur le site d'enregistrement"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Patient.extension",
      "path" : "Patient.extension",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "url"
        }],
        "ordered" : false,
        "rules" : "open"
      }
    },
    {
      "id" : "Patient.extension:mothersMaidenName",
      "path" : "Patient.extension",
      "sliceName" : "mothersMaidenName",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org/fhir/StructureDefinition/patient-mothersMaidenName|5.4.1"]
      }],
      "mustSupport" : true
    },
    {
      "id" : "Patient.extension:birthPlace",
      "path" : "Patient.extension",
      "sliceName" : "birthPlace",
      "min" : 0,
      "max" : "1",
      "type" : [{
        "code" : "Extension",
        "profile" : ["http://hl7.org/fhir/StructureDefinition/patient-birthPlace|5.4.1"]
      }]
    },
    {
      "id" : "Patient.identifier",
      "path" : "Patient.identifier",
      "slicing" : {
        "discriminator" : [{
          "type" : "value",
          "path" : "system"
        }],
        "description" : "Slice by identifier system. The EMR sends at most one identifier per system; the pipeline can send more than one when a patient has several of one type.",
        "rules" : "open"
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier.extension",
      "path" : "Patient.identifier.extension",
      "comment" : "Both feeds may add the OpenMRS extension `http://fhir.openmrs.org/ext/patient/identifier#location` (valueReference to the Location the identifier was issued at): the EMR's own Location uuid, or `Location/id-{MSPP code}` from the pipeline.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les deux flux peuvent ajouter l'extension OpenMRS `http://fhir.openmrs.org/ext/patient/identifier#location` (valueReference vers la Location où l'identifiant a été attribué) : l'uuid de la Location propre au DME, ou `Location/id-{MSPP code}` venant du pipeline."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.identifier.system",
      "path" : "Patient.identifier.system",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier.value",
      "path" : "Patient.identifier.value",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:sourceKey",
      "path" : "Patient.identifier",
      "sliceName" : "sourceKey",
      "short" : "Which site-local record this is; OpenCR internalid",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Identifie le dossier local ; internalid OpenCR"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "max" : "1",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:sourceKey.use",
      "path" : "Patient.identifier.use",
      "patternCode" : "official"
    },
    {
      "id" : "Patient.identifier:sourceKey.type.text",
      "path" : "Patient.identifier.type.text",
      "patternString" : "SEDISH Source Key"
    },
    {
      "id" : "Patient.identifier:sourceKey.system",
      "path" : "Patient.identifier.system",
      "fixedUri" : "http://sedish-haiti.org/fhir/source-key"
    },
    {
      "id" : "Patient.identifier:sourceKey.value",
      "path" : "Patient.identifier.value",
      "short" : "{MSPP site code}-{OpenMRS patient_id}, e.g. 00001-1234",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "{code de site MSPP}-{patient_id OpenMRS}, p. ex. 00001-1234"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.identifier:isantePlusId",
      "path" : "Patient.identifier",
      "sliceName" : "isantePlusId",
      "short" : "iSantePlus ID (issued per site, not unique nationally)",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "iSantePlus ID (attribué par site, non unique au niveau national)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 0,
      "max" : "*",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:isantePlusId.system",
      "path" : "Patient.identifier.system",
      "fixedUri" : "http://isanteplus.org/openmrs/fhir2/3-isanteplus-id"
    },
    {
      "id" : "Patient.identifier:codeNational",
      "path" : "Patient.identifier",
      "sliceName" : "codeNational",
      "short" : "Code National (generated locally at each site)",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Code National (généré localement sur chaque site)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 0,
      "max" : "*",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:codeNational.system",
      "path" : "Patient.identifier.system",
      "fixedUri" : "http://isanteplus.org/openmrs/fhir2/5-code-national"
    },
    {
      "id" : "Patient.identifier:codeST",
      "path" : "Patient.identifier",
      "sliceName" : "codeST",
      "min" : 0,
      "max" : "*",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:codeST.system",
      "path" : "Patient.identifier.system",
      "fixedUri" : "http://isanteplus.org/openmrs/fhir2/6-code-st"
    },
    {
      "id" : "Patient.identifier:codePC",
      "path" : "Patient.identifier",
      "sliceName" : "codePC",
      "min" : 0,
      "max" : "*"
    },
    {
      "id" : "Patient.identifier:codePC.system",
      "path" : "Patient.identifier.system",
      "fixedUri" : "http://isanteplus.org/openmrs/fhir2/9-code-pc"
    },
    {
      "id" : "Patient.identifier:biometricNational",
      "path" : "Patient.identifier",
      "sliceName" : "biometricNational",
      "short" : "National fingerprint id (fpnid); OpenCR rule 1 links on it alone",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Identifiant national d'empreinte digitale (fpnid) ; la règle 1 d'OpenCR lie les dossiers sur cette seule valeur"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 0,
      "max" : "*",
      "mustSupport" : true
    },
    {
      "id" : "Patient.identifier:biometricNational.system",
      "path" : "Patient.identifier.system",
      "fixedUri" : "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code"
    },
    {
      "id" : "Patient.active",
      "path" : "Patient.active",
      "mustSupport" : true
    },
    {
      "id" : "Patient.name",
      "path" : "Patient.name",
      "comment" : "OpenCR rules read `name.where(use='official')`: the preferred (EMR: first) name is sent with use = official.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les règles d'OpenCR lisent `name.where(use='official')` : le nom préféré (DME : le premier) est envoyé avec use = official."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Patient.name.use",
      "path" : "Patient.name.use",
      "mustSupport" : true
    },
    {
      "id" : "Patient.name.family",
      "path" : "Patient.name.family",
      "mustSupport" : true
    },
    {
      "id" : "Patient.name.given",
      "path" : "Patient.name.given",
      "mustSupport" : true
    },
    {
      "id" : "Patient.telecom",
      "path" : "Patient.telecom",
      "comment" : "The phone from the person attribute named by `mpi-client.reg.patientTelephoneNumber` (EMR) or `PHONE_ATTRIBUTE_NAME` (pipeline), default `Telephone Number`, sent as system = phone, use = mobile. OpenCR rule 4 reads `telecom.where(system='phone').value`.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Le téléphone provenant de l'attribut de personne désigné par `mpi-client.reg.patientTelephoneNumber` (DME) ou `PHONE_ATTRIBUTE_NAME` (pipeline), par défaut `Telephone Number`, envoyé avec system = phone, use = mobile. La règle 4 d'OpenCR lit `telecom.where(system='phone').value`."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Patient.gender",
      "path" : "Patient.gender",
      "min" : 1,
      "mustSupport" : true
    },
    {
      "id" : "Patient.birthDate",
      "path" : "Patient.birthDate",
      "comment" : "Year only (pipeline) or year or year-month (EMR, by age) when the birth date is estimated.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Année seule (pipeline), ou année ou année-mois (DME, d'après l'âge) lorsque la date de naissance est estimée."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Patient.deceased[x]",
      "path" : "Patient.deceased[x]",
      "mustSupport" : true
    },
    {
      "id" : "Patient.address",
      "path" : "Patient.address",
      "mustSupport" : true
    },
    {
      "id" : "Patient.address.extension",
      "path" : "Patient.address.extension",
      "comment" : "The Haitian levels below the commune travel in the OpenMRS extension `http://fhir.openmrs.org/ext/address`, with sub-extensions `http://fhir.openmrs.org/ext/address#address1` (localité), `#address2` (adresse) and `#address3` (section communale), each a valueString.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les niveaux haïtiens inférieurs à la commune sont transmis dans l'extension OpenMRS `http://fhir.openmrs.org/ext/address`, avec les sous-extensions `http://fhir.openmrs.org/ext/address#address1` (localité), `#address2` (adresse) et `#address3` (section communale), chacune de type valueString."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.address.city",
      "path" : "Patient.address.city",
      "short" : "Commune",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Commune"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.address.state",
      "path" : "Patient.address.state",
      "short" : "Département",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Département"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.address.country",
      "path" : "Patient.address.country",
      "short" : "Pays, free text (e.g. Haïti)",
      "_short" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Pays, texte libre (p. ex. Haïti)"
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    },
    {
      "id" : "Patient.contact",
      "path" : "Patient.contact",
      "comment" : "The mother is sent as a contact with relationship v3-RoleCode#MTH and only `name.text`, because OpenCR rule 3 reads `contact.name.text` and OpenCR's FHIRPath cannot evaluate extensions. The EMR also sends registration contacts (emergency, primary and secondary medical disclosure) as further contacts.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "La mère est envoyée comme contact avec la relation v3-RoleCode#MTH et seulement `name.text`, car la règle 3 d'OpenCR lit `contact.name.text` et le FHIRPath d'OpenCR ne sait pas évaluer les extensions. Le DME envoie aussi les contacts de l'enregistrement (urgence, divulgation médicale principale et secondaire) comme contacts supplémentaires."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      },
      "mustSupport" : true
    },
    {
      "id" : "Patient.contact.name.text",
      "path" : "Patient.contact.name.text",
      "mustSupport" : true
    },
    {
      "id" : "Patient.link",
      "path" : "Patient.link",
      "comment" : "Senders never set links. OpenCR adds them on the records it returns.",
      "_comment" : {
        "extension" : [{
          "extension" : [{
            "url" : "lang",
            "valueCode" : "fr"
          },
          {
            "url" : "content",
            "valueString" : "Les émetteurs ne définissent jamais de liens. OpenCR les ajoute aux dossiers qu'il renvoie."
          }],
          "url" : "http://hl7.org/fhir/StructureDefinition/translation"
        }]
      }
    }]
  }
}

```
