RuleSet: CarePlanViewExampleContext
* timestamp = "2025-08-05T17:00:56+12:00"
* link.url = "https://air.api-dev.digital.health.nz/fhir/R4/CarePlan/$view?patient=ZET7992"

Instance: AIRBundleCarePlanExample
InstanceOf: AIRCarePlanViewBundle
Title: "CarePlan View with Active Scheduled Events"
Description: "One assigned schedule with CPE, PPE and EE activities and two immunisations matched to the CPE."
Usage: #example
* insert CarePlanViewExampleContext
* entry[carePlan][0].fullUrl = "urn:uuid:48291300-0000-4000-8000-000000000001"
* entry[carePlan][0].resource = AIRCarePlanExample
* entry[recommendation][0].fullUrl = "urn:uuid:48291300-0000-4000-8000-000000000002"
* entry[recommendation][0].resource = AIRRecommendationCPEExample
* entry[recommendation][1].fullUrl = "urn:uuid:48291300-0000-4000-8000-000000000003"
* entry[recommendation][1].resource = AIRRecommendationPPEExample
* entry[recommendation][2].fullUrl = "urn:uuid:48291300-0000-4000-8000-000000000004"
* entry[recommendation][2].resource = AIRRecommendationEEExample
* entry[immunization][0].fullUrl = "https://air.api-dev.digital.health.nz/fhir/R4/Immunization/63e060f0-a878-4a8c-a432-6712d15b1266"
* entry[immunization][0].resource = AIRMatchedImmunizationCPEExample
* entry[immunization][1].fullUrl = "https://air.api-dev.digital.health.nz/fhir/R4/Immunization/63e060f0-a878-4a8c-a432-6712d15b1267"
* entry[immunization][1].resource = AIRMatchedImmunizationCPERepeatExample

Instance: AIRBundleCarePlanEmptyExample
InstanceOf: AIRCarePlanViewBundle
Title: "CarePlan View with No Assigned Schedules"
Description: "An empty collection when the consumer has no assigned schedules."
Usage: #example
* insert CarePlanViewExampleContext

Instance: AIRBundleCarePlanRedactedExample
InstanceOf: AIRCarePlanViewBundle
Title: "Redacted CarePlan View"
Description: "An empty collection returned when the consumer's information is suppressed."
Usage: #example
* timestamp = "2025-08-05T17:00:56+12:00"
* meta.security = $v3-ObservationValue#REDACTED

Instance: AIRCarePlanNotFoundExample
InstanceOf: OperationOutcome
Title: "CarePlan View Consumer Not Found"
Description: "The HTTP 404 response when the requested consumer is not found."
Usage: #example
* issue[0].severity = #error
* issue[=].code = #not-found
* issue[=].diagnostics = "The requested consumer was not found."

Instance: AIRCarePlanExample
InstanceOf: AIRCarePlan
Usage: #inline
* meta.profile = Canonical(AIRCarePlan)
* identifier[careplanId].value = "482913-DELAYED-1119254000"
* instantiatesUri = "https://air.api-dev.digital.health.nz/fhir/R4/AIRAGVSPlanDefinition/Delay-3-6M-P-PCV13-1.0"
* status = #active
* title = "PCV13 Immunisation Schedule"
* subject.reference = "https://api.hip.digital.health.nz/fhir/nhi/v1/Patient/ZET7992"
* subject.identifier.value = "ZET7992"
* activity[0].extension[plannedActivityReference].valueReference.reference = "urn:uuid:48291300-0000-4000-8000-000000000002"
* activity[0].extension[performedActivity][0].valueReference.reference = "https://air.api-dev.digital.health.nz/fhir/R4/Immunization/63e060f0-a878-4a8c-a432-6712d15b1266"
* activity[0].extension[performedActivity][1].valueReference.reference = "https://air.api-dev.digital.health.nz/fhir/R4/Immunization/63e060f0-a878-4a8c-a432-6712d15b1267"
* activity[1].extension[plannedActivityReference].valueReference.reference = "urn:uuid:48291300-0000-4000-8000-000000000003"
* activity[2].extension[plannedActivityReference].valueReference.reference = "urn:uuid:48291300-0000-4000-8000-000000000004"

RuleSet: CarePlanViewMatchedImmunization
* meta.profile = Canonical(AIRImmunization)
* status = #completed
* statusReason = $AIRSR#GIVEN
* vaccineCode = $CVX#133
* patient.identifier.system = "https://standards.digital.health.nz/ns/nhi-id"
* patient.identifier.value = "ZET7992"

Instance: AIRMatchedImmunizationCPEExample
InstanceOf: AIRImmunization
Usage: #inline
* insert CarePlanViewMatchedImmunization
* id = "63e060f0-a878-4a8c-a432-6712d15b1266"
* occurrenceDateTime = "2024-01-30"

Instance: AIRMatchedImmunizationCPERepeatExample
InstanceOf: AIRImmunization
Usage: #inline
* insert CarePlanViewMatchedImmunization
* id = "63e060f0-a878-4a8c-a432-6712d15b1267"
* occurrenceDateTime = "2024-02-02"
