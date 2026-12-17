Profile: AIRCarePlan
Parent: CarePlan
Id: air-careplan
Title: "AIR CarePlan Profile"
Description: "One assigned antigen group vaccination schedule for a consumer in the CarePlan/$view response. Each activity represents one active scheduled event (CPE, PPE or EE) and links to its ImmunizationRecommendation. Activities for CPE and PPE can also link to one or more matched Immunizations."

* insert StandardMetadata

* id 0..0
* contained 0..0

* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains careplanId 1..1 MS
* identifier[careplanId].system 1..1
* identifier[careplanId].system = "https://standards.digital.health.nz/ns/air-careplan-id" (exactly)
* identifier[careplanId].use 1..1
* identifier[careplanId].use = #official (exactly)
* identifier[careplanId].value 1..1
* identifier[careplanId].value obeys air-careplan-id-format
* identifier[careplanId].value ^definition = "Stable schedule identifier: {consumerId}-{scheduleType}-{antigenGroupCode}. The consumerId is AIR's internal consumer identifier, never the NHI."

* instantiatesUri 0..1
* instantiatesUri ^definition = "The URL of the schedule definition used to calculate the plan. The URL differs by environment."
* status 1..1 MS
* intent 1..1 MS
* intent = #plan (exactly)
* category 1..1
* category = $SCT#734163000
* title 0..1
* description 0..1
* subject 1..1 MS
* subject only Reference(Patient)
* subject obeys air-careplan-subject-url
* subject ^definition = "The consumer, identified by both an absolute NHI API Patient URL in reference and the NHI in identifier."
* subject.reference 1..1
* subject.identifier 1..1
* subject.identifier.system 1..1
* subject.identifier.system = "https://standards.digital.health.nz/ns/nhi-id" (exactly)
* subject.identifier.value 1..1
* period 0..1
* created 0..1

* activity 0..*
* activity ^definition = "One activity per active scheduled event (CPE, PPE or EE) in the assigned antigen group schedule."

// Remove both detail and reference
* activity.detail 0..0
* activity.reference 0..0

// Remove unused optional elements
* activity.outcomeCodeableConcept  0..0
* activity.outcomeReference  0..0
* activity.progress  0..0

// Add extensions to link to Immunization and ImmunizationRecommendation
* activity.extension contains
    AIRPlannedActivityReferenceExtension named plannedActivityReference 1..1 MS and
    AIRPerformedActivityExtension named performedActivity 0..* MS
* activity.extension[plannedActivityReference] ^short = "The single ImmunizationRecommendation for this scheduled event"
* activity.extension[performedActivity] ^definition = "Matched Immunizations, one per extension. Used only on planned-event (CPE or PPE) activities, not expected-event (EE) activities."

Invariant: air-careplan-id-format
Description: "The CarePlan identifier contains an internal numeric consumer ID, schedule type, and SNOMED CT antigen group code, in that order and separated by hyphens."
Severity: #error
Expression: "$this.matches('^[0-9]+-[A-Za-z0-9_]+-[0-9]+$')"

Invariant: air-careplan-subject-url
Description: "The subject reference is an NHI API Patient URL on the production or UAT HIP host (v1 or v2), with the NHI in subject.identifier.value as its final path segment."
Severity: #error
Expression: "reference.matches('^https://api[.]hip(-uat)?[.]digital[.]health[.]nz/fhir/nhi/v[12]/Patient/[A-Z0-9]+$') and reference.endsWith('/Patient/' & identifier.value)"

