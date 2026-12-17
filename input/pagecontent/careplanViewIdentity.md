### Identity in a CarePlan/$view response

The resources in a `$view` response use business identifiers for stable identity. The CarePlan and ImmunizationRecommendation resources do not use FHIR `id` values; within the Bundle, their `fullUrl` values are `urn:uuid` references. See [how resources reference one another](careplanViewReferences.html).

#### Schedule identity

Each [AIR CarePlan](StructureDefinition-air-careplan.html) has an official identifier using [AirCarePlanId](NamingSystem-AirCarePlanId.html):

```text
{consumerId}-{scheduleType}-{antigenGroupCode}
```

`consumerId` is AIR's internal consumer identifier, not the NHI. The schedule type and antigen-group code are codes, not display names. This identifier is stable when AIR recalculates the schedule. It does not contain the NHI.

#### Scheduled-event identity

Each [AIR Immunization Recommendation](StructureDefinition-air-immunization-recommendation.html) has an official identifier using [AirPlannedEventId](NamingSystem-AirPlannedEventId.html):

```text
{consumerId}-{scheduleType}-{seriesType}-{antigenGroupCode}-{doseNumber}-{eventType}
```

The identifier uses AIR's internal `consumerId`, never the NHI. Its schedule, series, antigen-group, dose-number, and event-type components identify the scheduled dose. AIR leaves this identifier unchanged when it cancels and recreates an event of the same type.

An ImmunizationRecommendation may also carry an optional `temp` record identifier, [AirPlannedEventRecordId](NamingSystem-AirPlannedEventRecordId.html). It identifies a planned-event record, not the stable event: it is not stable across recalculations or record lifecycle changes. Consumers should use the official planned-event identifier when they need a stable reference. The optional record identifier is retained for compatibility and is not required in every response.

The consumer's NHI is represented separately in the CarePlan subject and ImmunizationRecommendation patient fields; it is not embedded in either stable identifier.
