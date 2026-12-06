# Bundle du pipeline pour Marie Exemple à Site A - SEDISH Roaming Care Implementation Guide v0.1.0

## Exemple Bundle: Bundle du pipeline pour Marie Exemple à Site A



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "consolidated-bundle-site-a",
  "type" : "transaction",
  "entry" : [{
    "fullUrl" : "https://openhimcore.example.org/consolidated/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "93f54453-8b22-4fb9-af60-ac887fead6fb",
      "meta" : {
        "tag" : [{
          "system" : "http://sedish-haiti.org/fhir/mspp-site",
          "code" : "00001",
          "display" : "Site A"
        },
        {
          "system" : "http://sedish-haiti.org/fhir/source",
          "code" : "consolidated-pipeline"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Patient_93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient 93f54453-8b22-4fb9-af60-ac887fead6fb</b></p><a name=\"93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><a name=\"hc93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tags: <a href=\"CodeSystem-mspp-site.html\">Site A (Details: MSPP site codes code 00001 = 'Site A')</a>, <a href=\"CodeSystem-sedish-source.html\">Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Marie Exemple(official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known status of Patient\">Deceased:</td><td colspan=\"3\">false</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Other Ids (see the one above)\">Other Ids:</td><td colspan=\"3\"><ul><li>SEDISH Source Key/00001-1234 (use: official)</li><li>iSantePlus ID/1012R (use: official)</li><li>National FP ID/FP-000418273 (use: official)</li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Ways to contact the Patient\">Contact Detail</td><td colspan=\"3\"><ul><li><a href=\"tel:+50937000000\">+509 3700 0000</a></li><li>Port-au-Prince Ouest Haïti (home)</li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Nominated Contact: mother\">mother:</td><td colspan=\"3\"><ul><li>Josette</li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Mother's maiden (unmarried) name, commonly collected to help verify patient identity.\"><a href=\"http://hl7.org/fhir/extensions/5.4.1/StructureDefinition-patient-mothersMaidenName.html\">Patient Mother's Maiden Name</a></td><td colspan=\"3\">Josette</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The registered place of birth of the patient. A sytem may use the address.text if they don't store the birthPlace address in discrete elements.\"><a href=\"http://hl7.org/fhir/extensions/5.4.1/StructureDefinition-patient-birthPlace.html\">Patient Birth Place</a></td><td colspan=\"3\">Jacmel Sud-Est </td></tr></table></div></div>"
      },
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/patient-mothersMaidenName",
        "valueString" : "Josette"
      },
      {
        "url" : "http://hl7.org/fhir/StructureDefinition/patient-birthPlace",
        "valueAddress" : {
          "city" : "Jacmel",
          "state" : "Sud-Est"
        }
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
        "extension" : [{
          "url" : "http://fhir.openmrs.org/ext/patient/identifier#location",
          "valueReference" : {
            "reference" : "Location/id-00001",
            "display" : "Site A"
          }
        }],
        "use" : "official",
        "type" : {
          "text" : "iSantePlus ID"
        },
        "system" : "http://isanteplus.org/openmrs/fhir2/3-isanteplus-id",
        "value" : "1012R"
      },
      {
        "use" : "usual",
        "type" : {
          "text" : "Code National"
        },
        "system" : "http://isanteplus.org/openmrs/fhir2/5-code-national",
        "value" : "EM0314A"
      },
      {
        "use" : "official",
        "type" : {
          "text" : "National FP ID"
        },
        "system" : "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code",
        "value" : "FP-000418273"
      }],
      "active" : true,
      "name" : [{
        "use" : "official",
        "text" : "Marie Exemple",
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
    },
    "request" : {
      "method" : "PUT",
      "url" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
    }
  },
  {
    "fullUrl" : "https://openhimcore.example.org/consolidated/fhir/Encounter/084c3a13-8572-45ad-8f95-88c409059687",
    "resource" : {
      "resourceType" : "Encounter",
      "id" : "084c3a13-8572-45ad-8f95-88c409059687",
      "meta" : {
        "tag" : [{
          "system" : "http://sedish-haiti.org/fhir/mspp-site",
          "code" : "00001"
        },
        {
          "system" : "http://fhir.openmrs.org/ext/encounter-tag",
          "code" : "encounter",
          "display" : "Encounter"
        },
        {
          "system" : "http://sedish-haiti.org/fhir/source",
          "code" : "consolidated-pipeline"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Encounter_084c3a13-8572-45ad-8f95-88c409059687\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Encounter 084c3a13-8572-45ad-8f95-88c409059687</b></p><a name=\"084c3a13-8572-45ad-8f95-88c409059687\"> </a><a name=\"hc084c3a13-8572-45ad-8f95-88c409059687\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tags: <a href=\"CodeSystem-mspp-site.html\">Site A (Details: MSPP site codes code 00001 = 'Site A')</a>, <a href=\"CodeSystem-openmrs-encounter-tag.html\">Encounter (Details: OpenMRS encounter tag code encounter = 'Encounter')</a>, <a href=\"CodeSystem-sedish-source.html\">Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')</a></p></div><p><b>status</b>: Finished</p><p><b>class</b>: <a href=\"http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-AMB\">ActCode: AMB</a> (ambulatory)</p><p><b>type</b>: <span title=\"Codes:\">Saisie Première visite adulte</span></p><p><b>subject</b>: <a href=\"Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.html\">Marie Exemple (official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))</a></p><p><b>period</b>: 2026-11-20 10:15:00-0500 --&gt; (ongoing)</p><h3>Locations</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Location</b></td></tr><tr><td style=\"display: none\">*</td><td><a href=\"Location-id-00001.html\">Site A</a></td></tr></table><p><b>partOf</b>: <a href=\"Encounter-026fd525-f798-4521-8ba1-15bc25699b77.html\">Encounter: status = finished; class = ambulatory (ActCode#AMB); period = 2026-11-20 09:40:00-0500 --&gt; 2026-11-20 12:05:00-0500</a></p></div></div>"
      },
      "status" : "finished",
      "class" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "AMB"
      },
      "type" : [{
        "coding" : [{
          "code" : "204ad066-c5c2-4229-9a62-644bc5617ca2",
          "display" : "Saisie Première visite adulte"
        }],
        "text" : "Saisie Première visite adulte"
      }],
      "subject" : {
        "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
        "type" : "Patient"
      },
      "period" : {
        "start" : "2026-11-20T10:15:00-05:00"
      },
      "location" : [{
        "location" : {
          "reference" : "Location/id-00001",
          "type" : "Location",
          "display" : "Site A"
        }
      }],
      "partOf" : {
        "reference" : "Encounter/026fd525-f798-4521-8ba1-15bc25699b77",
        "type" : "Encounter"
      }
    },
    "request" : {
      "method" : "PUT",
      "url" : "Encounter/084c3a13-8572-45ad-8f95-88c409059687"
    }
  },
  {
    "fullUrl" : "https://openhimcore.example.org/consolidated/fhir/Encounter/026fd525-f798-4521-8ba1-15bc25699b77",
    "resource" : {
      "resourceType" : "Encounter",
      "id" : "026fd525-f798-4521-8ba1-15bc25699b77",
      "meta" : {
        "tag" : [{
          "system" : "http://sedish-haiti.org/fhir/mspp-site",
          "code" : "00001"
        },
        {
          "system" : "http://fhir.openmrs.org/ext/encounter-tag",
          "code" : "visit",
          "display" : "Visit"
        },
        {
          "system" : "http://sedish-haiti.org/fhir/source",
          "code" : "consolidated-pipeline"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Encounter_026fd525-f798-4521-8ba1-15bc25699b77\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Encounter 026fd525-f798-4521-8ba1-15bc25699b77</b></p><a name=\"026fd525-f798-4521-8ba1-15bc25699b77\"> </a><a name=\"hc026fd525-f798-4521-8ba1-15bc25699b77\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tags: <a href=\"CodeSystem-mspp-site.html\">Site A (Details: MSPP site codes code 00001 = 'Site A')</a>, <a href=\"CodeSystem-openmrs-encounter-tag.html\">Visit (Details: OpenMRS encounter tag code visit = 'Visit')</a>, <a href=\"CodeSystem-sedish-source.html\">Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')</a></p></div><p><b>status</b>: Finished</p><p><b>class</b>: <a href=\"http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-AMB\">ActCode: AMB</a> (ambulatory)</p><p><b>subject</b>: <a href=\"Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.html\">Marie Exemple (official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))</a></p><p><b>period</b>: 2026-11-20 09:40:00-0500 --&gt; 2026-11-20 12:05:00-0500</p><h3>Locations</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Location</b></td></tr><tr><td style=\"display: none\">*</td><td><a href=\"Location-id-00001.html\">Site A</a></td></tr></table></div></div>"
      },
      "status" : "finished",
      "class" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "AMB"
      },
      "subject" : {
        "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
        "type" : "Patient"
      },
      "period" : {
        "start" : "2026-11-20T09:40:00-05:00",
        "end" : "2026-11-20T12:05:00-05:00"
      },
      "location" : [{
        "location" : {
          "reference" : "Location/id-00001",
          "type" : "Location",
          "display" : "Site A"
        }
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "Encounter/026fd525-f798-4521-8ba1-15bc25699b77"
    }
  },
  {
    "fullUrl" : "https://openhimcore.example.org/consolidated/fhir/Observation/13b9c147-fe21-4885-8687-1e153ca7a89f",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "13b9c147-fe21-4885-8687-1e153ca7a89f",
      "meta" : {
        "tag" : [{
          "system" : "http://sedish-haiti.org/fhir/mspp-site",
          "code" : "00001"
        },
        {
          "system" : "http://sedish-haiti.org/fhir/source",
          "code" : "consolidated-pipeline"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Observation_13b9c147-fe21-4885-8687-1e153ca7a89f\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation 13b9c147-fe21-4885-8687-1e153ca7a89f</b></p><a name=\"13b9c147-fe21-4885-8687-1e153ca7a89f\"> </a><a name=\"hc13b9c147-fe21-4885-8687-1e153ca7a89f\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tags: <a href=\"CodeSystem-mspp-site.html\">Site A (Details: MSPP site codes code 00001 = 'Site A')</a>, <a href=\"CodeSystem-sedish-source.html\">Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span></p><p><b>code</b>: <span title=\"Codes:\">Weight (kg)</span></p><p><b>subject</b>: <a href=\"Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.html\">Marie Exemple (official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))</a></p><p><b>encounter</b>: <a href=\"Encounter-084c3a13-8572-45ad-8f95-88c409059687.html\">Encounter: status = finished; class = ambulatory (ActCode#AMB); type = Saisie Première visite adulte; period = 2026-11-20 10:15:00-0500 --&gt; (ongoing)</a></p><p><b>effective</b>: 2026-11-20 10:15:00-0500</p><p><b>issued</b>: 2026-11-20 10:31:12-0500</p><p><b>value</b>: 61.5</p></div></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam"
        }]
      }],
      "code" : {
        "coding" : [{
          "code" : "5089AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
          "display" : "Weight (kg)"
        }],
        "text" : "Weight (kg)"
      },
      "subject" : {
        "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
        "type" : "Patient"
      },
      "encounter" : {
        "reference" : "Encounter/084c3a13-8572-45ad-8f95-88c409059687"
      },
      "effectiveDateTime" : "2026-11-20T10:15:00-05:00",
      "issued" : "2026-11-20T10:31:12-05:00",
      "valueQuantity" : {
        "value" : 61.5
      }
    },
    "request" : {
      "method" : "PUT",
      "url" : "Observation/13b9c147-fe21-4885-8687-1e153ca7a89f"
    }
  },
  {
    "fullUrl" : "https://openhimcore.example.org/consolidated/fhir/AllergyIntolerance/a990b793-f292-4ded-9c93-f9191b56ebe3",
    "resource" : {
      "resourceType" : "AllergyIntolerance",
      "id" : "a990b793-f292-4ded-9c93-f9191b56ebe3",
      "meta" : {
        "tag" : [{
          "system" : "http://sedish-haiti.org/fhir/mspp-site",
          "code" : "00001"
        },
        {
          "system" : "http://sedish-haiti.org/fhir/source",
          "code" : "consolidated-pipeline"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"AllergyIntolerance_a990b793-f292-4ded-9c93-f9191b56ebe3\"> </a><p class=\"res-header-id\"><b>Generated Narrative: AllergyIntolerance a990b793-f292-4ded-9c93-f9191b56ebe3</b></p><a name=\"a990b793-f292-4ded-9c93-f9191b56ebe3\"> </a><a name=\"hca990b793-f292-4ded-9c93-f9191b56ebe3\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tags: <a href=\"CodeSystem-mspp-site.html\">Site A (Details: MSPP site codes code 00001 = 'Site A')</a>, <a href=\"CodeSystem-sedish-source.html\">Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical active}\">Active</span></p><p><b>verificationStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/allergyintolerance-verification confirmed}\">Confirmed</span></p><p><b>type</b>: Allergy</p><p><b>category</b>: Medication</p><p><b>code</b>: <span title=\"Codes:\">Penicillin</span></p><p><b>patient</b>: <a href=\"Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.html\">Marie Exemple (official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))</a></p><p><b>recordedDate</b>: 2026-11-20 10:20:00-0500</p><h3>Reactions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Manifestation</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:\">Rash</span></td></tr></table></div></div>"
      },
      "clinicalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical",
          "code" : "active"
        }]
      },
      "verificationStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/allergyintolerance-verification",
          "code" : "confirmed"
        }]
      },
      "type" : "allergy",
      "category" : ["medication"],
      "code" : {
        "coding" : [{
          "code" : "81724AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
        }],
        "text" : "Penicillin"
      },
      "patient" : {
        "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
        "type" : "Patient"
      },
      "recordedDate" : "2026-11-20T10:20:00-05:00",
      "reaction" : [{
        "manifestation" : [{
          "coding" : [{
            "code" : "512AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
          }],
          "text" : "Rash"
        }]
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "AllergyIntolerance/a990b793-f292-4ded-9c93-f9191b56ebe3"
    }
  },
  {
    "fullUrl" : "https://openhimcore.example.org/consolidated/fhir/Condition/cond-8979cc0077452047892132bcee656af0",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "cond-8979cc0077452047892132bcee656af0",
      "meta" : {
        "tag" : [{
          "system" : "http://sedish-haiti.org/fhir/mspp-site",
          "code" : "00001"
        },
        {
          "system" : "http://sedish-haiti.org/fhir/source",
          "code" : "consolidated-pipeline"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Condition_cond-8979cc0077452047892132bcee656af0\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition cond-8979cc0077452047892132bcee656af0</b></p><a name=\"cond-8979cc0077452047892132bcee656af0\"> </a><a name=\"hccond-8979cc0077452047892132bcee656af0\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tags: <a href=\"CodeSystem-mspp-site.html\">Site A (Details: MSPP site codes code 00001 = 'Site A')</a>, <a href=\"CodeSystem-sedish-source.html\">Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>verificationStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-ver-status confirmed}\">Confirmed</span></p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-category encounter-diagnosis}\">Encounter Diagnosis</span></p><p><b>code</b>: <span title=\"Codes:\">Tuberculosis</span></p><p><b>subject</b>: <a href=\"Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.html\">Marie Exemple (official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))</a></p><p><b>recordedDate</b>: 2026-11-20 10:15:00-0500</p></div></div>"
      },
      "clinicalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
          "code" : "active"
        }]
      },
      "verificationStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
          "code" : "confirmed"
        }]
      },
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
          "code" : "encounter-diagnosis"
        }]
      }],
      "code" : {
        "coding" : [{
          "code" : "112141AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
          "display" : "Tuberculosis"
        }],
        "text" : "Tuberculosis"
      },
      "subject" : {
        "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
        "type" : "Patient"
      },
      "recordedDate" : "2026-11-20T10:15:00-05:00"
    },
    "request" : {
      "method" : "PUT",
      "url" : "Condition/cond-8979cc0077452047892132bcee656af0"
    }
  }]
}

```
