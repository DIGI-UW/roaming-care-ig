# Prescription - SEDISH Roaming Care Implementation Guide v0.1.0

## Exemple MedicationRequest: Prescription

-------

**French**

-------

Balises: [Site A (Détails : code Codes de site MSPP 00001 = 'Site A')](CodeSystem-mspp-site.md), [Pipeline consolidé (Détails : code Source des enregistrements SEDISH consolidated-pipeline = 'Pipeline consolidé')](CodeSystem-sedish-source.md)

**status**: Active

**intent**: Order

**priority**: Routine

**medication**: 78

**subject**: [Marie Exemple (official) Female, Date de Naissance :1990-03-14 ( Code National: CodeNational#EM0314A (use: usual))](Patient-93f54453-8b22-4fb9-af60-ac887fead6fb.md)

**encounter**: [Encounter : status = finished; class = ambulatory (ActCode#AMB); type = Saisie Première visite adulte; period = 2026-11-20 10:15:00-0500 --> (en cours)](Encounter-084c3a13-8572-45ad-8f95-88c409059687.md)

**authoredOn**: 2026-11-20

### DosageInstructions

| | | |
| :--- | :--- | :--- |
| - | **Text** | **Timing** |
| * | 1 comprimé par jour | Une fois |



## Resource Content

```json
{
  "resourceType" : "MedicationRequest",
  "id" : "medreq-9738136e722335da2d854336fbff8676",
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
  "intent" : "order",
  "priority" : "routine",
  "medicationCodeableConcept" : {
    "coding" : [{
      "system" : "http://isanteplus.org/openmrs/drug",
      "code" : "78"
    }]
  },
  "subject" : {
    "reference" : "Patient/93f54453-8b22-4fb9-af60-ac887fead6fb",
    "type" : "Patient"
  },
  "encounter" : {
    "reference" : "Encounter/084c3a13-8572-45ad-8f95-88c409059687"
  },
  "authoredOn" : "2026-11-20",
  "dosageInstruction" : [{
    "text" : "1 comprimé par jour",
    "timing" : {
      "repeat" : {
        "boundsDuration" : {
          "value" : 30,
          "unit" : "d",
          "system" : "http://unitsofmeasure.org",
          "code" : "d"
        }
      }
    }
  }]
}

```
