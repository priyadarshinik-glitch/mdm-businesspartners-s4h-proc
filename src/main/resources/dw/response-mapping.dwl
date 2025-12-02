%dw 2.0
output application/json
---
{
        "businessPartner": vars.businessPartner,
        "statusCode": if (vars.desc == null) 
            attributes.statusCode as String
        else 
            vars.httpStatus as String,
        "statusMessage":
        if (vars.desc == null) 
            "Data is posted to the S4H system successfully"
        else 
            vars.desc
}