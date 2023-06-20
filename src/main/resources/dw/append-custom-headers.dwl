%dw 2.0
output application/java
fun checkHeader(aVal, defVal) = if (isEmpty(aVal) or (aVal == null)) defVal else aVal

---
{
	(vars.rocheCustomHeaders),
	businessKeys: checkHeader(vars.rocheCustomHeaders.businessKeys, "InternalID: " ++ payload.BusinessPartnerSUITEReplicateRequestMessage.BusinessPartner.Customer.InternalID[0] default ""),
	dataClassificationType: checkHeader(vars.rocheCustomHeaders.dataClassificationType, "C2"),
	interfaceId: checkHeader(vars.rocheCustomHeaders.interfaceId, ""),
	sourceSite: checkHeader(vars.rocheCustomHeaders.sourceSite, ""),
	correlationId: checkHeader(vars.rocheCustomHeaders.correlationId, correlationId),
	sourceSystem: checkHeader(vars.rocheCustomHeaders.sourceSystem, "SalesForce FMI"),
	targetSystem: checkHeader(vars.rocheCustomHeaders.targetSystem, "S4HANA MDG"),
	
} as Object {class: "java.util.HashMap"}