# Security and Privacy - SEDISH Roaming Care Implementation Guide v0.1.0

## Security and Privacy

This section is for the security and privacy staff of the systems taking part in SEDISH. It sets out how the exchanges in this guide are protected, what they leave exposed, and what has to be handled in deployment or policy. For background, see FHIR's [security and privacy module](https://hl7.org/fhir/R4/secpriv-module.html) and [security checklist](https://hl7.org/fhir/R4/security.html).

### Data exchanged

Every exchange in this guide carries personal health information:

* Patient demographics (name, sex, birth date, address, phone, mother's name, birthplace and contacts), sent to OpenCR and kept there.
* Identifiers, including the national fingerprint identifier (fpnid).
* Clinical data (encounters, observations, diagnoses, allergies, medications, immunizations), kept in the SHR.

The SHR keeps no demographics: it strips each Patient to a [stub](StructureDefinition-shr-patient-stub.md). The router still sends full Patients to the SHR, so demographics cross the `/SHR/fhir` channel (Known Issue 22).

### Controls in place

| | | |
| :--- | :--- | :--- |
| TLS on every public endpoint | nginx reverse proxy | Eavesdropping between sites and the HIE |
| HTTP Basic authentication with one OpenHIM client per system | OpenHIM | Calls from unknown systems |
| Channel access per client | OpenHIM channels | A client calling a service it is not configured for |
| OpenCR records which client wrote each record (`clientid`tag) | OpenCR | Loss of provenance for registry records |
| No demographics stored in the SHR | SHR mediator | Duplicating identity data outside the registry |
| The summary is shown only when it contains this site's source key, or matching birth date and family name | ips module | Showing the wrong patient's summary (where the ips module is installed; see Known Issue 25) |

### Residual risks

These are not addressed by the exchanges themselves and need fixing in deployment or policy:

1. **The summary can belong to someone else.**Where the EMR fetches the summary through xds-sender, it looks the patient up by iSantePlus ID, which repeats across sites (Known Issue 25). The SHR's`$summary`operation can also merge two people through such an identifier (Known Issue 28).
1. **No user-level audit.**OpenHIM logs which system called; nothing records which person at the site looked a patient up. Audit of user access stays with each EMR.
1. **Basic authentication.**Passwords travel with every call (inside TLS) and are stored in global properties. mpi-client also supports OAuth client credentials (`mpi-client.security.authType=oauth`), which SEDISH does not use.
1. **The site-to-Consolidé sync is outside this guide.**It moves the same data as JSON over HTTPS with its own authentication, which this guide does not specify.

### Requirements for new participants

Every system taking part in SEDISH:

* SHALL use its own OpenHIM client, and SHALL NOT share credentials with another system;
* SHALL be granted only the OpenHIM channels and methods it uses;
* SHALL call OpenHIM only over TLS;
* SHALL NOT expose its OpenHIM credentials through any interface, authenticated or not, and SHALL NOT write them to a log;
* SHOULD have its credentials changed whenever they may have been exposed.

