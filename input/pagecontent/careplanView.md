**This operation is under development.**

### Overview

The CarePlan `$view` operation returns a point-in-time view of a consumer's assigned antigen group schedules, active scheduled events, and immunisations matched to those events. It is defined by [CarePlan/$view](OperationDefinition-CarePlan-view.html).

Send the consumer's NHI in the `patient` query parameter:

```http
GET [base]/CarePlan/$view?patient={NHI}
```

The operation does not use `_include`. A successful response is a FHIR collection Bundle conforming to the [AIR CarePlan View Bundle](StructureDefinition-air-careplan-view-bundle.html) profile. The Bundle timestamp records when AIR calculated the plan. When schedules are returned, there is one CarePlan per assigned antigen group schedule. Each CarePlan has one activity per active scheduled event (CPE, PPE, or EE); each activity links to its ImmunizationRecommendation and, where applicable, matched Immunization resources.

See the pages on [identity](careplanViewIdentity.html), [lifecycle](careplanViewLifecycle.html), and [references](careplanViewReferences.html) for the identifiers and relationships used in the response.

### Outcomes

The operation has four documented outcomes:

| HTTP outcome | Response |
| --- | --- |
| `200 OK` | A collection containing schedules and their event and immunisation resources. See [the populated Bundle example](Bundle-AIRBundleCarePlanExample.html). |
| `200 OK` | An empty collection with the `REDACTED` security tag when the consumer's information is suppressed. See [the redacted Bundle example](Bundle-AIRBundleCarePlanRedactedExample.html). |
| `200 OK` | An empty collection without the `REDACTED` tag when there are no schedules. See [the empty Bundle example](Bundle-AIRBundleCarePlanEmptyExample.html). |
| `404 Not Found` | An OperationOutcome with a `not-found` issue when the consumer is not found. See [the OperationOutcome example](OperationOutcome-AIRCarePlanNotFoundExample.html). |

`REDACTED` uses the `v3-ObservationValue` code system. An empty response without that tag is distinct from an empty response where information was suppressed.

### Profiles

- [AIR CarePlan](StructureDefinition-air-careplan.html)
- [AIR Immunization Recommendation](StructureDefinition-air-immunization-recommendation.html)
- [AIR CarePlan View Bundle](StructureDefinition-air-careplan-view-bundle.html)
