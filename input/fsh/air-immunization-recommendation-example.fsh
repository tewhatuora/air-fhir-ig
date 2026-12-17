RuleSet: CarePlanViewRecommendation(eventType, dose, forecastStatus)
* meta.profile = Canonical(AIRImmunizationRecommendation)
* identifier[plannedEventId].value = "482913-DELAYED-PRIMARY-1119254000-{dose}-{eventType}"
* patient.identifier.value = "ZET7992"
* date = "2025-08-05T17:00:56+12:00"
* recommendation.extension[scheduledEvent].extension[type].valueCoding = $AIRPEType#{eventType}
* recommendation.extension[agvs].extension[schedule-type].valueCoding = $AIRAGVSType#DELAYED
* recommendation.extension[agvs].extension[series-type].valueCoding = $AIRSeriesType#PRIMARY
* recommendation.extension[agvs].extension[antigen-group].valueCoding = $SCT#1119254000
* recommendation.extension[agvs].extension[version].valueString = "1.0"
* recommendation.extension[disease-covered].valueCodeableConcept = $SCT#16814004
* recommendation.vaccineCode = $CVX#133
* recommendation.forecastStatus = $air-imm-rec-status#{forecastStatus}
* recommendation.doseNumberPositiveInt = {dose}

Instance: AIRRecommendationCPEExample
InstanceOf: AIRImmunizationRecommendation
Usage: #inline
* insert CarePlanViewRecommendation(CPE, 1, GIVEN)
* identifier[plannedEventRecord].value = "8d133802-f22f-49f8-9a38-565c494a7630"

Instance: AIRRecommendationPPEExample
InstanceOf: AIRImmunizationRecommendation
Usage: #inline
* insert CarePlanViewRecommendation(PPE, 2, OVERDUE)

Instance: AIRRecommendationEEExample
InstanceOf: AIRImmunizationRecommendation
Usage: #inline
* insert CarePlanViewRecommendation(EE, 2, ACTIVE)
