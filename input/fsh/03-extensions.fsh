// These extensions are defined by OpenMRS fhir2, not by this guide. They are restated here with their
// wire URLs so that the profiles and examples can reference them; this guide does not own them.

Extension: OpenMRSAddressPart1
Id: openmrs-address-address1
Title: "OpenMRS address: address1 (localité)"
Description: "OpenMRS `person_address.address1`. In iSantePlus this holds the localité. Defined by OpenMRS fhir2; restated here."
* ^url = "http://fhir.openmrs.org/ext/address#address1"
* ^context[0].type = #element
* ^context[0].expression = "Extension"
* value[x] only string

Extension: OpenMRSAddressPart2
Id: openmrs-address-address2
Title: "OpenMRS address: address2 (adresse)"
Description: "OpenMRS `person_address.address2`. In iSantePlus this holds the free-text address. Defined by OpenMRS fhir2; restated here."
* ^url = "http://fhir.openmrs.org/ext/address#address2"
* ^context[0].type = #element
* ^context[0].expression = "Extension"
* value[x] only string

Extension: OpenMRSAddressPart3
Id: openmrs-address-address3
Title: "OpenMRS address: address3 (section communale)"
Description: "OpenMRS `person_address.address3`. In iSantePlus this holds the section communale. Defined by OpenMRS fhir2; restated here."
* ^url = "http://fhir.openmrs.org/ext/address#address3"
* ^context[0].type = #element
* ^context[0].expression = "Extension"
* value[x] only string

Extension: OpenMRSAddress
Id: openmrs-address
Title: "OpenMRS address"
Description: "OpenMRS fhir2's container for the `person_address` fields FHIR Address has no element for. iSantePlus uses address1 to address3 for the Haitian levels below the commune. Defined by OpenMRS fhir2; restated here."
* ^url = $openmrs-address
* ^context[0].type = #element
* ^context[0].expression = "Address"
* extension contains
    OpenMRSAddressPart1 named address1 0..1 MS and
    OpenMRSAddressPart2 named address2 0..1 MS and
    OpenMRSAddressPart3 named address3 0..1 MS

Extension: OpenMRSIdentifierLocation
Id: openmrs-identifier-location
Title: "OpenMRS identifier location"
Description: "The OpenMRS Location an identifier was issued at (`patient_identifier.location_id`). Defined by OpenMRS fhir2; restated here. The EMR references its own Location uuid; the pipeline references `Location/id-<MSPP code>`."
* ^url = $openmrs-identifier-location
* ^context[0].type = #element
* ^context[0].expression = "Identifier"
* value[x] only Reference(Location)
