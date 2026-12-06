# Downloads - SEDISH Roaming Care Implementation Guide v0.1.0

## Downloads

### Package

The guide's NPM package holds every profile, code system, naming system, CapabilityStatement and example. Load it into a FHIR validator or a tool such as SUSHI:

* [package.tgz](../package.tgz)

To validate a resource against a profile in this guide with the [HL7 FHIR validator](https://confluence.hl7.org/display/FHIR/Using+the+FHIR+Validator):

```
java -jar validator_cli.jar patient.json -version 4.0.1 \
  -ig https://digi-uw.github.io/roaming-care-ig/package.tgz \
  -profile https://digi-uw.github.io/roaming-care-ig/StructureDefinition/sedish-patient-emr

```

### Definitions and examples

| | | | |
| :--- | :--- | :--- | :--- |
| Definitions | [definitions.json.zip](../definitions.json.zip) | [definitions.xml.zip](../definitions.xml.zip) | [definitions.ttl.zip](../definitions.ttl.zip) |
| Examples | [examples.json.zip](../examples.json.zip) | [examples.xml.zip](../examples.xml.zip) | [examples.ttl.zip](../examples.ttl.zip) |

### The whole guide

* [full-ig.zip](../full-ig.zip): this website, for reading offline
* The source: [DIGI-UW/roaming-care-ig](https://github.com/DIGI-UW/roaming-care-ig)

