Extension: AIRPerformedActivityExtension
Id: air-performed-activity
Title: "Performed Activity Extension"
Description: "Mirrors FHIR R5 CarePlan.activity.performedActivity. Each occurrence references one AIR Immunization using the Immunization entry's absolute fullUrl in the same CarePlan/$view Bundle."
Context: CarePlan.activity

* insert StandardMetadata

* ^url = "https://standards.digital.health.nz/fhir/air/StructureDefinition/air-performed-activity"
* value[x] 1..1
* value[x] only Reference(AIRImmunization)
* valueReference.reference 1..1

