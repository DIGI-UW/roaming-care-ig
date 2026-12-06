# Deployment Configuration - SEDISH Roaming Care Implementation Guide v0.1.0

## Deployment Configuration

This page lists the settings that determine what is exchanged as this guide specifies it. A deployment SHALL set them as shown for its systems to interoperate. Deployment details that do not affect the exchanges, and all secrets, are outside this guide.

### Each iSantePlus EMR

Set under Administration → Advanced Settings (global properties), except where noted.

| | | |
| :--- | :--- | :--- |
| `mpi-client.endpoint.format` | `fhir` | Selects the FHIR feed (default`hl7`) |
| `mpi-client.endpoint.cr.addr` | `https://openhimcore.<domain>/CR/fhir` | Switches the feed on; base of the registry search's reads |
| `mpi-client.endpoint.pix.addr` | same | Base URL of the Patient PUT |
| `mpi-client.endpoint.pdq.addr` | same | Base URL of every registry search |
| `mpi-client.security.authType` | `basic` |   |
| `mpi-client.msg.sendingApplication` | `isanteplus-<MSPP code>` | Basic-auth user; becomes the OpenCR client id tag |
| `mpi-client.security.authtoken` | that client's OpenHIM password | Basic-auth password |
| `registration.msppCode` | the site's MSPP code | Prefix of the source key. Must equal the site's`mspp_code`in Consolidé. Blank means no source key, and OpenCR rejects the patient |
| `mpi-client.source.keySystem` | `http://sedish-haiti.org/fhir/source-key` | Source key system |
| `mpi-client.reg.mothersName` | `First Name of Mother` | Person attribute sent as the mother contact (OpenCR rule 3) |
| `mpi-client.reg.patientTelephoneNumber` | `Telephone Number` | Person attribute sent as the phone (OpenCR rule 4) |
| `fhir_patient_identifier_system`(database table) | one row per identifier type | Only identifier types with a row are sent |
| `ips.url`,`ips.username`,`ips.password` | `https://openhimcore.<domain>/SHR/ips`,`ips`, … | Summary fetch by the ips module |

`mpi-client.endpoint.match.addr` is not used.

### HIE host

| | | |
| :--- | :--- | :--- |
| `NATIONAL_ID_SYSTEM` | `http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code` | OpenCR`config.json`, SHR`fpnidSystem` |
| `SOURCE_KEY_SYSTEM` | `http://sedish-haiti.org/fhir/source-key` | OpenCR`internalid`, SHR`mpiSystem`, EMR`mpi-client.source.keySystem` |
| `MSPP_SITE_SYSTEM` | `http://sedish-haiti.org/fhir/mspp-site` |   |
| `DRUG_SYSTEM` | `http://isanteplus.org/openmrs/drug` |   |
| `PHONE_ATTRIBUTE_NAME` | `Telephone Number` | EMR`mpi-client.reg.patientTelephoneNumber` |
| `OPENHIM_USER` | `consolidated` | OpenHIM client of the pipeline and router; the router's`SELF_CLIENT_ID` |
| SHR version | a build that provides the source-key summary route | The ips module's summary fetch |
| SHR`config.json``mpiLinkOnly` | `true` | Makes the SHR store Patient stubs only |
| OpenCR`matching.boostMode` | `replace` | The thresholds in`decisionRules.json`assume it |

### OpenCR decision rules

All rules are deterministic. A record is a potential match at 3 of 4 matching fields and auto-links at 4, except rule 1, which auto-links on its own.

| | |
| :--- | :--- |
| 1 | Biometric national code, exact |
| 2 | Official given and family name exact, gender exact, birth date Damerau-Levenshtein 0.8 |
| 3 | Given and family exact, birth date exact, mother's name (`contact.name.text`) Jaro-Winkler 0.8 |
| 4 | Phone, given, family and gender, exact |
| 5 | Given and family transposed, birth date and gender exact |

