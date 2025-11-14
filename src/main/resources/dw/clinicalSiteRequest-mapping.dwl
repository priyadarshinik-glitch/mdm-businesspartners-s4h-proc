%dw 2.0
output application/json
var currentTime = now()
fun vk (sm) = (readUrl("classpath://regionCode.json", "application/json")) filter ((entry) ->
    entry.regionCode == sm 
)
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
    "OrganizationBPName1" :  if (sizeOf(payload.organizationBPName1) > 0) 
            (payload.organizationBPName1)[0 to (min([39, sizeOf(payload.organizationBPName1) - 1]))] 
        else 
            "",
    "OrganizationBPName2" : if (sizeOf(payload.organizationBPName1 default "") >= 41) 
            (payload.organizationBPName1)[40 to (min([79, sizeOf(payload.organizationBPName1 default "") - 1]))] 
        else 
            "",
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
            "StreetName": address.streetName,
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
            "CustomerGroup": "",
            "Currency": "USD",
            //"SupplyingPlant": ""
            },
                        {
            "SalesOrganization": "520" ,
            "DistributionChannel": "10",
            "Division": "10",
            "CustomerGroup": "",
            "Currency": "USD",
            //"SupplyingPlant": "520"
            }
        ]
    },
    "to_BuPaIdentification": payload.buPaIdentification map (item) ->{
        "BPIdentificationType": item.bpIdentificationType,
        "BPIdentificationNumber" : item.bpIdentificationNumber
    },
    "ICSMToStudyItem" : payload.icsmToStudyItem map (item) -> {
        "ProtocolID" : item.protocolID,
        "SiteID" : item.siteID,
        "SiteStatus" : item.siteStatus,
        "ContactPerson1Title" : item.contactPerson1Title,
        "ContactPerson1FirstName" : item.contactPerson1FirstName,
        "ContactPerson1LastName" : item.contactPerson1LastName,
        "ContactPerson2Title" : item.contactPerson2Title,
        "ContactPerson2FirstName" : item.contactPerson2FirstName,
        "ContactPerson2LastName" : item.contactPerson2LastName
    }
}