This page explains what a reader needs before the rest of the guide: the FHIR basics it relies on, how it uses
conformance language and must support, and the terms of the domain.

### Before you read {#prerequisites}

This guide assumes some familiarity with HL7 FHIR R4. If FHIR is new to you, start with these:

* [FHIR overview for developers](https://hl7.org/fhir/R4/overview-dev.html): what a resource is, and how the REST API works
* [Resources](https://hl7.org/fhir/R4/resourcelist.html), in particular [Patient](https://hl7.org/fhir/R4/patient.html),
  [Encounter](https://hl7.org/fhir/R4/encounter.html), [Observation](https://hl7.org/fhir/R4/observation.html) and
  [Bundle](https://hl7.org/fhir/R4/bundle.html)
* [Transactions](https://hl7.org/fhir/R4/http.html#transaction): how one Bundle carries several writes
* [Profiles](https://hl7.org/fhir/R4/profiling.html) and [extensions](https://hl7.org/fhir/R4/extensibility.html):
  how a guide like this one narrows a resource for one use
* [Searching](https://hl7.org/fhir/R4/search.html): the query parameters the EMRs use against the registry

The deployment this guide describes is configured in
[charess-org/sedish PR #10](https://github.com/charess-org/sedish/pull/10); see [Deployment Configuration](configuration.html).

### What kind of guide this is {#nature}

Most implementation guides say what systems **shall** do. This one first records what the SEDISH systems **do
today**, as read from their code (see [Home](index.html#status) for the exact versions). Its profiles are written
to accept everything those systems send. Where a system departs from FHIR or from another system, the gap is
listed in [Known Issues](known-issues.html), not built into a profile.

When the guide uses SHALL, SHOULD and MAY, they have the meaning given in
[FHIR conformance language](https://hl7.org/fhir/R4/conformance-rules.html#conflang). A new system joining SEDISH
(for example another EMR) SHALL send what the profiles require, because OpenCR and the SHR depend on it.

### Must support {#must-support}

Elements flagged **must support** (MS) are the ones SEDISH depends on. What that means depends on the role:

| Role | Systems | Must support means |
|---|---|---|
| Sender | iSantePlus EMR, consolidated pipeline, FHIR router | SHALL send the element whenever the source record has the data. SHALL NOT send a placeholder value in its place. |
| Registry | OpenCR | SHALL store the element and, where a decision rule reads it, use it for matching. |
| Store | Shared Health Record | SHALL store the element unchanged, except the Patient demographics it strips by design ([SHR Patient stub](StructureDefinition-shr-patient-stub.html)). |
| Reader | EMR registry search, summary consumers | SHALL be able to display or process the element, and SHALL NOT fail when a must-support element is missing. |

Must support never makes an element required: cardinality does that. Most must-support elements are `0..1` or
`0..*`, because older records often lack the data.

Elements the systems never send are not forbidden in the profiles. They carry a usage note ("Not sent today") so a
receiver knows not to expect them, while a sender that has the data is still free to send it.

### Terms {#terms}

| Term | Meaning |
|---|---|
| iSantePlus | The OpenMRS-based EMR used at Haitian sites, maintained by CHARESS. Its user interface is in French. |
| MSPP code | The Ministry of Health's (Ministère de la Santé Publique et de la Population) identifier for a facility, e.g. `75101` for Ste Anne. |
| Site-local record | One patient as registered at one site. A person registered at three sites has three. |
| Source key | `{MSPP code}-{OpenMRS patient_id}`: the SEDISH identifier of a site-local record. See [Identifiers](identifiers.html). |
| OpenCR | The client registry. It matches site-local records that belong to the same person. |
| Golden record, CRUID | The record OpenCR keeps for one person, linking all of that person's site-local records. Its id is the CRUID (Client Registry Unique ID). The EMR stores it as the ECID identifier. |
| fpnid | The national fingerprint identifier, issued by the biometric deduplication service. |
| Consolidé | CHARESS's national MySQL database holding a copy of every site's data. |
| SHR | The Shared Health Record: the national store of clinical data, built on HAPI FHIR. |
| OpenHIM | The interoperability layer every call passes through. It authenticates each system and routes by URL. |
| Summary | The cross-site patient summary the SHR assembles at `/SHR/ips`. |

### Related guides {#related}

This guide depends only on FHIR R4 and the HL7 extensions pack. It is close to, but does not conform to, these:

* [IHE PIXm](https://profiles.ihe.net/ITI/PIXm/) and [IHE PDQm](https://profiles.ihe.net/ITI/PDQm/): patient
  identifier cross-referencing and demographics query. SEDISH's registry calls resemble them but use plain FHIR search.
* [IHE PMIR](https://profiles.ihe.net/ITI/PMIR/): patient master identity. SEDISH does not send PMIR (ITI-93) bundles.
* [International Patient Summary](https://hl7.org/fhir/uv/ips/): the SHR's summary borrows its section codes but
  is not IPS-conformant (see [Known Issues](known-issues.html)).
* [OpenELIS Global FHIR IG](https://digi-uw.github.io/openelis-global2-fhir-ig/): DIGI's guide for lab exchange,
  which is out of scope here.

More guides are listed in the [FHIR IG registry](https://fhir.org/guides/registry).
