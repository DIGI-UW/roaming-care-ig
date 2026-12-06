# Téléchargements - SEDISH Roaming Care Implementation Guide v0.1.0

## Téléchargements

 
Cette page comprend des traductions de la langue source originale dans laquelle le guide a été rédigé. Des informations sur ces traductions et des instructions sur la manière de fournir un retour d'information sur les traductions sont disponibles [ici](translationinfo.md). 

### Paquet

Le paquet NPM du guide contient chaque profil, système de codes, système de nommage, CapabilityStatement et exemple. Chargez-le dans un validateur FHIR ou dans un outil tel que SUSHI :

* [package.tgz](../package.tgz)

Pour valider une ressource par rapport à un profil de ce guide avec le [validateur FHIR de HL7](https://confluence.hl7.org/display/FHIR/Using+the+FHIR+Validator) :

```
java -jar validator_cli.jar patient.json -version 4.0.1 \
  -ig https://digi-uw.github.io/roaming-care-ig/package.tgz \
  -profile https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient-emr

```

### Définitions et exemples

| | | | |
| :--- | :--- | :--- | :--- |
| Définitions | [definitions.json.zip](../definitions.json.zip) | [definitions.xml.zip](../definitions.xml.zip) | [definitions.ttl.zip](../definitions.ttl.zip) |
| Exemples | [examples.json.zip](../examples.json.zip) | [examples.xml.zip](../examples.xml.zip) | [examples.ttl.zip](../examples.ttl.zip) |

### Le guide complet

* [full-ig.zip](../full-ig.zip) : ce site web, pour une lecture hors ligne
* Le code source : [DIGI-UW/roaming-care-ig](https://github.com/DIGI-UW/roaming-care-ig)

