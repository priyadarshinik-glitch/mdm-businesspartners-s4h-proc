%dw 2.0
output application/java
---
if(payload.BusinessPartnerSUITEReplicateRequestMessage.BusinessPartner.CategoryCode[0] == "1")(vars.Country ++ "_FMIPP")
		else if(payload.BusinessPartnerSUITEReplicateRequestMessage.BusinessPartner.CategoryCode[0] == "2")(vars.Country ++ "_FMIHCO")
	else ""


