%dw 2.0
output application/json
---
{
	"message": "Technical Error",
	"details": error.exception.cause.cause.errorMessage.typedValue default "Error occured"
}
