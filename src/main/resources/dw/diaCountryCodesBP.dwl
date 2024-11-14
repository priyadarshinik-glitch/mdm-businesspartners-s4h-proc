%dw 2.0
output application/json
---
readUrl("classpath://diaCountryCodesBP.json",'application/json')