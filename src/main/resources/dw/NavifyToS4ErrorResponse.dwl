%dw 2.0
output application/json
---
{
	"Response" : error.exception.cause.cause.errorMessage.typedValue default "Error occured in Mulesoft"
}