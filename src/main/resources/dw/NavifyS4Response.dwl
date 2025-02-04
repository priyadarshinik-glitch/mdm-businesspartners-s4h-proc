%dw 2.0
output application/json
---
{
	"numberOfRecords": "1",
	"customerData": [{
		"customerNumber": payload.BusinessPartner[0].businessPartner default null,
		"country": if ( payload.BusinessPartner[0].businessPartner != null ) vars.countrycodeid else null
	}]
}
