# Medication recorded on a form - SEDISH Roaming Care Implementation Guide v0.1.0

## Example MedicationStatement: Medication recorded on a form

-------

**English**

-------

Tags: [Site A (Details: MSPP site codes code 00001 = 'Site A')](CodeSystem-mspp-site.md), [Consolidated pipeline (Details: SEDISH record source code consolidated-pipeline = 'Consolidated pipeline')](CodeSystem-sedish-source.md)

**status**: Active

**medication**: Acetaminophen

**subject**: [Marie Exemple (official) Female, DoB: 1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))](Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.md)

**effective**: 2026-11-20 10:15:00-0500

### Dosages

| | |
| :--- | :--- |
| - | **Text** |
| * | 500 mg | 3 fois par jour | 5 day(s) |



## Resource Content

```json
{
  "resourceType" : "MedicationStatement",
  "id" : "60eb4f70-7aa3-4580-9482-46aeb29ec822",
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
  "status" : "active",
  "medicationCodeableConcept" : {
    "coding" : [{
      "code" : "70116AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
      "display" : "Acetaminophen"
    }],
    "text" : "Acetaminophen"
  },
  "subject" : {
    "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
    "type" : "Patient"
  },
  "effectiveDateTime" : "2026-11-20T10:15:00-05:00",
  "dosage" : [{
    "text" : "500 mg | 3 fois par jour | 5 day(s)"
  }]
}

```
