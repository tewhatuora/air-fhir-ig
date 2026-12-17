**This profile is used by the AIR CarePlan/$view operation.**

### Introduction

An AIR CarePlan represents one assigned antigen-group vaccination schedule for a consumer. The CarePlan has one activity for each active scheduled event (CPE, PPE, or EE). Each activity has exactly one planned-activity reference to the corresponding AIR ImmunizationRecommendation; activities for planned events (CPE and PPE) may also reference one or more matched Immunizations. Expected-event (EE) activities do not use performed-activity references.

ImmSOT is not a FHIR server. CarePlan and ImmunizationRecommendation entries in the `$view` response use `urn:uuid` Bundle `fullUrl` values and carry stable business identifiers rather than FHIR `id` values. Activity references use the corresponding Bundle `fullUrl`; see [identity](careplanViewIdentity.html), [lifecycle](careplanViewLifecycle.html), and [references](careplanViewReferences.html).

The AIR CarePlan profile constrains the schedule identifier, consumer subject, plan intent, category, and activity extensions. The complete response is a collection conforming to the [AIR CarePlan View Bundle](StructureDefinition-air-careplan-view-bundle.html) profile. See [View Consumer Planned Events](careplanView.html) for the operation and its response outcomes.
