Profile: AIRCarePlanViewBundle
Parent: Bundle
Id: air-careplan-view-bundle
Title: "AIR CarePlan View Bundle"
Description: "The collection returned by CarePlan/$view. It contains the consumer's assigned antigen group schedules, their active scheduled events, and the immunisations matched to those events. An empty collection is a valid response."

* insert StandardMetadata
* obeys air-view-nonempty-has-careplan and air-view-each-recommendation-used-once and air-view-planned-fullurls and air-view-performed-fullurls and air-view-performed-planned-only and air-view-redacted-empty

* type = #collection (exactly)
* timestamp 1..1
* timestamp ^short = "When AIR calculated the plan"
* total 0..0
* link 0..1
* link.relation = "self" (exactly)
* meta.security 0..*
* meta.security ^definition = "The REDACTED code from http://terminology.hl7.org/CodeSystem/v3-ObservationValue is present only when the consumer's information is suppressed. A suppressed response has no entries."

* entry.fullUrl 1..1
* entry.resource 1..1
* entry.search 0..0
* entry.request 0..0
* entry.response 0..0
* entry ^slicing.discriminator.type = #profile
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #closed
* entry contains
    carePlan 0..* and
    recommendation 0..* and
    immunization 0..*
* entry[carePlan].resource only AIRCarePlan
* entry[carePlan].fullUrl ^short = "Bundle-local urn:uuid for this CarePlan"
* entry[carePlan].fullUrl obeys air-view-uuid
* entry[recommendation].resource only AIRImmunizationRecommendation
* entry[recommendation].fullUrl ^short = "Bundle-local urn:uuid for this ImmunizationRecommendation"
* entry[recommendation].fullUrl obeys air-view-uuid
* entry[immunization].resource only AIRImmunization
* entry[immunization].fullUrl ^short = "Absolute URL for the matched Immunization"
* entry[immunization].fullUrl obeys air-view-absolute-url

Invariant: air-view-uuid
Description: "The fullUrl is a urn:uuid."
Severity: #error
Expression: "$this.matches('^urn:uuid:[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$')"

Invariant: air-view-absolute-url
Description: "The Immunization fullUrl is an absolute URL."
Severity: #error
Expression: "$this.matches('^[a-zA-Z][a-zA-Z0-9+.-]*://[^/]+/.+')"

Invariant: air-view-nonempty-has-careplan
Description: "A non-empty response contains at least one CarePlan."
Severity: #error
Expression: "entry.empty() or entry.resource.ofType(CarePlan).exists()"

Invariant: air-view-each-recommendation-used-once
Description: "Each ImmunizationRecommendation entry is referenced by exactly one CarePlan activity."
Severity: #error
Expression: "entry.where(resource is ImmunizationRecommendation).fullUrl.subsetOf(entry.resource.ofType(CarePlan).activity.extension.where(url = 'https://standards.digital.health.nz/fhir/air/StructureDefinition/air-planned-activity-reference').value.ofType(Reference).reference) and entry.resource.ofType(CarePlan).activity.extension.where(url = 'https://standards.digital.health.nz/fhir/air/StructureDefinition/air-planned-activity-reference').value.ofType(Reference).reference.count() = entry.where(resource is ImmunizationRecommendation).fullUrl.count()"

Invariant: air-view-planned-fullurls
Description: "Each planned activity reference equals the fullUrl of an ImmunizationRecommendation entry in this Bundle."
Severity: #error
Expression: "entry.resource.ofType(CarePlan).activity.extension.where(url = 'https://standards.digital.health.nz/fhir/air/StructureDefinition/air-planned-activity-reference').value.ofType(Reference).reference.subsetOf(entry.where(resource is ImmunizationRecommendation).fullUrl)"

Invariant: air-view-performed-fullurls
Description: "Each performed activity reference equals the fullUrl of an Immunization entry in this Bundle."
Severity: #error
Expression: "entry.resource.ofType(CarePlan).activity.extension.where(url = 'https://standards.digital.health.nz/fhir/air/StructureDefinition/air-performed-activity').value.ofType(Reference).reference.subsetOf(entry.where(resource is Immunization).fullUrl)"

Invariant: air-view-performed-planned-only
Description: "Only CPE and PPE activities may carry performed-activity references."
Severity: #error
Expression: "entry.resource.ofType(CarePlan).activity.where(extension.where(url = 'https://standards.digital.health.nz/fhir/air/StructureDefinition/air-performed-activity').exists()).extension.where(url = 'https://standards.digital.health.nz/fhir/air/StructureDefinition/air-planned-activity-reference').value.ofType(Reference).reference.subsetOf(entry.where(resource is ImmunizationRecommendation and resource.recommendation.extension('https://standards.digital.health.nz/fhir/air/StructureDefinition/air-scheduled-event').extension.where(url = 'type').value.ofType(Coding).code.all($this = 'CPE' or $this = 'PPE')).fullUrl)"

Invariant: air-view-redacted-empty
Description: "A REDACTED Bundle must have no entries."
Severity: #error
Expression: "meta.security.where(system = 'http://terminology.hl7.org/CodeSystem/v3-ObservationValue' and code = 'REDACTED').exists() implies entry.empty()"

Invariant: air-view-consumer-nhi
Description: "Every CarePlan and ImmunizationRecommendation in a $view response belongs to the same consumer identified by the Bundle entries."
Severity: #error
Expression: "entry.resource.ofType(CarePlan).subject.identifier.where(system = 'https://standards.digital.health.nz/ns/nhi-id').value.distinct().count() <= 1 and entry.resource.ofType(ImmunizationRecommendation).patient.identifier.where(system = 'https://standards.digital.health.nz/ns/nhi-id').value.distinct().count() <= 1 and entry.resource.ofType(CarePlan).subject.identifier.where(system = 'https://standards.digital.health.nz/ns/nhi-id').value = entry.resource.ofType(ImmunizationRecommendation).patient.identifier.where(system = 'https://standards.digital.health.nz/ns/nhi-id').value and entry.resource.ofType(CarePlan).subject.identifier.where(system = 'https://standards.digital.health.nz/ns/nhi-id').value = entry.resource.ofType(Immunization).patient.identifier.where(system = 'https://standards.digital.health.nz/ns/nhi-id').value"
