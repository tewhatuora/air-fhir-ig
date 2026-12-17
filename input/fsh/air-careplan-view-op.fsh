Instance: CarePlan-view
InstanceOf: OperationDefinition
Usage: #definition
Title: "AIR CarePlan View"
Description: "Returns a point-in-time view of the consumer's assigned antigen group schedules, active scheduled events and matching immunisations."

* url = "https://standards.digital.health.nz/fhir/air/OperationDefinition/CarePlan-view"
* name = "CarePlanView"
* title = "AIR CarePlan View"
* status = #draft
* kind = #operation
* code = #view
* resource = #CarePlan
* system = false
* type = true
* instance = false
* affectsState = false
* comment = """
* **200 OK (with schedules):** A collection Bundle with one CarePlan per assigned antigen group schedule, its active scheduled events and their matched immunisations.
* **200 OK (suppressed):** An empty collection Bundle with REDACTED in meta.security (http://terminology.hl7.org/CodeSystem/v3-ObservationValue).
* **200 OK (no schedules):** An empty collection Bundle without the REDACTED tag.
* **404 Not Found:** An OperationOutcome with issue.code = not-found when the consumer cannot be found.
"""

* parameter[0].name = #patient
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].type = #string
* parameter[=].documentation = "The consumer's National Health Index (NHI) identifier. Supply the NHI value in the patient query parameter."

* parameter[+].name = #return
* parameter[=].use = #out
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].type = #Bundle
* parameter[=].targetProfile = Canonical(AIRCarePlanViewBundle)
* parameter[=].documentation = "The AIR CarePlan View Bundle, returned directly as the successful response body."
