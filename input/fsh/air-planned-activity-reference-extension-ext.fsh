Extension: AIRPlannedActivityReferenceExtension
Id: air-planned-activity-reference
Title: "Planned Activity Reference Extension"
Description: "Mirrors FHIR R5 CarePlan.activity.plannedActivityReference. The reference equals the AIR ImmunizationRecommendation entry's urn:uuid fullUrl in the same CarePlan/$view Bundle."
Context: CarePlan.activity

* insert StandardMetadata

* ^url = "https://standards.digital.health.nz/fhir/air/StructureDefinition/air-planned-activity-reference"
* . 0..1
* value[x] 1..1
* value[x] only Reference(AIRImmunizationRecommendation)
* valueReference.reference 1..1
