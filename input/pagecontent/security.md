This section is for the security and privacy staff of the systems taking part in SEDISH. It sets out how the
exchanges in this guide are protected today, what they leave exposed, and what has to be handled in deployment or
policy. For background, see FHIR's [security and privacy module](https://hl7.org/fhir/R4/secpriv-module.html) and
[security checklist](https://hl7.org/fhir/R4/security.html).

### Data exchanged {#data}

Every exchange in this guide carries personal health information:

* Patient demographics (name, sex, birth date, address, phone, mother's name, birthplace and contacts), sent to
  OpenCR and kept there.
* Identifiers, including the national fingerprint identifier (fpnid).
* Clinical data (encounters, observations, diagnoses, allergies, medications, immunizations), kept in the SHR.

The SHR keeps no demographics: it strips each Patient to a [stub](StructureDefinition-shr-patient-stub.html). The
router still sends full Patients to the SHR, so demographics cross the `/SHR/fhir` channel (Known Issue 19).

### Controls in place {#controls}

| Control | Where | Protects against |
|---|---|---|
| TLS on every public endpoint (`openhimcore.*`, `opencr.*`, `shr.*`) | nginx reverse proxy | Eavesdropping between sites and the HIE |
| HTTP Basic authentication with one OpenHIM client per system | OpenHIM | Calls from unknown systems |
| Channel access by client role | OpenHIM channels | A client calling a service it has no role for |
| OpenCR records which client wrote each record (`clientid` tag) | OpenCR | Loss of provenance for registry records |
| No demographics stored in the SHR | SHR mediator (`mpiLinkOnly`) | Duplicating identity data outside the registry |
| The summary is shown only when it contains this site's source key, or matching birth date and family name | ips module | Showing the wrong patient's summary (not yet installed; see Known Issue 21) |

### Residual risks {#risks}

These are not addressed by the exchanges themselves and need fixing in deployment or policy:

1. **Site credentials grant more than the site needs.** Every site client holds the role `emr`. That role also
   opens `/consolidated/fhir` and writes to `/SHR/fhir`, so any site's credentials can post pipeline bundles or
   change clinical data (Known Issue 25). Separate roles for EMRs and the pipeline would close this.
2. **The EMRs expose their own credentials.** `GET /openmrs/ws/rest/v1/systemsetting` answers without
   authentication on the three instances, including `mpi-client.security.authtoken` (Known Issue 27). mpi-client
   also writes that password to its log at INFO level (Known Issue 28). The OpenHIM client passwords should be
   rotated once the endpoint is closed.
3. **The summary can belong to someone else.** The xds-sender deployed today looks the patient up by iSantePlus ID,
   which repeats across sites (Known Issue 21). The SHR can also link a record to the wrong golden record through
   such an identifier (Known Issue 24a).
4. **No user-level audit.** OpenHIM logs which system called; nothing records which person at the site looked a
   patient up. Audit of user access stays with each EMR.
5. **Basic authentication.** Passwords travel with every call (inside TLS) and are stored in global properties.
   mpi-client also supports OAuth client credentials (`mpi-client.security.authType=oauth`), which SEDISH does not
   use.
6. **The site-to-Consolidé sync is outside this guide.** It moves the same data as JSON over HTTPS with its own
   authentication, which this guide has not reviewed (Known Issue 20).

### Requirements for new participants {#requirements}

A system joining SEDISH SHALL use its own OpenHIM client and SHALL NOT share credentials with another system. It
SHALL call OpenHIM only over TLS. It SHOULD NOT expose its OpenHIM credentials through any unauthenticated
interface.
