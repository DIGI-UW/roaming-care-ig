All interactions go through OpenHIM core, publicly at `https://openhimcore.<domain>` (`openhimcore.haitihie.uwdigi.org`
in production), and at `http://openhim-core:5001` from inside the stack. Every caller uses HTTP Basic auth with
its own OpenHIM client, and OpenHIM checks the client's roles against the channel. Use `openhimcore.*`, not
`openhimconsole.*`: a request to the console host returns 200 and does nothing.

### OpenHIM channels

| Channel | Methods | Roles allowed | Routes to | Used by |
|---|---|---|---|---|
| `^/CR/fhir.*$` | GET, POST, PUT | emr, shr, test | OpenCR `opencr:3000/fhir` | EMR feed and search; router Patient writes; SHR identity lookups |
| `^/CR/match.*$` | POST | emr | OpenCR `/match/matches` | Nothing in SEDISH today (no EMR code reads `mpi-client.endpoint.match.addr`) |
| `^/consolidated/fhir.*$` | POST | emr | FHIR router `fhir-router:3000/fhir` | Consolidated pipeline |
| `^/SHR/fhir.*$` | GET, POST, PUT, PATCH | emr, test, pipeline | SHR mediator `shr:3000/fhir` | Router clinical bundles; reads |
| `^/SHR/ips.*$` | GET | emr, shr | SHR mediator `shr:3000/ips` | EMR summary fetch |

**Clients.** All site clients have the role `emr`. So any site's credentials can also post to
`/consolidated/fhir` and write to `/SHR/fhir` (see [Known Issues](known-issues.html)).

| Client | Holder |
|---|---|
| `isanteplus-54111`, `isanteplus-75101`, `isanteplus-73106` | The three SEDISH EMRs (`mpi-client.msg.sendingApplication`) |
| `consolidated` | Consolidated pipeline and FHIR router |
| `openshr` | SHR mediator, for its OpenCR lookups |
| `ips` | ips module (`ips.username`) |
| `openmrs` | xds-sender (`xdssender.oshr.username`) |

### A1. EMR Patient feed

```
PUT /CR/fhir/Patient/{OpenMRS person uuid}
Authorization: Basic isanteplus-<MSPP code>:…
Content-Type: application/fhir+json

{ "resourceType": "Patient", "id": "{uuid}", … }
```

* Body: [SEDISH Patient (EMR real-time feed)](StructureDefinition-sedish-patient-emr.html).
* Not a conditional update: OpenCR answers 404 to `PUT /Patient?identifier=…`.
* Reply: the source record. The EMR takes the golden id from the `meta.tag` in
  `http://openclientregistry.org/fhir/cruid` when present, otherwise from a `link` of type `refer`. If neither
  is present, it sends `GET Patient?identifier=http://sedish-haiti.org/fhir/source-key|{key}&_include=Patient:link`.
* Errors seen in practice:
  * 401: `sendingApplication` or `authtoken` does not match the OpenHIM client;
  * 500 "no identifier for internalid": no source key and no other internalid identifier;
  * 404 "Cannot PUT": a conditional update, or the console host was used.

### A2. Registry search

| Purpose | Request |
|---|---|
| Find by identifier | `GET /CR/fhir/Patient?_format=json&identifier={value}` |
| Find by name | `GET /CR/fhir/Patient?_format=json&name:contains={word}` (one per word) |
| One record | `GET /CR/fhir/Patient/{id}?_format=json` |
| Golden record and its site records | `GET /CR/fhir/Patient?_id={golden id}&_include=Patient:link` |
| Golden id of a site record | `GET /CR/fhir/Patient?identifier=http://sedish-haiti.org/fhir/source-key\|{key}&_include=Patient:link` |
| Similar patients (registrationapp, instance 44) | `GET /CR/fhir/Patient?family:contains=…&given:contains=…&birthdate=…&gender=…` |

A golden record carries `meta.tag.code = 5c827da5-4858-4f3d-a50c-62ece001efea` (display "Golden Record", no
system) and `link`s of type `seealso` to its site records. A site record carries a `refer` link to its golden
record.

### B2. Pipeline to router

```
POST /consolidated/fhir
Authorization: Basic consolidated:…
Content-Type: application/fhir+json

{ "resourceType": "Bundle", "type": "transaction",
  "entry": [ { "resource": {…}, "request": { "method": "PUT", "url": "Patient/{id}" } }, … ] }
```

* Body: [Consolidated pipeline transaction Bundle](StructureDefinition-consolidated-transaction-bundle.html).
* The router replies 200 when every downstream call succeeded and 502 otherwise. Its reply Bundle has one entry
  per Patient and, if the SHR was called, one more entry whose `outcome` holds the SHR's reply.
* The pipeline retries 5xx three times, with backoff, and does not retry 4xx. It marks a row as sent only after
  a 200 or 201, and does not inspect the per-entry results.

### B3 and B4. Router downstream

* `GET /CR/fhir/Patient/{id}`, then either a full `PUT /CR/fhir/Patient/{id}` or, when an EMR client wrote the
  record, a PUT that only adds the missing identifiers (by system and value), extensions (by url), phones,
  contacts (by name) and, if the record has none, an address. If nothing is missing, it sends no PUT.
* `POST /SHR/fhir` with one transaction Bundle of `PUT <type>/<id>` entries holding every resource of the
  incoming bundle, Patients included. It is not sent for a Patient-only bundle.

### Consolidated summary

Served by the SHR mediator under `/SHR/ips`. These are not FHIR RESTful interactions: each route takes the
identifier in the path.

| Route | Finds the golden record by | When not found |
|---|---|---|
| `GET /SHR/ips/Patient/source-key/{mspp-patient_id}` | source key | 404 |
| `GET /SHR/ips/Patient/{key}` | source key | 404 |
| `GET /SHR/ips/Patient/isanteplus/{id}` | iSantePlus ID (not unique across sites) | 404 |
| `GET /SHR/ips/Patient/fpnid/{id}` | biometric national code | 404 |
| `GET /SHR/ips/Patient/cruid/{id}` | golden record id | 200 with an empty Bundle |

The reply is a Bundle of type `document`. Its first resource is a Composition with these properties:

* LOINC `60591-5`, title "International Patient Summary", subject the golden record;
* sections for Patient Records, Allergies (`48765-2`), Problem List (`11450-4`), Medication Summary
  (`10160-0`), Encounters (`46240-8`), Service Requests, Diagnostic Reports (`30954-2`), Observations,
  Immunizations (`11369-6`) and Procedures (`47519-4`);
* local section codes from [SEDISH IPS local sections](CodeSystem-sedish-ips-sections.html);
* `emptyReason` `unavailable` on empty sections.

The second resource is the subject Patient:

* id = the golden record id;
* name, gender and birth date taken from the golden record, else from the first site record that has them;
* one identifier per system, except the source key, of which every site's value is kept.

Then come the clinical resources of every linked site record, read from HAPI by
`?patient=Patient/{site record id}` for AllergyIntolerance, Condition, MedicationRequest, MedicationStatement,
Immunization, Procedure, DiagnosticReport, ServiceRequest, Observation and Encounter. Resources marked
`entered-in-error` are left out, and `subject` and `patient` are rewritten to the golden record.

The reply is not a valid FHIR document Bundle, because its entries are bare resources (see
[Known Issues](known-issues.html)). This guide therefore describes the reply here instead of profiling it.
