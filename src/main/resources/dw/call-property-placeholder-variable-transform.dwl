%dw 2.0
output application/java
---

((payload[vars.CountryCode]) splitBy ("|"))[0]