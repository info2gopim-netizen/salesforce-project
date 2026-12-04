//=========================================================================================================
//       Date: 10/12/2023
//  Developer: Poonam D
//    Purpose: provider search result process logic
//Limitations: N/A
//==========================================================================================================
//                       
// Date       Developer   Update History Tag        Description
//===========================================================================================================
// 10/12/2023 Poonam D           T001               provider search result process logic
//
//=============================================================================================================
public without sharing class DSC_ProviderSearchResult_Cntrlr {
    private DSC_ProviderSearchResult_Cntrlr() {   }

    /*******************************************************************
    Purpose:  Get iprovider search results                                                   
    Parameters: response JSON
    Returns: ProviderSearchResultWrapper
    Throws [Exceptions]: Exception logged                                                
    ********************************************************************/       
    @AuraEnabled    
    public static ProviderSearchResultWrapper getProviderSearchResult(String providerRespns){
        try{
            ProviderSearchResultWrapper prdrSrchRsltWrap = new ProviderSearchResultWrapper();
            List<ProviderSearchData> searchDataList = new List<ProviderSearchData>();
             String responseStr = ' { 	"count": 1, 	"next": 0, 	"previous": 0, 	"results": [ 		{ 			"is_participating_in_total_care": null, 			"provider_id": "BB890000", 			"image_url": null, 			"is_pcp": null, 			"in_network": "false", 			"accept_new_patient": "false", 			"pcp_indicator": "false", 			"ssn": "720952055", 			"provider_locations": [ 				{ 					"facility_locations": { 						"location": { 							"longitude": null, 							"latitude": null, 							"point": null, 							"addresses": [ 								{ 									"id": null, 									"street_name_1": "1576 MERRIT BOULEVARD", 									"street_name_2": "SUITE 16", 									"street_name_3": null, 									"city_name": "Baltimore", 									"county_name": null, 									"county_code": null, 									"zip_code": "21222", 									"state": "MD", 									"address_type": "physical", 									"validation": null 								} 							] 						}, 						"specialties": [ 							{ 								"id": null, 								"name": "16", 								"specialty_description": "OB-GYNECOLOGY" 							} 						], 						"phone_numbers": [ 							{ 								"id": null, 								"phone_number": "4106502191", 								"is_primary": null, 								"type": null 							} 						], 						"fax_numbers": [], 						"emails": [], 						"npi": "1316906290", 						"effective_date": "2008-06-19", 						"termination_date": "4000-01-01", 						"address": { 							"id": null, 							"street_name_1": "1576 MERRIT BOULEVARD", 							"street_name_2": "SUITE 16", 							"street_name_3": null, 							"city_name": "Baltimore", 							"county_name": null, 							"county_code": null, 							"zip_code": "21222", 							"state": "MD", 							"address_type": "physical", 							"validation": null 						} 					}, 					"specialties": [ 						{ 							"id": null, 							"name": "16", 							"specialty_description": "OB-GYNECOLOGY" 						} 					], 					"phone_numbers": [ 						{ 							"id": null, 							"phone_number": "4106502191", 							"is_primary": null, 							"type": null 						} 					], 					"fax_numbers": [], 					"emails": [], 					"effective_date": "08/21/1992", 					"termination_date": "08/21/2000", 					"is_primary": null, 					"address": { 						"id": null, 						"street_name_1": "1576 MERRIT BOULEVARD", 						"street_name_2": "SUITE 16", 						"street_name_3": null, 						"city_name": "Baltimore", 						"county_name": null, 						"county_code": null, 						"zip_code": "21222", 						"state": "MD", 						"address_type": "physical", 						"validation": null 					}, 					 					"accepting_new_patients": null, 					"facility_location": null, 					"location_contacts": [] 				} 			], 			"provider_plans": null, 			"board_certifications": null, 			"provider_service_restrictions": null, 			"primary_specialty": null, 			"medical_groups": null, 			"network_code": null, 			"network_specific_id": null, 			"distance": null, 			"degrees": null, 			"is_pre_approved": null, 			"is_participating_in_pcmh": null, 			"is_credentialed": true, 			"id": "BB890130", 			"name": { 				"first_name": "HANH", 				"last_name": "TRAN", 				"middle_name": "T", 				"prefix": null, 				"suffix": null, 				"full_name": "HANH T TRAN" 			}, 			"network_Details":[ 				{ 					"networkId": "5555", 					"effectiveDate": "10/10/2023", 					"terminationDate": "10/10/2024", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "21", 					"maxAge": "60", 					"genderAccepted": "All", 					"panelClosed": "No" 				}, 				{ 					"networkId": "6666", 					"effectiveDate": "10/10/2023", 					"terminationDate": "10/10/2026", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "21", 					"maxAge": "60", 					"genderAccepted": "All", 					"panelClosed": "No" 				}, 				{ 					"networkId": "77777", 					"effectiveDate": "10/10/2022", 					"terminationDate": "10/10/2027", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "21", 					"maxAge": "68", 					"genderAccepted": "All", 					"panelClosed": "No" 				}, 				{ 					"networkId": "8888", 					"effectiveDate": "10/10/2023", 					"terminationDate": "10/10/2028", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "18", 					"maxAge": "60", 					"genderAccepted": "All", 					"panelClosed": "No" 				}, 				{ 					"networkId": "99999", 					"effectiveDate": "10/10/2021", 					"terminationDate": "10/10/2029", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "21", 					"maxAge": "60", 					"genderAccepted": "All", 					"panelClosed": "No" 				}, 				{ 					"networkId": "8988", 					"effectiveDate": "10/10/2020", 					"terminationDate": "10/10/2028", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "21", 					"maxAge": "60", 					"genderAccepted": "All", 					"panelClosed": "No" 				} 			], 			"gender": "F", 			"npi": "1316906290", 			"tax_id": "720952055", 			"tax_id_updated_date": null, 			"license_number": null, 			"dea_number": null, 			"languages": [ 				{ 					"id": null, 					"code": "30", 					"name": "VIETNAMESE" 				} 			], 			"specialties": [ 				{ 					"is_primary": true, 					"effective_date": "2014-07-01", 					"termination_date": "4000-01-01", 					"id": null, 					"name": "16", 					"specialty_description": "OB-GYNECOLOGY" 				}, 				{ 					"is_primary": true, 					"effective_date": "2014-07-01", 					"termination_date": "2014-12-31", 					"id": null, 					"name": "16", 					"specialty_description": "Radiology" 				}, 				{ 					"is_primary": true, 					"effective_date": "2014-07-01", 					"termination_date": "4000-01-01", 					"id": null, 					"name": "16", 					"specialty_description": "Dermatology" 				}, 				{ 					"is_primary": true, 					"effective_date": "2014-07-01", 					"termination_date": "4000-01-01", 					"id": null, 					"name": "16", 					"specialty_description": "OB-GYNECOLOGY" 				} 			] 		}, 		{ 			"is_participating_in_total_care": null, 			"provider_id": "57870003", 			"image_url": null, 			"is_pcp": null, 			"in_network": "true", 			"accept_new_patient": "false", 			"pcp_indicator": "true", 			"ssn": null, 			"provider_locations": [ 				{ 					"facility_locations": { 						"location": { 							"longitude": null, 							"latitude": null, 							"point": null, 							"addresses": [ 								{ 									"id": null, 									"street_name_1": "9815 Main St Ste 208", 									"street_name_2": "", 									"street_name_3": null, 									"city_name": "Damascus", 									"county_name": null, 									"county_code": null, 									"zip_code": "10872", 									"state": "MD", 									"address_type": "physical", 									"validation": null 								}, 								{ 									"id": null, 									"street_name_1": "504 E Ridgeville Blvd", 									"street_name_2": "st 29", 									"street_name_3": null, 									"city_name": "Mount Airy", 									"county_name": null, 									"county_code": null, 									"zip_code": "20002", 									"state": "MD", 									"address_type": "mailing", 									"validation": null 								}, 								{ 									"id": null, 									"street_name_1": "502 E Ridgeville", 									"street_name_2": "Blvd Ste 10", 									"street_name_3": null, 									"city_name": "Hills Airy", 									"county_name": null, 									"county_code": null, 									"zip_code": "20172", 									"state": "MD", 									"address_type": "physical", 									"validation": null 								} 							] 						}, 						"specialties": [ 							{ 								"id": null, 								"name": "Dermatology", 								"specialty_description": "Dermatology" 							} 						], 						"phone_numbers": [ 							{ 								"id": null, 								"phone_number": "3012534004", 								"is_primary": true, 								"type": null 							} 						], 						"fax_numbers": [], 						"emails": [], 						"npi": "1508816133", 						"effective_date": "08/21/2000", 						"termination_date": "08/21/2010", 						"address": { 							"id": null, 							"street_name_1": "9815 Main St Ste 208", 							"street_name_2": "", 							"street_name_3": null, 							"city_name": "Damascus", 							"county_name": null, 							"county_code": null, 							"zip_code": "20872", 							"state": "MD", 							"address_type": "physical", 							"validation": null 						} 					}, 					"specialties": [ 						{ 							"id": null, 							"name": "Internal Medicine", 							"specialty_description": "Internal Medicine" 						} 					], 					"phone_numbers": [ 						{ 							"id": null, 							"phone_number": "3012534004", 							"is_primary": true, 							"type": null 						} 					], 					"fax_numbers": [], 					"emails": [], 					"effective_date": "08/21/2000", 					"termination_date": "08/21/2010", 					"is_primary": true, 					"address": { 						"id": null, 						"street_name_1": "9815 Main St Ste 208", 						"street_name_2": "", 						"street_name_3": null, 						"city_name": "Damascus", 						"county_name": null, 						"county_code": null, 						"zip_code": "20872", 						"state": "MD", 						"address_type": "physical", 						"validation": null 					}, 					"accepting_new_patients": true, 					"facility_location": null, 					"location_contacts": [] 				} 			], 			"provider_plans": null, 			"board_certifications": null, 			"provider_service_restrictions": null, 			"primary_specialty": null, 			"medical_groups": null, 			"network_code": null, 			"network_specific_id": null, 			"distance": "2.74", 			"degrees": null, 			"is_pre_approved": null, 			"is_participating_in_pcmh": null, 			"is_credentialed": null, 			"id": "SD_p1001927434_501075082", 			"name": { 				"first_name": "Scott", 				"last_name": "Zaft", 				"middle_name": "Valentine", 				"prefix": null, 				"suffix": null, 				"full_name": "Scott Valentine Zaft" 			}, 			"network_Details":[ 				{ 					"networkId": "12345", 					"effectiveDate": "10/10/2023", 					"terminationDate": "10/10/2024", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "21", 					"maxAge": "60", 					"genderAccepted": "M", 					"panelClosed": "No" 				}, 				{ 					"networkId": "11111", 					"effectiveDate": "10/10/2023", 					"terminationDate": "10/10/2029", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "11", 					"maxAge": "60", 					"genderAccepted": "All", 					"panelClosed": "Yes" 				} 			], 			"gender": "M", 			"npi": "1508816133", 			"tax_id": null, 			"tax_id_updated_date": null, 			"license_number": null, 			"dea_number": null, 			"languages": [ 				{ 					"id": null, 					"code": "30", 					"name": "English" 				} 			], 			"specialties": [ 				{ 					"is_primary": null, 					"effective_date": null, 					"termination_date": null, 					"id": null, 					"name": "Internal Medicine", 					"specialty_description": "Internal Medicine" 				} 			] 		}, 		{ 			"is_participating_in_total_care": null, 			"provider_id": "57870003", 			"image_url": null, 			"is_pcp": null, 			"in_network": "false", 			"accept_new_patient": "true", 			"pcp_indicator": "true", 			"ssn": null, 			"provider_locations": [ 				{ 					"facility_locations": { 						"location": { 							"longitude": null, 							"latitude": null, 							"point": null, 							"addresses": [ 								{ 									"id": null, 									"street_name_1": "9815 Main St Ste 208", 									"street_name_2": "", 									"street_name_3": null, 									"city_name": "Damascus", 									"county_name": null, 									"county_code": null, 									"zip_code": "20872", 									"state": "MD", 									"address_type": "physical", 									"validation": null 								}, 								{ 									"id": null, 									"street_name_1": "504 E Ridgeville Blvd", 									"street_name_2": "st 29", 									"street_name_3": null, 									"city_name": "Mount Airy", 									"county_name": null, 									"county_code": null, 									"zip_code": "20872", 									"state": "MD", 									"address_type": "mailing", 									"validation": null 								}, 								{ 									"id": null, 									"street_name_1": "502 E Ridgeville", 									"street_name_2": "Blvd Ste 10", 									"street_name_3": null, 									"city_name": "Hills Airy", 									"county_name": null, 									"county_code": null, 									"zip_code": "20872", 									"state": "MD", 									"address_type": "physical", 									"validation": null 								} 							] 						}, 						"specialties": [ 							{ 								"id": null, 								"name": "Internal Medicine", 								"specialty_description": "Internal Medicine" 							} 						], 						"phone_numbers": [ 							{ 								"id": null, 								"phone_number": "3012534004", 								"is_primary": true, 								"type": null 							} 						], 						"fax_numbers": [], 						"emails": [], 						"npi": "1508816133", 						"effective_date": null, 						"termination_date": null, 						"address": { 							"id": null, 							"street_name_1": "9815 Main St Ste 208", 							"street_name_2": "", 							"street_name_3": null, 							"city_name": "Damascus", 							"county_name": null, 							"county_code": null, 							"zip_code": "20872", 							"state": "MD", 							"address_type": "physical", 							"validation": null 						} 					}, 					"specialties": [ 						{ 							"id": null, 							"name": "Surgeon", 							"specialty_description": "Surgeon" 						} 					], 					"phone_numbers": [ 						{ 							"id": null, 							"phone_number": "3012555504", 							"is_primary": true, 							"type": null 						} 					], 					"fax_numbers": [], 					"emails": [], 					"effective_date": "08/21/2010", 					"termination_date": "08/21/2025", 					"is_primary": true, 					"address": { 						"id": null, 						"street_name_1": "9815 Main St Ste 208", 						"street_name_2": "", 						"street_name_3": null, 						"city_name": "Damascus", 						"county_name": null, 						"county_code": null, 						"zip_code": "20872", 						"state": "MD", 						"address_type": "physical", 						"validation": null 					}, 					"accepting_new_patients": true, 					"facility_location": null, 					"location_contacts": [] 				} 			], 			"provider_plans": null, 			"board_certifications": null, 			"provider_service_restrictions": null, 			"primary_specialty": null, 			"medical_groups": null, 			"network_code": null, 			"network_specific_id": null, 			"distance": "2.74", 			"degrees": null, 			"is_pre_approved": null, 			"is_participating_in_pcmh": null, 			"is_credentialed": null, 			"id": "SD_p1001927434_501075082", 			"name": { 				"first_name": "Jhon", 				"last_name": "Snow", 				"middle_name": "Valentine", 				"prefix": null, 				"suffix": null, 				"full_name": "Jhon Valentine Snow" 			}, 			"network_Details":[ 				{ 					"networkId": "12345", 					"effectiveDate": "10/10/2023", 					"terminationDate": "10/10/2024", 					"medAgreeId": null, 					"prodPrefix": null, 					"minAge": "21", 					"maxAge": "60", 					"genderAccepted": "M", 					"panelClosed": "No" 				} 			], 			"gender": "M", 			"npi": "1508816133", 			"tax_id": null, 			"tax_id_updated_date": null, 			"license_number": null, 			"dea_number": null, 			"languages": [ 				{ 					"id": null, 					"code": "30", 					"name": "English" 				}, 				{ 					"id": null, 					"code": "30", 					"name": "German" 				} 			], 			"specialties": [ 				{ 					"is_primary": null, 					"effective_date": null, 					"termination_date": null, 					"id": null, 					"name": "Internal Medicine", 					"specialty_description": "Internal Medicine" 				}, 				{ 					"is_primary": null, 					"effective_date": null, 					"termination_date": null, 					"id": null, 					"name": "Nurse Practitioner - Family", 					"specialty_description": "Nurse Practitioner - Family" 				} 			] 		} 	], 	"responseContext": { 		"success": true, 		"status": "200 OK", 		"guid": "76a29883-9b64-4438-aff4-c57d171819fe", 		"responseTime": "16 ms", 		"currentTimeStamp": "2023-09-08T09:49:12.007-04:00" 	} }';
            Map<String, Object> wholeResponse = (Map<String, Object>) JSON.deserializeUntyped(responseStr);
            List< Object> result2 = (List<Object>) wholeResponse.get('results');
            Integer counter = 0;
            for (Object dt : result2) {
                ProviderSearchData resutlWrap = new ProviderSearchData();
                Map<String, Object> dateattr = (Map<String, Object>)dt;
                Map<String, Object> name = (Map<String, Object>)dateattr.get('name');
                List<Object> specialtiesList = (List< Object>)dateattr.get('specialties');
                List<Object> providerLocationsList = (List< Object>)dateattr.get('provider_locations');                
                ProviderdiffAddWrap innerAddWrap =   getProviderLocationDetails(providerLocationsList);
                List<Map<String,String>> prvdrAddList = innerAddWrap.providerAddressOptns;
                List<String> provdrSpes = getProviderSpecialities(specialtiesList);
                List<Object> languagesList = (List< Object>)dateattr.get('languages');
                List<String> provdrLang = getProviderLanguage(languagesList);
                List<Object> networkDataList = (List< Object>)dateattr.get('network_Details');
                List<networkTableWrap> networkList = getNetworkTableData(networkDataList);
                Map<String,String> phoneTermEffDtMap =  getPhoneDetails(providerLocationsList);
                resutlWrap.networkTableWrap = networkList;
                resutlWrap.locationCount = prvdrAddList.size();
                resutlWrap.mailingAddress = innerAddWrap.prvdrMailingAdd;
                resutlWrap.physicalAddress = innerAddWrap.prvdrPhysicalAdd ;
                resutlWrap.providerAddressOptns = prvdrAddList;
                resutlWrap.providerLanguage = provdrLang;
                resutlWrap.providerSpeciality = provdrSpes;
                resutlWrap.providerName = String.valueOf(name.get('full_name'));
                resutlWrap.isPrvdrInNetwork = String.valueOf( dateattr.get('in_network')) == 'true' ? true : false;
                resutlWrap.isAcptngNewPatients = String.valueOf( dateattr.get('accept_new_patient')) == 'true' ? true : false;
                resutlWrap.isPcpIndicator = String.valueOf( dateattr.get('pcp_indicator')) == 'true' ? true : false;
                resutlWrap.providerId = String.valueOf( dateattr.get('provider_id')) ;
                resutlWrap.npi = String.valueOf(dateattr.get('npi') );
                resutlWrap.taxId = String.valueOf( dateattr.get('tax_id'));
                resutlWrap.gender = String.valueOf(dateattr.get('gender') );
                resutlWrap.primaryAddress = String.valueOf(dateattr.get('gender')) ;
                resutlWrap.effectiveDate = String.valueOf( phoneTermEffDtMap.get('effectiveDate') );
                resutlWrap.termDate = String.valueOf(phoneTermEffDtMap.get('termDate'));
                resutlWrap.phone = String.valueOf(phoneTermEffDtMap.get('phone'));
                counter = counter+1;
                resutlWrap.dataId = counter;
                resutlWrap.loctnId = 'loc-'+counter;
                resutlWrap.pagintnDataId = 'pag-'+counter;
                resutlWrap.comboxId = 'comb-'+counter;
                resutlWrap.locationPlchldr = 'Locations - '+prvdrAddList.size();
                resutlWrap.networkRecordCount = networkList.size();
                searchDataList.add(resutlWrap);
            }

            prdrSrchRsltWrap.providerSearchData = searchDataList;
            return prdrSrchRsltWrap;
        }catch(Exception ex){            
         //   PE_Logger.logException(ex, 'DSC_ProviderSearchResult_Cntrlr - Get Provider Result is failed', null, null);
           // PE_Logger.log();
            throw ex;
        }
    }

    /*******************************************************************
    Purpose:  Get provider Specialities Details                                                    
    Parameters: List<Object> specialtiesList
    Returns: List<String>
    Throws [Exceptions]: Exception logged                                                
    ********************************************************************/
    private static List<String> getProviderSpecialities(List<Object> specialtiesList){
        List<String> prvdrSpesList = new List<String>();
        for (Object specObj : specialtiesList) {
            Map<String, Object> providerSpesMap = (Map<String, Object>)specObj;
            String providerSpes = String.valueOf(providerSpesMap.get('specialty_description'));
            if(prvdrSpesList.size() < 2){
            prvdrSpesList.add(providerSpes);
            }else{
                break;
            }
        }
        return prvdrSpesList;
    }

    /*******************************************************************
    Purpose:  Get provider Languages                                                   
    Parameters: List<Object> languagesList
    Returns: List<String>
    Throws [Exceptions]: Exception logged                                                
    ********************************************************************/
    private static List<String> getProviderLanguage(List<Object> languagesList){
        List<String> prvdrLanguageList = new List<String>();
        for (Object specObj : languagesList) {
            Map<String, Object> providerSpesMap = (Map<String, Object>)specObj;
            String providerLng = String.valueOf(providerSpesMap.get('name'));            
            prvdrLanguageList.add(providerLng);
           
        }
        return prvdrLanguageList;
    }

    /*******************************************************************
    Purpose:  Get provider network table details                                                    
    Parameters: List<Object> networkList
    Returns: List<NetworkTableWrap>
    Throws [Exceptions]: Exception logged                                                
    ********************************************************************/
    private static List<NetworkTableWrap> getNetworkTableData(List<Object> networkList){
        List<NetworkTableWrap> netwrkTableData = new List<NetworkTableWrap>();
        for (Object specObj : networkList) {
            NetworkTableWrap wrapData = new NetworkTableWrap();
            Map<String, Object> providerSpesMap = (Map<String, Object>)specObj;
            wrapData.effectiveDate = String.valueOf(providerSpesMap.get('effectiveDate'));
            wrapData.genderAccepted = String.valueOf(providerSpesMap.get('genderAccepted'));
            wrapData.maxAge = String.valueOf(providerSpesMap.get('maxAge'));
            wrapData.medAgreeId = String.valueOf(providerSpesMap.get('medAgreeId'));
            wrapData.minAge = String.valueOf(providerSpesMap.get('minAge'));
            wrapData.networkId = String.valueOf(providerSpesMap.get('networkId'));
            wrapData.panelClosed = String.valueOf(providerSpesMap.get('genderAccepted'));
            wrapData.prodPrefix = String.valueOf(providerSpesMap.get('prodPrefix'));
            wrapData.terminationDate = String.valueOf(providerSpesMap.get('terminationDate'));            
            netwrkTableData.add(wrapData);           
        }
        return netwrkTableData;
    }

    /*******************************************************************
    Purpose:  Get provider phone, termination and effective dates                                                   
    Parameters: List<Object> providerLocationList
    Returns: Map<String,String>
    Throws [Exceptions]: Exception logged                                                
    ********************************************************************/
    private static  Map<String,String> getPhoneDetails(List<Object> providerLocationList){
        Map<String,String> phoneDatesMap = new Map<String,String>();
        String phoneNumber;
        for (Object locObj : providerLocationList) {
            Map<String, Object> providerLocMap = (Map<String, Object>)locObj;
            List< Object> phonedList = (List< Object>)providerLocMap.get('phone_numbers');
            for(object phoneRec: phonedList){
                Map<String, Object> phoneRecMap = (Map<String, Object>)phoneRec; 
                phoneNumber = String.valueOf(phoneRecMap.get('phone_number'));
            }
            String prdrEffectiveDate = String.valueOf(providerLocMap.get('effective_date'));
            String prvdrTermDate = String.valueOf(providerLocMap.get('termination_date'));
            phoneDatesMap.put('phone', phoneNumber);
            phoneDatesMap.put('effectiveDate', prdrEffectiveDate);
            phoneDatesMap.put('termDate', prvdrTermDate);

        }
        return phoneDatesMap;
    }

    /*******************************************************************
    Purpose:  Get Provider facility locations                                                    
    Parameters: List<Object> providerLocationList
    Returns: wrapper - ProviderdiffAddWrap 
    Throws [Exceptions]: Exception logged                                                
    ********************************************************************/
    private static ProviderdiffAddWrap getProviderLocationDetails(List<Object> providerLocationList){
        ProviderdiffAddWrap innerAddErap = new ProviderdiffAddWrap();
        List<Map<String,String>> listOfAddMapOptn = new List<Map<String,String>>();
        ProviderAddressData prvdrMailingAddTemp = new ProviderAddressData();
         ProviderAddressData prvdrPhysicalAddTemp = new ProviderAddressData();
        List<String> provAddList = new List<String>();
        for (Object locObj : providerLocationList) {
            Map<String, Object> providerLocMap = (Map<String, Object>)locObj;
            Map<String, Object> facilityAddMap = (Map<String, Object>)providerLocMap.get('facility_locations');
            Map<String, Object> facilityLocAddMap = (Map<String, Object>)facilityAddMap.get('location');
            List<Object> facilityAddList = (List< Object>)facilityLocAddMap.get('addresses');
           
            for(object addRec: facilityAddList){
                Map<String, Object> addRecMap = (Map<String, Object>)addRec;                
                Map<String,String> addOptnsMap = new Map<String,String>();
                String fullAddress = String.valueOf(addRecMap.get('street_name_1'));
                 fullAddress = fullAddress +' '+ String.valueOf(addRecMap.get('street_name_2'));
                 fullAddress = fullAddress + ', '+ String.valueOf(addRecMap.get('city_name'));
                 fullAddress = fullAddress + ', '+ String.valueOf(addRecMap.get('state'));
                 fullAddress = fullAddress + ', ' + String.valueOf(addRecMap.get('zip_code'));
                 addOptnsMap.put('label',fullAddress);
                 addOptnsMap.put('value',fullAddress);
                 listOfAddMapOptn.add(addOptnsMap);
                 provAddList.add(fullAddress);
                 if(String.valueOf(addRecMap.get('address_type')) == 'physical'){
                    prvdrPhysicalAddTemp.street1 = String.valueOf(addRecMap.get('street_name_1'));
                    prvdrPhysicalAddTemp.street2 = String.valueOf(addRecMap.get('street_name_2'));
                    prvdrPhysicalAddTemp.city = String.valueOf(addRecMap.get('city_name')); 
                    prvdrPhysicalAddTemp.state = String.valueOf(addRecMap.get('state'));
                    prvdrPhysicalAddTemp.zipcode = String.valueOf(addRecMap.get('zip_code'));
                 }
                 if(String.valueOf(addRecMap.get('address_type')) == 'mailing'){
                    prvdrMailingAddTemp.street1 = String.valueOf(addRecMap.get('street_name_1'));
                    prvdrMailingAddTemp.street2 = String.valueOf(addRecMap.get('street_name_2'));
                    prvdrMailingAddTemp.city = String.valueOf(addRecMap.get('city_name')); 
                    prvdrMailingAddTemp.state = String.valueOf(addRecMap.get('state'));
                    prvdrMailingAddTemp.zipcode = String.valueOf(addRecMap.get('zip_code'));
                 }
            }
        }
        innerAddErap.prvdrMailingAdd = prvdrMailingAddTemp;
        innerAddErap.prvdrPhysicalAdd = prvdrPhysicalAddTemp;
        innerAddErap.providerAddressOptns = listOfAddMapOptn;
        return innerAddErap;
    }  




    /*******************************************************************
    Purpose:  Purpose:  Wrapper to store all provider                                                 
    ********************************************************************/ 
    public class ProviderSearchResultWrapper{
        @AuraEnabled public List<ProviderSearchData> providerSearchData;       
    }

    /*******************************************************************
    Purpose:  Purpose:  Wrapper to store provider data                                             
    ********************************************************************/
    public class ProviderSearchData{
        @AuraEnabled public String providerName;
        @AuraEnabled public Boolean isPrvdrInNetwork;
        @AuraEnabled public Boolean isAcptngNewPatients;
        @AuraEnabled public Boolean isPcpIndicator;
        @AuraEnabled public Integer locationCount;
        @AuraEnabled public String providerId;
        @AuraEnabled public String npi;
        @AuraEnabled public String taxId;
        @AuraEnabled public String gender;
        @AuraEnabled public String specialities;
        @AuraEnabled public String primaryAddress;
        @AuraEnabled public String effectiveDate;
        @AuraEnabled public String termDate;
        @AuraEnabled public String phone;
        @AuraEnabled public List<String> facilityAddress;
        @AuraEnabled public List<Map<String,String>> facilitySpeciality;
        @AuraEnabled public List<String> providerSpeciality;
        @AuraEnabled public List<String> providerLanguage;
        @AuraEnabled public Integer dataId;
        @AuraEnabled public String loctnId;
        @AuraEnabled public String locationPlchldr;
        @AuraEnabled public String comboxId;
        @AuraEnabled public String pagintnDataId;
        @AuraEnabled public Integer networkRecordCount;
        @AuraEnabled public List<Map<String,String>> providerAddressOptns;
        @AuraEnabled public List<String> prvdrMailingAdd;
        @AuraEnabled public List<String> prvdrPracticeAdd;
        @AuraEnabled public List<Map<String,ProviderAddressData>> providerAddressData;
        @AuraEnabled public List<NetworkTableWrap> networkTableWrap;
        @AuraEnabled public ProviderAddressData mailingAddress;
        @AuraEnabled public ProviderAddressData physicalAddress;       
    }

    /*******************************************************************
    Purpose:  Purpose:  Wrapper to store provider Netwrok data                                               
    ********************************************************************/
    public class NetworkTableWrap{
        @AuraEnabled public String networkId;
        @AuraEnabled public String effectiveDate;
        @AuraEnabled public String terminationDate;
        @AuraEnabled public String medAgreeId;
        @AuraEnabled public String prodPrefix;
        @AuraEnabled public String minAge;
        @AuraEnabled public String maxAge;
        @AuraEnabled public String genderAccepted;
        @AuraEnabled public String panelClosed;
    }

    /*******************************************************************
    Purpose:  Wrapper to store provider addresses data                                              
    ********************************************************************/
    public class ProviderAddressData{
        @AuraEnabled public String street1;
        @AuraEnabled public String street2;
        @AuraEnabled public String city;
        @AuraEnabled public String state;
        @AuraEnabled public String zipcode;
        @AuraEnabled public String addType;
    }

    /*******************************************************************
    Purpose:  Wrapper to store provider multiple addresses                                                  
                                                   
    ********************************************************************/
    public class ProviderdiffAddWrap{
        @AuraEnabled public List<Map<String,String>> providerAddressOptns;
        @AuraEnabled public ProviderAddressData prvdrMailingAdd;
        @AuraEnabled public ProviderAddressData prvdrPhysicalAdd;
    }

}