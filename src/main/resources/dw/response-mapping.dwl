%dw 2.0
output application/json
---
{
        "businessPartner": vars.businessPartner,
        "statusCode": if (vars.desc == null) 
            attributes.statusCode
        else 
            vars.stat,
        "statusMessage":
        if (vars.desc == null) 
            "Data is posted to the S4H system successfully"
        else 
            vars.desc
}