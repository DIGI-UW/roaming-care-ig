# Allergie à la pénicilline - SEDISH Roaming Care Implementation Guide v0.1.0

## Exemple AllergyIntolerance: Allergie à la pénicilline

-------

**French**

-------

Balises: [Site A (Détails : code Codes de site MSPP 00001 = 'Site A')](CodeSystem-mspp-site.md), [Pipeline consolidé (Détails : code Source des enregistrements SEDISH consolidated-pipeline = 'Pipeline consolidé')](CodeSystem-sedish-source.md)

**clinicalStatus**: Active

**verificationStatus**: Confirmed

**type**: Allergy

**category**: Medication

**code**: Penicillin

**patient**: [Marie Exemple (official) Female, Date de Naissance :1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))](Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.md)

**recordedDate**: 2026-11-20 10:20:00-0500

### Reactions

| | |
| :--- | :--- |
| - | **Manifestation** |
| * | Rash |



## Resource Content

```json
{
  "resourceType" : "AllergyIntolerance",
  "id" : "a990b793-f292-4ded-9c93-f9191b56ebe3",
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
  "clinicalStatus" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical",
      "code" : "active"
    }]
  },
  "verificationStatus" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/allergyintolerance-verification",
      "code" : "confirmed"
    }]
  },
  "type" : "allergy",
  "category" : ["medication"],
  "code" : {
    "coding" : [{
      "code" : "81724AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
    }],
    "text" : "Penicillin"
  },
  "patient" : {
    "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
    "type" : "Patient"
  },
  "recordedDate" : "2026-11-20T10:20:00-05:00",
  "reaction" : [{
    "manifestation" : [{
      "coding" : [{
        "code" : "512AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
      }],
      "text" : "Rash"
    }]
  }]
}

```
