%dw 2.0
output application/json
var currentTime = now()
fun vk (sm) = (readUrl("classpath://regionCode.json", "application/json")) filter ((entry) ->
    lower(entry.regionCode default "") == lower(sm default "")
)
fun chunk40(text) =
    (text scan /(.{1,40})(?:\s+|$)/)
        map ($[0])                 
        map (trim($))            
var chunks = chunk40(payload.organizationBPName1)

var streetText = payload.businessPartnerAddress[0].streetName 
fun splitStreet(text) =
    do {
        var first = trim((text scan /(.{1,34})(?:\s+|$)/)[0][0] default "")
        var remaining1 = trim(text replace first with "")
        var second = trim((remaining1 scan /(.{1,34})(?:\s+|$)/)[0][0] default "")
        var remaining2 = trim(remaining1 replace second with "")
        var third = trim((remaining2 scan /(.{1,34})(?:\s+|$)/)[0][0] default "")
        var remaining3 = trim(remaining2 replace third with "")
        var fourth = trim((remaining3 scan /(.{1,34})(?:\s+|$)/)[0][0] default "")
        var remaining4 = trim(remaining3 replace fourth with "")
        var fifth = remaining4 default "" 
        ---
        [first, second, third, fourth, fifth]
    }
var chunk = splitStreet(streetText)    
 
---
{
    "BusinessPartner" :  if ((payload.systemName) == "VEEVA") 
            "CT" ++ payload.businessPartner
        else 
            "AC" ++ payload.businessPartner,
    "Customer" : if ((payload.systemName) == "VEEVA") 
            "CT" ++ payload.customer
        else 
            "AC" ++ payload.customer,
    "BusinessPartnerCategory": "2",
    "BusinessPartnerGrouping" : payload.businessPartnerGrouping,
    "OrganizationBPName1" : chunks[0] default "",
    "OrganizationBPName2" : chunks[1] default "",
    "OrganizationBPName3" : chunks[2] default "",
    "OrganizationBPName4" : chunks[3] default "",
    "SearchTerm1" : if ((payload.systemName) == "VEEVA") 
            "CT" ++ payload.searchTerm1
        else 
            "AC" ++ payload.searchTerm1,
    "BusinessPartnerIDByExtSystem" : if ((payload.systemName) == "VEEVA") 
            "CT" ++ payload.businessPartnerIDByExtSystem
        else 
            "AC" ++ payload.businessPartnerIDByExtSystem,
        "to_BusinessPartnerRole": [
        {
            "BusinessPartnerRole": "FLCU01",
            "ValidFrom": "/Date(" ++ ((now() as Number {unit: "milliseconds"}) as String) ++ "+0000)/",
            "ValidTo": "/Date(253402300799000+0000)/"
        }
        ],
        "to_BusinessPartnerAddress": payload.businessPartnerAddress map (address) -> {
            "Country": address.country,
            "StreetName": chunk[0] default "",
            "StreetPrefixName": chunk[1] default "",
            "AdditionalStreetPrefixName": chunk[2] default "",
            "StreetSuffixName": chunk[3] default "",
            "AdditionalStreetSuffixName": chunk[4] default "",
            "PostalCode": address.postalCode,
            "CityName": address.cityName,
            "Language": "EN",
            "Region": if (vk(address.region)[0] != null) vk(address.region)[0].S4HanaRegion else "",
            "to_PhoneNumber": address.phoneNumber map (phone) -> {
                "PhoneNumber": phone.phoneNumber
                },
            "to_EmailAddress": address.emailAddress map (email) -> {
            "EmailAddress": email.emailAddress
                },
            "to_AddressUsage": [
                {
                    "AddressUsage" : "XXDEFAULT",
                    "ValidityEndDate" : "/Date(253402300799000+0000)/"
                }
            ]
        },
    "to_Customer": {
        "AuthorizationGroup": "GCWP",
        "to_CustomerSalesArea": [
            {
            "SalesOrganization": "A321" ,
            "DistributionChannel": "10",
            "Division": "10",
            "CustomerGroup": "ZD",
            "Currency": "CHF",
            //"SupplyingPlant": ""
            },
                        {
            "SalesOrganization": "A520" ,
            "DistributionChannel": "10",
            "Division": "10",
            "CustomerGroup": "ZD",
            "Currency": "USD",
            //"SupplyingPlant": "520"
            }
        ]
    },
    ("to_BuPaIdentification": [
        {
            "BPIdentificationType": 
                if (payload.systemName == "VEEVA") "YVEEVA"
                else if (payload.systemName == "PAIRS")"YPAIRS"
                else "",
            "BPIdentificationNumber": payload.businessPartner
        }
    ])if(payload.scenario == "Create"),
    "ICSMToStudyItem" : payload.icsmToStudyItem map (item) -> {
        "ProtocolID" : item.protocolID,
        "SiteID" : item.siteID,
        "SiteStatus" : item.siteStatus,
        "ContactPerson1Title" : item.contactPerson1Title  default "",
        "ContactPerson1FirstName" : item.contactPerson1FirstName  default "",
        "ContactPerson1LastName" : item.contactPerson1LastName  default "",
        "ContactPerson2Title" : item.contactPerson2Title  default "",
        "ContactPerson2FirstName" : item.contactPerson2FirstName  default "",
        "ContactPerson2LastName" : item.contactPerson2LastName  default ""
    }
}