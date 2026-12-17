Profile:        AIRImmunizationRecommendation
Parent:         ImmunizationRecommendation
Id:             air-immunization-recommendation
Title:          "AIR Immunization Recommendation"
Description:    "One active scheduled event (CPE, PPE or EE) from an assigned antigen group schedule in the CarePlan/$view response."

* ^url = "https://standards.digital.health.nz/fhir/air/StructureDefinition/air-immunization-recommendation"
* insert StandardMetadata

* ^purpose = "To communicate details of a planned immunisation event. Planned events may be generated algorithmically based on a patient's characteristics, a published schedule and their immunisation history."
* ^text.status = #additional
* ^text.div = "<div xmlns='http://www.w3.org/1999/xhtml'>Individual Immunisation Plan</div>"
* obeys air-planned-event-id-key

* id 0..0
* identifier 1..*
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    plannedEventId 1..1 MS and
    plannedEventRecord 0..1
* identifier[plannedEventId].system 1..1
* identifier[plannedEventId].system = "https://standards.digital.health.nz/ns/air-planned-event-id" (exactly)
* identifier[plannedEventId].use 1..1
* identifier[plannedEventId].use = #official (exactly)
* identifier[plannedEventId].value 1..1
* identifier[plannedEventId].value ^definition = "Stable event identifier: {consumerId}-{scheduleType}-{seriesType}-{antigenGroupCode}-{doseNumber}-{eventType}. Use codes, not display names. The consumerId is AIR's internal consumer identifier, never the NHI."
* identifier[plannedEventRecord] ^short = "Optional temporary record identifier; not stable across recalculations"
* identifier[plannedEventRecord].system 1..1
* identifier[plannedEventRecord].system = "https://standards.digital.health.nz/ns/air-planned-event-record-id" (exactly)
* identifier[plannedEventRecord].use 1..1
* identifier[plannedEventRecord].use = #temp (exactly)
* identifier[plannedEventRecord].value 1..1

* patient 1..1
* patient only Reference(air-patient)
* patient ^definition = "The consumer, identified by their NHI in Reference.identifier."
* patient.identifier 1..1
* patient.identifier.system 1..1
* patient.identifier.system = "https://standards.digital.health.nz/ns/nhi-id" (exactly)
* patient.identifier.value 1..1

* date 1..1
* date ^short = "When AIR calculated the plan"

// removed authority per spec
* authority 0..0

* recommendation 1..1
* recommendation ^definition = "The single recommendation for the scheduled event. recommendation.id is not used; use the resource's official business identifier."

* recommendation.extension contains
    air-disease-covered named disease-covered 1..* and
    AIRAGVS named agvs 1..1 and
    AIRScheduledEvent named scheduledEvent 1..1
* recommendation.extension[scheduledEvent].extension[type] 1..1
* recommendation.extension[scheduledEvent].extension[type].valueCoding 1..1
* recommendation.extension[scheduledEvent].extension[type].valueCoding.system 1..1
* recommendation.extension[scheduledEvent].extension[type].valueCoding.code 1..1
* recommendation.extension[scheduledEvent].extension[type].valueCoding from AIRScheduledEventTypeCode (required)
* recommendation.extension[agvs] ^definition = "The schedule-type, series-type and antigen-group codes are part of the stable event identifier and are the keys a PMS uses to match the recommendation to its schedule."
* recommendation.extension[agvs].extension[schedule-type] 1..1
* recommendation.extension[agvs].extension[schedule-type].valueCoding 1..1
* recommendation.extension[agvs].extension[schedule-type].valueCoding.code 1..1
* recommendation.extension[agvs].extension[series-type] 1..1
* recommendation.extension[agvs].extension[series-type].valueCoding 1..1
* recommendation.extension[agvs].extension[series-type].valueCoding.code 1..1
* recommendation.extension[agvs].extension[antigen-group] 1..1
* recommendation.extension[agvs].extension[antigen-group].valueCoding 1..1
* recommendation.extension[agvs].extension[antigen-group].valueCoding.code 1..1

* recommendation.id 0..0

* recommendation.vaccineCode from air-vaccine-product-code (preferred)

// removed because we have an extension that allows multiple target diseases
* recommendation.targetDisease 0..0

// removed per spec
* recommendation.contraindicatedVaccineCode 0..0

* recommendation.forecastStatus from air-forecast-status-code (preferred)
* recommendation.forecastStatus ^definition = "The event's forecast status. Use air-planned-event-status for CPE and PPE, and air-expected-event-status for EE."

* recommendation.forecastReason from air-indication-code (preferred)
* recommendation.forecastReason ^short = "Vaccine recommendation indication and alternative indications"
* recommendation.forecastReason ^definition = "Array containing vaccine recommendation indication and alternative indications. Primary indication will be returned as the first element in the array, followed by any alternative indications."

// additional values will be needed here post-MVP
* recommendation.dateCriterion.code from air-planned-event-date-type-code (preferred)

* recommendation.doseNumber[x] 1..1 MS
* recommendation.doseNumber[x] only positiveInt
* recommendation.doseNumber[x] ^short = "Dose number in the series; part of the stable event identifier"

* recommendation.seriesDoses[x] 0..0

// removed for MVP
* recommendation.supportingImmunization 0..0

// removed for MVP
* recommendation.supportingPatientInformation 0..0

Invariant: air-planned-event-id-key
Description: "The official planned-event identifier begins with AIR's numeric consumer ID, followed by the recommendation's schedule type, series type, antigen group, dose number and event type, separated by hyphens."
Severity: #error
// Key format is: {consumerId}-{schedule-type}-{series-type}-{antigen-group}-{doseNumber}-{eventType}
// The invariant verifies that after stripping the leading consumer ID, the rest of the identifier
// equals the codes from the air-agvs extension (schedule-type, series-type, antigen-group),
// the doseNumber, and the event type code from the air-scheduled-event extension, all joined with hyphens.
Expression: "identifier.where(system = 'https://standards.digital.health.nz/ns/air-planned-event-id').value.matches('^[0-9]+-') and identifier.where(system = 'https://standards.digital.health.nz/ns/air-planned-event-id').value.replaceMatches('^[0-9]+-', '') = (recommendation.extension('https://standards.digital.health.nz/fhir/air/StructureDefinition/air-agvs').extension('schedule-type').value.ofType(Coding).code & '-' & recommendation.extension('https://standards.digital.health.nz/fhir/air/StructureDefinition/air-agvs').extension('series-type').value.ofType(Coding).code & '-' & recommendation.extension('https://standards.digital.health.nz/fhir/air/StructureDefinition/air-agvs').extension('antigen-group').value.ofType(Coding).code & '-' & recommendation.doseNumber.toString() & '-' & recommendation.extension('https://standards.digital.health.nz/fhir/air/StructureDefinition/air-scheduled-event').extension('type').value.ofType(Coding).code)"
