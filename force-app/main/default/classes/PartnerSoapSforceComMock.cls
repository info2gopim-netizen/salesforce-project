@isTest
global class PartnerSoapSforceComMock implements WebServiceMock {
    
    public String mockType;
    global PartnerSoapSforceComMock(final String type){
        this.mockType = type;
    }
    global void doInvoke(
        Object stub,
        Object request,
        Map<String, Object> response,
        String endpoint,
        String soapAction,
        String requestName,
        String responseNS,
        String responseName,
        String responseType) {
            if(mockType == 'describeSearchScopeOrder'){
                partnerSoapSforceCom.describeSearchScopeOrderResponse_element response_x = new partnerSoapSforceCom.describeSearchScopeOrderResponse_element();
                List<partnerSoapSforceCom.DescribeSearchScopeOrderResult> searchResult = new List<partnerSoapSforceCom.DescribeSearchScopeOrderResult>();
                response_x.result = searchResult;
                response.put('response_x', response_x); 
            } else if(mockType == 'logout'){
                partnerSoapSforceCom.logoutResponse_element logout_response_x = new  partnerSoapSforceCom.logoutResponse_element();
                response.put('response_x', logout_response_x); 
            } else if(mockType == 'describeDataCategoryMappings'){
                partnerSoapSforceCom.describeDataCategoryMappingsResponse_element response_dataCatMap = new partnerSoapSforceCom.describeDataCategoryMappingsResponse_element();
                List<partnerSoapSforceCom.DescribeDataCategoryMappingResult> listDataCat = new List<partnerSoapSforceCom.DescribeDataCategoryMappingResult>();
                response_dataCatMap.result = listDataCat;
                response.put('response_x', response_dataCatMap); 
            }  else if(mockType == 'invalidateSessions'){
                partnerSoapSforceCom.invalidateSessionsResponse_element response_IS = new partnerSoapSforceCom.invalidateSessionsResponse_element();
                List<partnerSoapSforceCom.InvalidateSessionsResult> listIS = new List<partnerSoapSforceCom.InvalidateSessionsResult>();
                response_IS.result = listIS;
                response.put('response_x', response_IS); 
            }   else if(mockType == 'merge_x'){
                partnerSoapSforceCom.mergeResponse_element merge_response = new partnerSoapSforceCom.mergeResponse_element();
                List<partnerSoapSforceCom.MergeResult> listMerge = new List<partnerSoapSforceCom.MergeResult>();
                merge_response.result = listMerge;
                response.put('response_x', merge_response); 
            }   else if(mockType == 'describeSearchLayouts'){
                partnerSoapSforceCom.describeSearchLayoutsResponse_element searchrslt_response = new partnerSoapSforceCom.describeSearchLayoutsResponse_element();
                List<partnerSoapSforceCom.DescribeSearchLayoutResult> listDesSearRslt = new List<partnerSoapSforceCom.DescribeSearchLayoutResult>();
                searchrslt_response.result = listDesSearRslt;
                response.put('response_x', searchrslt_response); 
            }  
            else if(mockType == 'create'){
                partnerSoapSforceCom.createResponse_element createResponse_element = new partnerSoapSforceCom.createResponse_element();
                List<partnerSoapSforceCom.SaveResult> listSaveResult = new List<partnerSoapSforceCom.SaveResult>();
                createResponse_element.result = listSaveResult;
                response.put('response_x', createResponse_element); 
            }  
            else if(mockType == 'describeSoftphoneLayout'){
                partnerSoapSforceCom.describeSoftphoneLayoutResponse_element softphoneLayoutResponse = new partnerSoapSforceCom.describeSoftphoneLayoutResponse_element();
                partnerSoapSforceCom.DescribeSoftphoneLayoutResult objSoftphoneLayoutResult = new partnerSoapSforceCom.DescribeSoftphoneLayoutResult();
                softphoneLayoutResponse.result = objSoftphoneLayoutResult;
                response.put('response_x', softphoneLayoutResponse); 
            }  
            else if(mockType == 'resetPassword'){
                partnerSoapSforceCom.resetPasswordResponse_element resetPasswordResponse_element = new partnerSoapSforceCom.resetPasswordResponse_element();
                partnerSoapSforceCom.ResetPasswordResult resetPasswordResult = new partnerSoapSforceCom.ResetPasswordResult();
                resetPasswordResponse_element.result = resetPasswordResult;
                response.put('response_x', resetPasswordResponse_element); 
            } 
            else if(mockType == 'setPassword'){
                partnerSoapSforceCom.setPasswordResponse_element setPasswordResponse_element = new partnerSoapSforceCom.setPasswordResponse_element();
                partnerSoapSforceCom.SetPasswordResult setPasswordResult = new partnerSoapSforceCom.SetPasswordResult();
                setPasswordResponse_element.result = setPasswordResult;
                response.put('response_x', setPasswordResponse_element); 
            } else if(mockType == 'retrieveQuickActionTemplates'){
                partnerSoapSforceCom.retrieveQuickActionTemplatesResponse_element retrieveQuickActionResp = new partnerSoapSforceCom.retrieveQuickActionTemplatesResponse_element();
                List<partnerSoapSforceCom.QuickActionTemplateResult> actionTemplateResult = new List<partnerSoapSforceCom.QuickActionTemplateResult>();
                retrieveQuickActionResp.result = actionTemplateResult;
                response.put('response_x', retrieveQuickActionResp); 
            } else if(mockType == 'getServerTimestamp'){
                partnerSoapSforceCom.getServerTimestampResponse_element getServerTimestampResponse = new  partnerSoapSforceCom.getServerTimestampResponse_element();
                partnerSoapSforceCom.GetServerTimestampResult setPasswordResult = new partnerSoapSforceCom.GetServerTimestampResult();
                getServerTimestampResponse.result = setPasswordResult;
                response.put('response_x', getServerTimestampResponse); 
            }  else if(mockType == 'describeSObject'){
                partnerSoapSforceCom.describeSObjectResponse_element describeSObjectResponse = new  partnerSoapSforceCom.describeSObjectResponse_element();
                partnerSoapSforceCom.DescribeSObjectResult describeSObjectResult = new partnerSoapSforceCom.DescribeSObjectResult();
                describeSObjectResponse.result = describeSObjectResult;
                response.put('response_x', describeSObjectResponse); 
            }  else if(mockType == 'describeVisualForce'){
                partnerSoapSforceCom.describeVisualForceResponse_element describeVisualForceResponse = new  partnerSoapSforceCom.describeVisualForceResponse_element();
                partnerSoapSforceCom.DescribeVisualForceResult describeVisualForceResult = new partnerSoapSforceCom.DescribeVisualForceResult();
                describeVisualForceResponse.result = describeVisualForceResult;
                response.put('response_x', describeVisualForceResponse); 
            }  else if(mockType == 'renderStoredEmailTemplate'){
                partnerSoapSforceCom.renderStoredEmailTemplateResponse_element renderStoredEmailTemplateResponse = new  partnerSoapSforceCom.renderStoredEmailTemplateResponse_element();
                partnerSoapSforceCom.RenderStoredEmailTemplateResult renderStoredEmailTemplateResult = new partnerSoapSforceCom.RenderStoredEmailTemplateResult();
                renderStoredEmailTemplateResponse.result = renderStoredEmailTemplateResult;
                response.put('response_x', renderStoredEmailTemplateResponse); 
            }  else if(mockType == 'executeListView'){
                partnerSoapSforceCom.executeListViewResponse_element executeListViewResponse = new  partnerSoapSforceCom.executeListViewResponse_element();
                partnerSoapSforceCom.ExecuteListViewResult executeListViewResult = new partnerSoapSforceCom.ExecuteListViewResult();
                executeListViewResponse.result = executeListViewResult;
                response.put('response_x', executeListViewResponse); 
            }  else if(mockType == 'findDuplicatesByIds'){
                partnerSoapSforceCom.findDuplicatesByIdsResponse_element findDuplicatesByIds = new  partnerSoapSforceCom.findDuplicatesByIdsResponse_element();
                List<partnerSoapSforceCom.FindDuplicatesResult> findDuplicatesResult = new List<partnerSoapSforceCom.FindDuplicatesResult>();
                findDuplicatesByIds.result = findDuplicatesResult;
                response.put('response_x', findDuplicatesByIds); 
            }   else if(mockType == 'describeNouns'){
                partnerSoapSforceCom.describeNounsResponse_element describeNounsResponse = new  partnerSoapSforceCom.describeNounsResponse_element();
                List<partnerSoapSforceCom.DescribeNounResult> listDescribeNounResult = new List<partnerSoapSforceCom.DescribeNounResult>();
                describeNounsResponse.result = listDescribeNounResult;
                response.put('response_x', describeNounsResponse); 
            }   else if(mockType == 'deleteByExample'){
                partnerSoapSforceCom.deleteByExampleResponse_element deleteByExampleResponse = new  partnerSoapSforceCom.deleteByExampleResponse_element();
                List<partnerSoapSforceCom.DeleteByExampleResult> deleteByExampleResult = new List<partnerSoapSforceCom.DeleteByExampleResult>();
                deleteByExampleResponse.result = deleteByExampleResult;
                response.put('response_x', deleteByExampleResponse); 
            } else if(mockType == 'describeTheme'){
                partnerSoapSforceCom.describeThemeResponse_element describeThemeResponse = new  partnerSoapSforceCom.describeThemeResponse_element();
                partnerSoapSforceCom.DescribeThemeResult describeThemeResult = new partnerSoapSforceCom.DescribeThemeResult();
                describeThemeResponse.result = describeThemeResult;
                response.put('response_x', describeThemeResponse); 
            } else if(mockType == 'retrieve_x'){
                partnerSoapSforceCom.retrieveResponse_element retrieveResponse = new  partnerSoapSforceCom.retrieveResponse_element();
                List<sobjectPartnerSoapSforceCom.sObject_x> listSObject = new List<sobjectPartnerSoapSforceCom.sObject_x>();
                retrieveResponse.result = listSObject;
                response.put('response_x', retrieveResponse); 
            }else if(mockType == 'undelete_x'){
                partnerSoapSforceCom.undeleteResponse_element undeleteResponse = new  partnerSoapSforceCom.undeleteResponse_element();
                List<partnerSoapSforceCom.UndeleteResult> undeleteResult = new List<partnerSoapSforceCom.UndeleteResult>();
                undeleteResponse.result = undeleteResult;
                response.put('response_x', undeleteResponse); 
            }
            else if(mockType == 'describeKnowledgeSettings'){
                partnerSoapSforceCom.describeKnowledgeSettingsResponse_element describeKnowledgeSettingsResponse = new  partnerSoapSforceCom.describeKnowledgeSettingsResponse_element();
                partnerSoapSforceCom.KnowledgeSettings knowledgeSettings = new partnerSoapSforceCom.KnowledgeSettings();
                describeKnowledgeSettingsResponse.result = knowledgeSettings;
                response.put('response_x', describeKnowledgeSettingsResponse);  
            }
            else if(mockType == 'describeSObjects'){
                partnerSoapSforceCom.describeSObjectsResponse_element describeSObjectsResponse = new  partnerSoapSforceCom.describeSObjectsResponse_element();
                List<partnerSoapSforceCom.DescribeSObjectResult> describeSObjectResult = new List<partnerSoapSforceCom.DescribeSObjectResult>();
                describeSObjectsResponse.result = describeSObjectResult;
                response.put('response_x', describeSObjectsResponse);    
            }
            else if(mockType == 'performQuickActions'){
                partnerSoapSforceCom.performQuickActionsResponse_element performQuickActionsResponse = new  partnerSoapSforceCom.performQuickActionsResponse_element();
                List<partnerSoapSforceCom.PerformQuickActionResult> performQuickActionResult = new List<partnerSoapSforceCom.PerformQuickActionResult>();
                performQuickActionsResponse.result = performQuickActionResult;
                response.put('response_x', performQuickActionsResponse);   
            }
            else if(mockType == 'describeQuickActions'){
                partnerSoapSforceCom.describeQuickActionsResponse_element describeQuickActionsResponse = new  partnerSoapSforceCom.describeQuickActionsResponse_element();
                List<partnerSoapSforceCom.DescribeQuickActionResult> describeQuickActionResult = new List<partnerSoapSforceCom.DescribeQuickActionResult>();
                describeQuickActionsResponse.result = describeQuickActionResult;
                response.put('response_x', describeQuickActionsResponse);   
            }
            else if(mockType == 'query'){
                partnerSoapSforceCom.queryResponse_element queryRespon = new  partnerSoapSforceCom.queryResponse_element();
                partnerSoapSforceCom.QueryResult queryResult = new partnerSoapSforceCom.QueryResult();
                queryRespon.result = queryResult;
                response.put('response_x', queryRespon);   
            } else if(mockType == 'upsert_x'){
                partnerSoapSforceCom.upsertResponse_element upsertResponse = new  partnerSoapSforceCom.upsertResponse_element();
                List<partnerSoapSforceCom.UpsertResult> upsertResult = new List<partnerSoapSforceCom.UpsertResult>();
                upsertResponse.result = upsertResult;
                response.put('response_x', upsertResponse);   
            }
            else if(mockType == 'renderEmailTemplate'){
                partnerSoapSforceCom.renderEmailTemplateResponse_element renderEmailTemplateResponse = new  partnerSoapSforceCom.renderEmailTemplateResponse_element();
                List<partnerSoapSforceCom.RenderEmailTemplateResult> renderEmailTemplateResult = new List<partnerSoapSforceCom.RenderEmailTemplateResult>();
                renderEmailTemplateResponse.result = renderEmailTemplateResult;
                response.put('response_x', renderEmailTemplateResponse);   
            }  else if(mockType == 'describeQuickActionsForRecordType'){
                partnerSoapSforceCom.describeQuickActionsForRecordTypeResponse_element describeQARResponse = new  partnerSoapSforceCom.describeQuickActionsForRecordTypeResponse_element();
                List<partnerSoapSforceCom.DescribeQuickActionResult> describeQuickActionResult = new List<partnerSoapSforceCom.DescribeQuickActionResult>();
                describeQARResponse.result = describeQuickActionResult;
                response.put('response_x', describeQARResponse);   
            }
            
        }
}