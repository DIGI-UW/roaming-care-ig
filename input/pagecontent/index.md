When a patient registered at one clinic in Haiti goes to another, the second clinic needs to recognise them and see
their earlier care. This implementation guide specifies how the clinics' iSantePlus EMRs and SEDISH, the national
health information exchange, exchange FHIR R4 resources to make that possible. It is written for the developers who
build, maintain and connect the systems that take part.

### Purpose {#purpose}

Roaming care lets a patient registered at one iSantePlus site be recognised, and their history seen, at another
site. SEDISH provides it through an OpenHIM interoperability layer, an OpenCR client registry and a Shared Health
Record (SHR).

This guide defines:

* the Patient resources the EMRs and the consolidated pipeline send to the registry;
* the clinical resources the consolidated pipeline sends to the SHR;
* the transactions between the EMRs, the pipeline, the FHIR router, OpenCR and the SHR;
* the identifier systems and tags those systems share;
* the cross-site summary the SHR returns.

Its profiles accept what the participating systems send. Where a system departs from FHIR R4 or from another
system's expectations, the guide records it on [Known Issues](known-issues.html) rather than building it into a
profile.

### Two complementary paths {#two-complementary-paths}

<figure>
<img src="architecture.svg" alt="SEDISH roaming-care architecture: the real-time identity path and the scheduled consolidated path" style="width:100%;max-width:1010px"/>
</figure>

SEDISH feeds the registry and the SHR by two paths. They complement each other.

**A. Real-time identity (EMR, OpenHIM, OpenCR).** When a patient is saved, the EMR sends
`PUT /CR/fhir/Patient/{uuid}` through OpenHIM. OpenCR matches the record and returns the golden record id (CRUID),
which the EMR stores as the patient's ECID. The registration clerk can then see where else the person is
registered. This path provides identity services at the moment of registration.

**B. Scheduled consolidated (site sync, Consolidé, pipeline, router, OpenCR and SHR).** Each site copies its
database rows to the national Consolidé database. The consolidated pipeline turns Consolidé into FHIR and posts
transaction Bundles to OpenHIM `/consolidated/fhir`. The FHIR router sends each Patient to OpenCR and the clinical
data to the SHR. This path is the authoritative reconciliation: it fills in what the real-time path missed, and it
is the only path that writes clinical data to the SHR.

The two paths converge on one OpenCR source record per site-local patient. Both use the same `Patient.id` (the
OpenMRS person uuid) and the same source key, `<MSPP site code>-<patient_id>`. When the EMR has already written a
record, the router only adds what is missing.

**C. Summary at another site.** A site retrieves the cross-site summary from `/SHR/ips`. The SHR assembles it from
OpenCR's golden record and every linked site record.

### Scope {#scope}

| In scope | Out of scope |
|---|---|
| Patient identity: the EMR real-time feed, the pipeline feed, OpenCR matching, golden records | The site-to-Consolidé synchronisation, which is not FHIR (outlined on [Architecture](architecture.html)) |
| Clinical records sent by the pipeline: Encounter, visit, Observation, Condition, AllergyIntolerance, MedicationRequest, MedicationStatement, Immunization, Location | Clinical document exchange over IHE XDS.b |
| The OpenHIM channels, clients and authentication these use | Laboratory exchange (HL7 v2, XDS.b) |
| The consolidated summary served at `/SHR/ips` | The national biometric deduplication service; only its output, the fpnid identifier, is in scope |

### How to read this guide {#reading}

* [Background](background.html) gives the prerequisites, the conformance language and the meaning of must support.
* [Architecture](architecture.html) introduces the actors and the three paths.
* [Workflows](workflows.html) follows one patient through registration, a visit to a second site, and the summary.
* [Transactions](api.html) specifies each interaction.
* [Identifiers](identifiers.html) lists the identifier systems, tags and codes.
* [Deployment Configuration](configuration.html) lists the settings that determine what is exchanged.
* [Security and Privacy](security.html) describes the protections and the residual risks.
* [Artifacts](artifacts.html) lists the profiles, terminology, CapabilityStatements and examples.

### Status {#status}

This guide is a draft (version 0.1.0) for review by the SEDISH implementers. It is not a balloted HL7 publication.

### Feedback and contributing {#feedback}

Report errors, gaps or questions as issues on [DIGI-UW/roaming-care-ig](https://github.com/DIGI-UW/roaming-care-ig/issues),
or propose a change as a pull request. For general FHIR questions, the community is on
[chat.fhir.org](https://chat.fhir.org). Other implementation guides are listed in the
[FHIR IG registry](https://fhir.org/guides/registry).
