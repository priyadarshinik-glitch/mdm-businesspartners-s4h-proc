%dw 2.0
output application/java
---
if(vars.originalPayload.BusinessPartnerSUITEReplicateRequestMessage.BusinessPartner.CategoryCode[0] == "1")(((payload[vars.CountryCode]) splitBy ("|"))[0] ++ "_FMIPP")
        else if(vars.originalPayload.BusinessPartnerSUITEReplicateRequestMessage.BusinessPartner.CategoryCode[0] == "2")(((payload[vars.CountryCode]) splitBy ("|"))[0] ++ "_FMIHCO")
    else ""
((payload[vars.CountryCode]) splitBy ("|"))[0]