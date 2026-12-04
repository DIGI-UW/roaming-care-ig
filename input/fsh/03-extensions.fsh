// The OpenMRS fhir2 extensions on the wire (http://fhir.openmrs.org/ext/address with sub-extensions
// #address1..#address3, http://fhir.openmrs.org/ext/patient/identifier#location, http://fhir.openmrs.org/ext/name)
// are owned by OpenMRS and published nowhere as StructureDefinitions. Their URLs end in a fragment, which FHIR
// validators resolve to the parent URL, so they cannot be restated here. sushi-config.yaml allows the
// fhir.openmrs.org extension domain instead, and the profiles describe the extensions in comments.
