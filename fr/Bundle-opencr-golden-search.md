# OpenCR : dossier maître (golden record) et ses dossiers de site - SEDISH Roaming Care Implementation Guide v0.1.0

## Exemple Bundle: OpenCR : dossier maître (golden record) et ses dossiers de site



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "opencr-golden-search",
  "type" : "searchset",
  "total" : 1,
  "entry" : [{
    "fullUrl" : "https://openhimcore.example.org/CR/fhir/Patient/f8205aeb-963e-45c8-9068-38c2a1280242",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "f8205aeb-963e-45c8-9068-38c2a1280242",
      "meta" : {
        "tag" : [{
          "code" : "5c827da5-4858-4f3d-a50c-62ece001efea",
          "display" : "Golden Record"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Patient_f8205aeb-963e-45c8-9068-38c2a1280242\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient f8205aeb-963e-45c8-9068-38c2a1280242</b></p><a name=\"f8205aeb-963e-45c8-9068-38c2a1280242\"> </a><a name=\"hcf8205aeb-963e-45c8-9068-38c2a1280242\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tag: </p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Anonymous Patient (no stated gender), DoB Unknown</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Patient Links\">Links:</td><td colspan=\"3\"><ul><li>Also see: <a href=\"Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.html\">Marie Exemple (official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))</a></li><li>Also see: <a href=\"Patient-5cf6f96e-4b24-4459-b040-afb6d2878258.html\">Marie Exemple (official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314C (use: usual))</a></li></ul></td></tr></table></div></div>"
      },
      "link" : [{
        "other" : {
          "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb"
        },
        "type" : "seealso"
      },
      {
        "other" : {
          "reference" : "Patient/5cf6f96e-4b24-4459-b040-afb6d2878258"
        },
        "type" : "seealso"
      }]
    },
    "search" : {
      "mode" : "match"
    }
  },
  {
    "fullUrl" : "https://openhimcore.example.org/CR/fhir/Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "93f54453-8b22-4fb9-af60-ac887fead6fb",
      "meta" : {
        "tag" : [{
          "system" : "http://openclientregistry.org/fhir/clientid",
          "code" : "isanteplus-00001"
        },
        {
          "system" : "http://sedish-haiti.org/fhir/mspp-site",
          "code" : "00001",
          "display" : "Site A"
        },
        {
          "system" : "http://sedish-haiti.org/fhir/source",
          "code" : "consolidated-pipeline"
        },
        {
          "system" : "http://openclientregistry.org/fhir/clientid",
          "code" : "pipeline-client"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Patient_93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient 93f54453-8b22-4fb9-af60-ac887fead6fb</b></p><a name=\"93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><a name=\"hc93f54453-8b22-4fb9-af60-ac887fead6fb\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tags: <a href=\"CodeSystem-opencr-clientid.html\">isanteplus-00001 (Details: OpenCR client id tag code isanteplus-00001)</a>, <a href=\"CodeSystem-mspp-site.html\">Site A (Details: MSPP site codes code 00001 = 'Site A')</a>, <a href=\"CodeSystem-sedish-source.html\">Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')</a>, <a href=\"CodeSystem-opencr-clientid.html\">pipeline-client (Details: OpenCR client id tag code pipeline-client)</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Marie Exemple (official) Female, DoB: 1990-03-14 ( http://sedish-haiti.org/fhir/source-key#SEDISHSourceKey#00001-1234)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\"><a href=\"NamingSystem-BiometricNationalNamingSystem.html\" title=\"The national fingerprint identifier (fpnid) returned by the national biometric deduplication service and stored on the Biometrics National Reference Code identifier type (uuid `5a597bcc-26ad-11e8-b467-0ed5f89f718b`). OpenCR decision rule 1 links two records on this value alone. The pipeline sends it only for status UNIQUE or DOUBLON in `national_fingerprint_mapping`.\">BiometricsNationalReferenceCode</a>/FP-000418273</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Patient Links\">Links:</td><td colspan=\"3\"><ul><li>Please refer to: <a href=\"Bundle-opencr-golden-search.html#Patient_f8205aeb-963e-45c8-9068-38c2a1280242\">Anonymous Patient (no stated gender), DoB Unknown</a></li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The registered place of birth of the patient. A sytem may use the address.text if they don't store the birthPlace address in discrete elements.\"><a href=\"http://hl7.org/fhir/extensions/5.4.1/StructureDefinition-patient-birthPlace.html\">Patient Birth Place</a></td><td colspan=\"3\">Jacmel Sud-Est </td></tr></table></div></div>"
      },
      "extension" : [{
        "url" : "http://hl7.org/fhir/StructureDefinition/patient-birthPlace",
        "valueAddress" : {
          "city" : "Jacmel",
          "state" : "Sud-Est"
        }
      }],
      "identifier" : [{
        "system" : "http://sedish-haiti.org/fhir/source-key",
        "value" : "00001-1234"
      },
      {
        "system" : "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code",
        "value" : "FP-000418273"
      }],
      "name" : [{
        "use" : "official",
        "family" : "Exemple",
        "given" : ["Marie"]
      }],
      "gender" : "female",
      "birthDate" : "1990-03-14",
      "link" : [{
        "other" : {
          "reference" : "Patient/f8205aeb-963e-45c8-9068-38c2a1280242"
        },
        "type" : "refer"
      }]
    },
    "search" : {
      "mode" : "include"
    }
  },
  {
    "fullUrl" : "https://openhimcore.example.org/CR/fhir/Patient/5cf6f96e-4b24-4459-b040-afb6d2878258",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "5cf6f96e-4b24-4459-b040-afb6d2878258",
      "meta" : {
        "tag" : [{
          "system" : "http://openclientregistry.org/fhir/clientid",
          "code" : "isanteplus-00002"
        }]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><div xml:lang=\"en\" lang=\"en\"><hr/><p><b>English</b></p><hr/><a name=\"Patient_5cf6f96e-4b24-4459-b040-afb6d2878258\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient 5cf6f96e-4b24-4459-b040-afb6d2878258</b></p><a name=\"5cf6f96e-4b24-4459-b040-afb6d2878258\"> </a><a name=\"hc5cf6f96e-4b24-4459-b040-afb6d2878258\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Tag: <a href=\"CodeSystem-opencr-clientid.html\">isanteplus-00002 (Details: OpenCR client id tag code isanteplus-00002)</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Marie Exemple (official) Female, DoB: 1990-03-14 ( http://sedish-haiti.org/fhir/source-key#SEDISHSourceKey#00002-5678)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\"><a href=\"NamingSystem-BiometricNationalNamingSystem.html\" title=\"The national fingerprint identifier (fpnid) returned by the national biometric deduplication service and stored on the Biometrics National Reference Code identifier type (uuid `5a597bcc-26ad-11e8-b467-0ed5f89f718b`). OpenCR decision rule 1 links two records on this value alone. The pipeline sends it only for status UNIQUE or DOUBLON in `national_fingerprint_mapping`.\">BiometricsNationalReferenceCode</a>/FP-000418273</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Patient Links\">Links:</td><td colspan=\"3\"><ul><li>Please refer to: <a href=\"Bundle-opencr-golden-search.html#Patient_f8205aeb-963e-45c8-9068-38c2a1280242\">Anonymous Patient (no stated gender), DoB Unknown</a></li></ul></td></tr></table></div></div>"
      },
      "identifier" : [{
        "system" : "http://sedish-haiti.org/fhir/source-key",
        "value" : "00002-5678"
      },
      {
        "system" : "http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code",
        "value" : "FP-000418273"
      }],
      "name" : [{
        "use" : "official",
        "family" : "Exemple",
        "given" : ["Marie"]
      }],
      "gender" : "female",
      "birthDate" : "1990-03-14",
      "link" : [{
        "other" : {
          "reference" : "Patient/f8205aeb-963e-45c8-9068-38c2a1280242"
        },
        "type" : "refer"
      }]
    },
    "search" : {
      "mode" : "include"
    }
  }]
}

```
