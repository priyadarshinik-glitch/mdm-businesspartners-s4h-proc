%dw 2.0

import * from dw::core::Strings
output application/java
 
var headers = attributes.headers
var userProperties = attributes.properties.userProperties
var splitAllowedDefaultHeaders = p('headers.allowedDefaultHeadersList') splitBy ","
var splitAllowedExtendedHeaders = p('headers.allowedExtendedHeadersList') splitBy ","
var RochePrefix = 'R'
var SolacePrefix = 'solace-user-property-'

fun getKey(key, list, prefix) = (((list map {
    outputKey : if(lower(key) == lower($)) outputKey($, prefix) else ""
}).outputKey) filter $ != "")[0] default "null"

fun outputKey(key, prefix) =
	if(prefix != "") ((substringAfter((key),prefix))) replace /^[A-Z][a-z]/ with lower($[0])
	else ((substringAfter((key),prefix)))

---

{
	//HTTP headers (Roche)
	((headers mapObject ((value, key, index) -> {
	    '$(getKey('$(key)', splitAllowedDefaultHeaders, RochePrefix))' : value
	} )) filterObject ((value, key) -> !(key startsWith  "null"))),
	
	//HTTP headers (Custom)
	((headers mapObject ((value, key, index) -> {
	    '$(getKey('$(key)', splitAllowedExtendedHeaders, ""))' : value
	} )) filterObject ((value, key) -> !(key startsWith  "null"))),
	
	//RDP (Solace) HTTP headers
	((headers mapObject ((value, key, index) -> {
	    '$(getKey('$(substringAfter(key, SolacePrefix))', splitAllowedDefaultHeaders, RochePrefix))' : value
	} )) filterObject ((value, key) -> !(key startsWith  "null"))),
	
	//Solace User Properties (Roche)
	((userProperties mapObject ((value, key, index) -> {
	    '$(getKey('$(key)', splitAllowedDefaultHeaders, RochePrefix))' : value
	} )) filterObject ((value, key) -> !(key startsWith  "null"))),
	
	//Solace User Properties (Custom)
	((userProperties mapObject ((value, key, index) -> {
	    '$(getKey('$(key)', splitAllowedExtendedHeaders, ""))' : value
	} )) filterObject ((value, key) -> !(key startsWith  "null")))
}