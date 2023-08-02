%dw 2.0
output application/json encoding="UTF-8"
---
{
	timestamp: now(),
	environment: p('mule.env'),
	ip: server.ip,
	host: server.host
}