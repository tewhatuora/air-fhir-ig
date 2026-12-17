### References in a CarePlan/$view Bundle

The [AIR CarePlan View Bundle](StructureDefinition-air-careplan-view-bundle.html) is a collection. Its entries contain AIR CarePlans, AIR ImmunizationRecommendations, and matched AIR Immunizations. Each entry has a `fullUrl`; the CarePlan and ImmunizationRecommendation entries use `urn:uuid` fullUrls, while an Immunization entry uses its absolute URL.

#### CarePlan activities

Each activity in an [AIR CarePlan](StructureDefinition-air-careplan.html) has exactly one `air-planned-activity-reference` extension. Its reference is the `urn:uuid` fullUrl of the corresponding ImmunizationRecommendation entry in the same Bundle. This extension mirrors the FHIR R5 `plannedActivityReference` element.

Activities for planned events (CPE or PPE) may also have one or more `air-performed-activity` extensions. Each references the absolute fullUrl of a matched Immunization entry in the Bundle. These extensions mirror the FHIR R5 `performedActivity` element. They are used only for CPE and PPE activities, not EE activities.

#### ImmunizationRecommendation

Each [AIR Immunization Recommendation](StructureDefinition-air-immunization-recommendation.html) represents one scheduled event and contains exactly one `recommendation`. The recommendation's `id` is not used. Use the resource's official [planned-event identifier](careplanViewIdentity.html) for stable identity.

The recommendation's patient identifies the consumer by NHI. Its Bundle `fullUrl` is the target of the corresponding CarePlan activity reference. The recommendation does not use a direct reference to the matching Immunization resources; those links are expressed from the CarePlan activity using `air-performed-activity`.

#### Consumer identity

The CarePlan subject contains both an absolute NHI API Patient URL and the NHI identifier. The subject URL uses the production or UAT HIP host and the `/fhir/nhi/v1/Patient/{NHI}` or `/fhir/nhi/v2/Patient/{NHI}` path. The final path segment matches the subject identifier value. The ImmunizationRecommendation patient carries the NHI identifier. Stable CarePlan and planned-event identifiers use AIR's internal consumer identifier and do not contain the NHI; see [identity](careplanViewIdentity.html).
