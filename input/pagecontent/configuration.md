The full deployment configuration lives in
[`CONFIGURATION.md` of charess-org/sedish PR #10](https://github.com/charess-org/sedish/blob/08dec62cf5befd027b70818582b396a2f2f35a1e/CONFIGURATION.md).
This page lists only the settings that determine what goes over the wire as this guide describes it. Secrets are
not shown.

### Each iSantePlus EMR {#each-isanteplus-emr}

Set under Administration → Advanced Settings (global properties), except where noted.

| Setting | Value | Effect on the wire |
|---|---|---|
| `mpi-client.endpoint.format` | `fhir` | Selects the FHIR feed (default `hl7`) |
| `mpi-client.endpoint.cr.addr` | `https://openhimcore.<domain>/CR/fhir` | Switches the feed on; base of the registry search's reads |
| `mpi-client.endpoint.pix.addr` | same | Base URL of the Patient PUT |
| `mpi-client.endpoint.pdq.addr` | same | Base URL of every registry search |
| `mpi-client.security.authType` | `basic` | |
| `mpi-client.msg.sendingApplication` | `isanteplus-<MSPP code>` | Basic-auth user; becomes the OpenCR client id tag |
| `mpi-client.security.authtoken` | that client's OpenHIM password | Basic-auth password |
| `registration.msppCode` | the site's MSPP code | Prefix of the source key. Must equal the site's `mspp_code` in Consolidé. Blank means no source key, and OpenCR rejects the patient |
| `mpi-client.source.keySystem` | `http://sedish-haiti.org/fhir/source-key` | Source key system |
| `mpi-client.reg.mothersName` | `First Name of Mother` | Person attribute sent as the mother contact (OpenCR rule 3) |
| `mpi-client.reg.patientTelephoneNumber` | `Telephone Number` | Person attribute sent as the phone (OpenCR rule 4) |
| `fhir_patient_identifier_system` (database table) | one row per identifier type | Only identifier types with a row are sent |
| `ips.url`, `ips.username`, `ips.password` | `https://openhimcore.<domain>/SHR/ips`, `ips`, … | Summary fetch by the ips module |

`mpi-client.endpoint.match.addr` is set on some instances, but no code reads it.

### HIE host {#hie-host}

| Setting | Default | Must agree with |
|---|---|---|
| `NATIONAL_ID_SYSTEM` | `http://isanteplus.org/openmrs/fhir2/6-biometrics-national-reference-code` | OpenCR `config.json`, SHR `fpnidSystem` |
| `SOURCE_KEY_SYSTEM` | `http://sedish-haiti.org/fhir/source-key` | OpenCR `internalid`, SHR `mpiSystem`, EMR `mpi-client.source.keySystem` |
| `MSPP_SITE_SYSTEM` | `http://sedish-haiti.org/fhir/mspp-site` | |
| `DRUG_SYSTEM` | `http://isanteplus.org/openmrs/drug` | |
| `PHONE_ATTRIBUTE_NAME` | `Telephone Number` | EMR `mpi-client.reg.patientTelephoneNumber` |
| `OPENHIM_USER` | `consolidated` | OpenHIM client of the pipeline and router; the router's `SELF_CLIENT_ID` |
| `SHR_IMAGE` | `itechuw/shared-health-record:develop` | Must be a `develop` build: the source-key summary route is not on `main` |
| SHR `config.json` `mpiLinkOnly` | `true` | Makes the SHR store Patient stubs only |
| OpenCR `matching.boostMode` | `replace` | The thresholds in `decisionRules.json` assume it |

### OpenCR decision rules {#opencr-decision-rules}

All rules are deterministic. A record is a potential match at 3 of 4 matching fields and auto-links at 4,
except rule 1, which auto-links on its own.

| Rule | Fields |
|---|---|
| 1 | Biometric national code, exact |
| 2 | Official given and family name exact, gender exact, birth date Damerau-Levenshtein 0.8 |
| 3 | Given and family exact, birth date exact, mother's name (`contact.name.text`) Jaro-Winkler 0.8 |
| 4 | Phone, given, family and gender, exact |
| 5 | Given and family transposed, birth date and gender exact |
