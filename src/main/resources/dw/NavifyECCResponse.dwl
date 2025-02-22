%dw 2.0
output application/json
---
{
	"numberOfRecords": "1",
	"customerData": [{
		"customerNumber": payload.CustomerData[0].customerNumber default "",
		"country": payload.CustomerData[0].country default ""
	}]
}