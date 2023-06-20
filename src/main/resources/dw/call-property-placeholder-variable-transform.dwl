%dw 2.0
output application/json
---
((payload[vars.CountryCode]) splitBy ("|"))[3]