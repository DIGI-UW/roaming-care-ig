# SHR : ce qu'il stocke dans HAPI - SEDISH Roaming Care Implementation Guide v0.1.0

## Exemple Bundle: SHR : ce qu'il stocke dans HAPI



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "shr-store-transaction-site-a",
  "type" : "transaction",
  "entry" : [{
    "fullUrl" : "https://openhimcore.example.org/SHR/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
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
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Patient_93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient 93f54453-8b22-4fb9-af60-ac887fead6fb</b></p><a name=\"93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><a name=\"hc93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tags: <a href=\"CodeSystem-mspp-site.html\">Site A (Details: MSPP site codes code 00001 = 'Site A')</a>, <a href=\"CodeSystem-sedish-source.html\">Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Patient (no stated gender), DoB Unknown ( http://sedish-haiti.org/fhir/source-key#SEDISHSourceKey#00001-1234)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Other Ids (see the one above)\">Other Ids:</td><td colspan=\"3\"><ul><li><a href=\"NamingSystem-ISantePlusIdNamingSystem.html\" title=\"The iSantePlus ID OpenMRS identifier type (uuid `05a29f94-c0ed-11e2-94be-8c13b969e334`). Issued per site, so the same value can belong to different people at different sites. Not unique across SEDISH.\">ISantePlusID</a>/1012R</li><li><a href=\"NamingSystem-BiometricNationalNamingSystem.html\" title=\"The national fingerprint identifier (fpnid) returned by the national biometric deduplication service and stored on the Biometrics National Reference Code identifier type (uuid `5a597bcc-26ad-11e8-b467-0ed5f89f718b`). OpenCR decision rule 1 links two records on this value alone. The pipeline sends it only for status UNIQUE or DOUBLON in `national_fingerprint_mapping`.\">BiometricsNationalReferenceCode</a>/FP-000418273</li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Patient Links\">Links:</td><td colspan=\"3\"><ul><li>Please refer to: <a href=\"Bundle-opencr-golden-search.html#Patient_f8205aeb-963e-45c8-9068-38c2a1280242\">Anonymous Patient (no stated gender), DoB Unknown</a></li></ul></td></tr></table></div></div>"
      },
      "identifier" : [{
        "system" : "http://sedish-haiti.org/fhir/source-key",
        "value" : "00001-1234"
      },
      {
        "system" : "http://isanteplus.org/openmrs/fhir2/3-isanteplus-id",
        "value" : "1012R"
      },
      {
        "system" : "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code",
        "value" : "FP-000418273"
      }],
      "active" : true,
      "link" : [{
        "other" : {
          "reference" : "Patient/f8205aeb-963e-45c8-9068-38c2a1280242"
        },
        "type" : "refer"
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
    }
  },
  {
    "fullUrl" : "https://openhimcore.example.org/SHR/fhir/Observation/13b9c147-fe21-4885-8687-1e153ca7a89f",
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
    "fullUrl" : "https://openhimcore.example.org/SHR/fhir/Patient/f8205aeb-963e-45c8-9068-38c2a1280242",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "f8205aeb-963e-45c8-9068-38c2a1280242",
      "meta" : {
        "tag" : [{
          "code" : "5c827da5-4858-4f3d-a50c-62ece001efea"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Patient_f8205aeb-963e-45c8-9068-38c2a1280242\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient f8205aeb-963e-45c8-9068-38c2a1280242</b></p><a name=\"f8205aeb-963e-45c8-9068-38c2a1280242\"> </a><a name=\"hcf8205aeb-963e-45c8-9068-38c2a1280242\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tag: </p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Patient (no stated gender), DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td colspan=\"3\">true</td></tr></table></div></div>"
      },
      "active" : true
    },
    "request" : {
      "method" : "PUT",
      "url" : "Patient/f8205aeb-963e-45c8-9068-38c2a1280242"
    }
  }]
}

```
