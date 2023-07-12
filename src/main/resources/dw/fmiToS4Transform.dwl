%dw 2.0
import * from dw::core::Strings
output application/json skipNullOn="everywhere"
---
using (data = payload.BusinessPartnerSUITEReplicateRequestMessage)
{
	"BusinessPartnerSUITEReplicateRequestMessage": data map (item,index) -> {
			"MessageHeader": {
			"ID": item.MessageHeader.ID,
			"SenderBusinessSystemID": if(item.BusinessPartner.CategoryCode == "1")"MULE_BPC_FMI" else if(item.BusinessPartner.CategoryCode == "2")"MULE_FMI_HCO" else "",
            "RecipientBusinessSystemID": item.MessageHeader.RecipientBusinessSystemID
	   },
	   "BusinessPartner": {
        "InternalID": item.BusinessPartner.InternalID,
        "ReceiverInternalID": item.BusinessPartner.ReceiverInternalID,
        "CategoryCode": item.BusinessPartner.CategoryCode,
        "NumberRangeIntervalBusinessPartnerGroupCode": item.BusinessPartner.NumberRangeIntervalBusinessPartnerGroupCode,
        "Customer": {
	          "InternalID": item.BusinessPartner.Customer.InternalID,
	          "ReceiverInternalID": item.BusinessPartner.Customer.ReceiverInternalID,
              "MaintenanceProfileCode": if(item.BusinessPartner.NumberRangeIntervalBusinessPartnerGroupCode == "YBPP") "YCPP" else if(item.BusinessPartner.NumberRangeIntervalBusinessPartnerGroupCode == "YB01") "YB01" else "",
	          
	         
	          "AccountingInformation": item.BusinessPartner.Customer.AccountingInformation map (i,j) -> {
	              "CompanyID": if (substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[0]," ") != "") substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[0]," ") else ((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[0],
                  "SortCode": if (substringBefore(((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[6]," ") != "") substringBefore(((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[6]," ") else ((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[6],
                   "AccountingClerkInitialsCode" :  if (substringBefore(((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[7]," ") != "") substringBefore(((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[7]," ") else ((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[7],
	              "GeneralLedgerAccountReference": {
	                "ID":  if (substringBefore(((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[5]," ") != "") substringBefore(((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[5]," ") else ((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[5],
	               },	
	              "CashDiscountTermsCode": i.CashDiscountTermsCode,
	              
	              "CreditMemosPaymentTermsCode": i.CreditMemosPaymentTermsCode,
	              "RecordPaymentHistoryIndicator": "true",
                  "PaymentMethodsCode": if (substringBefore(((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[8]," ") != "") substringBefore(((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[8]," ") else ((vars.companyResponse[vars.CompanyID]) splitBy  ("|"))[8]
	            },
	            "SalesArrangement": item.BusinessPartner.Customer.SalesArrangement map (q,r) -> {
		              "SalesOrganisationID": if (substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[1]," ") != "") substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[1]," ") else ((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[1],
		              "DistributionChannelCode": q.DistributionChannelCode,
		              "DivisionCode": q.DivisionCode,
		              
		              "PricingProcedureDeterminationCode": q.PricingProcedureDeterminationCode,
		              "GroupCode": q.GroupCode,
		              
		              "TransportServiceLevelCode": q.TransportServiceLevelCode,
		              
		              "CurrencyCode": q.CurrencyCode,
		             
		              "AccountAssignmentGroupCode": q.AccountAssignmentGroupCode,
		              "CashDiscountTermsCode": q.CashDiscountTermsCode,
		              "DeliveringPlantID": if (substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[2]," ") != "") substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[2]," ") else ((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[2],
		              
		              "DeliveryTerms": {
			               
			                "Incoterms": {
				                  "ClassificationCode": q.DeliveryTerms.Incoterms.ClassificationCode,
				                 
				                  "TransferLocationName": q.DeliveryTerms.Incoterms.TransferLocationName,
				                  
				                  "Version": q.DeliveryTerms.Incoterms.Version 
				             },
                             "SalesOrderCompleteDeliveryIndicator": q.DeliveryTerms.SalesOrderCompleteDeliveryIndicator
			               
		              },
		              ("PartnerFunctions": [
					    {
		                  "PartyRoleCode": "AG",
		                  "PartyInternalID": q.PartnerFunctions[0].PartyInternalID,
		                  
		                  "DefaultIndicator": q.PartnerFunctions[0].DefaultIndicator
		                },
                        {
		                  "PartyRoleCode": "RE",
		                  "PartyInternalID": q.PartnerFunctions[0].PartyInternalID,
		                 
		                  "DefaultIndicator": q.PartnerFunctions[0].DefaultIndicator
		                },
                        {
		                  "PartyRoleCode": "RG",
		                  "PartyInternalID": q.PartnerFunctions[0].PartyInternalID,
		                  
		                  "DefaultIndicator": q.PartnerFunctions[0].DefaultIndicator
		                },
                        {
		                  "PartyRoleCode": "WE",
		                  "PartyInternalID": q.PartnerFunctions[0].PartyInternalID,
		                
		                  "DefaultIndicator": q.PartnerFunctions[0].DefaultIndicator
		                }])if (item.BusinessPartner.NumberRangeIntervalBusinessPartnerGroupCode == "YBPP" or item.BusinessPartner.NumberRangeIntervalBusinessPartnerGroupCode == "YB01")
		            },
                     "TaxClassification": [ {
					              "TaxCountryCode": if (substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[3]," ") != "") substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[3]," ") else ((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[3],
					              "TaxTypeCode": if (substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[5]," ") != "") substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[5]," ") else ((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[5],
					              "TaxGroupCode": if (substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[4]," ") != "") substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[4]," ") else ((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[4]
					    } ]
		           
			         
					    
            },
            "AddressInformation": item.BusinessPartner.AddressInformation map (a1,b1) -> {
            	   ("ValidityPeriod": {
			              "StartDate": if((item.BusinessPartner.ReceiverInternalID == null) or (item.BusinessPartner.ReceiverInternalID == "")) (now() as Date as String {format: "yyyy-MM-dd"}) else null,
			              "EndDate": "9999-12-31"
			        })if(item.BusinessPartner.ReceiverInternalID == null or item.BusinessPartner.ReceiverInternalID == ""),
					 "AddressUsage": [{
			                "AddressUsageCode": if(b1==0)"XXDEFAULT" else "SHIP_TO",
			                "DefaultIndicator": if(b1==0) false else true,
                            ("ValidityPeriod": {
			                    "StartDate": if((item.BusinessPartner.ReceiverInternalID == null) or (item.BusinessPartner.ReceiverInternalID == "")) (now() as Date as String {format: "yyyy-MM-dd"}) else null,
			                    "EndDate": "9999-12-31"
                            })if(item.BusinessPartner.ReceiverInternalID == null or item.BusinessPartner.ReceiverInternalID == "")
		             }],
					"Address": {
				            "CommunicationPreference": {
				                "CorrespondenceLanguageCode": a1.Address.CommunicationPreference.CorrespondenceLanguageCode,
				             },
                             "OrganisationName": a1.Address.OrganisationName map (k1,l1) -> {
				                 
				                  "Name": {					                  
					                    
					                    "FirstLineName": k1.Name.FirstLineName,
					                    "SecondLineName": k1.Name.SecondLineName
				                  }
				                 
				                },
				             "Email": a1.Address.Email map (e1,f1) -> {				                 
				                  "URI": e1.URI,
				                  "EmailUsage": e1.EmailUsage map (e5,f5) -> {				                       
                                        "DefaultIndicator" : e5.DefaultIndicator
				                    }				                   
				               },				               
				              
				             
				             				              
				              "PostalAddress": a1.Address.PostalAddress map (o1,p1) -> {
					                 
					                  "CountryCode": o1.CountryCode,
					                  "RegionCode": o1.RegionCode,
					                  "CityName": o1.CityName,					               
					                  "AddressRepresentationCode": o1.AddressRepresentationCode,
					                  "DistrictName": o1.DistrictName,
					                  "StreetPostalCode": o1.StreetPostalCode,
					                  "POBoxPostalCode": o1.POBoxPostalCode,
					                  
					                  "StreetName": o1.StreetName,
					                  "StreetPrefixName" : o1.StreetPrefixName,
					                  "StreetSuffixName" : o1.StreetSuffixName,					              
					                  "HouseID": o1.HouseID,					    
					                  "TransportationZoneID":  if (substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[6]," ") != "") substringBefore(((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[6]," ") else ((vars.propertyresponse[vars.CountryCode]) splitBy ("|"))[6]
					                 		                 			                 
				               },				              
				              "Telephone": a1.Address.Telephone map (q1,r1) -> {				          
					                  "Number": {						                    
						                    "SubscriberID": q1.Number.SubscriberID,
						                    "ExtensionID": q1.Number.ExtensionID,
						                    "CountryCode": q1.Number.CountryCode						                  
					                   },					                 
					                  "MobilePhoneNumberIndicator": q1.MobilePhoneNumberIndicator ,					                					                  
					                  "TelephoneUsage": q1.TelephoneUsage map (s1,t1) -> {					                    
						                     
						                      "DefaultIndicator": s1.DefaultIndicator 
					                    },					                  
					             },					              
				               				              
				            }
                  },
                  
                   "Common": item.BusinessPartner.Common map (a2,b2) -> {				           
				            
				            "Organisation": {
                                "Name":{
                                    "FirstLineName": a2.Organisation.Name.FirstLineName,
                                    "SecondLineName": a2.Organisation.Name.SecondLineName,
                                    "ThirdLineName": a2.Organisation.Name.ThirdLineName,
                                    "FourthLineName": a2.Organisation.Name.FourthLineName
                                }
                            },
				            "NaturalPersonIndicator": a2.NaturalPersonIndicator,
                            "KeyWordsText" : a2.KeyWordsText,
				            
				            "Person": {
                                ("NonVerbalCommunicationLanguageCode": "EN")if(item.BusinessPartner.CategoryCode == "1"),
					              "Name": {						                
						                "GivenName": a2.Person.Name.GivenName,						               
						                "FamilyName": a2.Person.Name.FamilyName,						               
						                
					              },
					             
					              "BirthDate": a2.Person.BirthDate,					              
					              "OccupationCode": a2.Person.OccupationCode				
				            },
				           				            
				      },
                      ("Role": [
                        {				          
				            "RoleCode": "FLCU00"				           
                       },
                       {				          
				            "RoleCode": "FLCU01"				           
                       }
                       ])if(item.BusinessPartner.NumberRangeIntervalBusinessPartnerGroupCode == "YBPP" or item.BusinessPartner.NumberRangeIntervalBusinessPartnerGroupCode == "YB01"),
				     
                       "Identification": item.BusinessPartner.Identification map (g2,h2) -> {					           
					            "PartyIdentifierTypeCode": g2.PartyIdentifierTypeCode,
					            "BusinessPartnerID": g2.BusinessPartnerID,
					            
                       },
                    
					   "TaxNumber": item.BusinessPartner.TaxNumber map (k2,l2) -> {					           
					            "CountryCode": k2.CountryCode,
					            "TaxIdentificationNumberTypeCode": k2.TaxIdentificationNumberTypeCode,
					            "PartyTaxID": k2.PartyTaxID,
					            "LONG_PartyTaxID": k2.LONG_PartyTaxID
                       }  
	     }
	}
}
