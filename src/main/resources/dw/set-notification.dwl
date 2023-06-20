%dw 2.0
output application/json
import toBase64 from dw::core::Binaries
var errorBody= write(vars.errorDetails,'application/json') default error
var body= Mule::p('errors.notifications.business.bodyPrefix') ++ errorBody as String ++ Mule::p('errors.notifications.business.bodySuffix')
---
toBase64(body)