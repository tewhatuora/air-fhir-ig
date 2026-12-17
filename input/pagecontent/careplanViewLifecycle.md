### Lifecycle represented by CarePlan/$view

`$view` is a point-in-time view. The Bundle `timestamp` records when AIR calculated the plan, and each ImmunizationRecommendation's `date` records when that plan was calculated.

The response represents assigned antigen group schedules and their active scheduled events at the time of the view. A CarePlan represents one schedule; it has one activity for each active scheduled event. The event type is CPE, PPE, or EE, recorded by the scheduled-event extension on its ImmunizationRecommendation. An event that is not active is not part of this active-event view.

The event's forecast status uses the AIR planned-event status value set for CPE and PPE, and the AIR expected-event status value set for EE. The scheduled-event type and these status values describe different aspects of the event.

AIR's official CarePlan identifier remains stable when the schedule is recalculated. The official planned-event identifier remains unchanged when AIR cancels and recreates an event of the same type. The optional temporary planned-event record identifier is not stable across recalculations or record lifecycle changes; see [identity](careplanViewIdentity.html).

For planned-event activities (CPE and PPE), the CarePlan activity can also reference one or more Immunizations matched to the event. Expected-event (EE) activities do not use this performed-activity link. Details of the Bundle-local and absolute references are on the [references page](careplanViewReferences.html).
