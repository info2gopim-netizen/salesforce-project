public class CommunityTableController {
       @AuraEnabled(cacheable=true)
    public static List<Renown_CPQ_communityQuoteFilterConfig__c> getFilters(String urlPageApiName){
            List<Renown_CPQ_communityQuoteFilterConfig__c> filters  = Renown_CPQ_communityQuoteFilterConfig__c.getAll().values();
            List<Renown_CPQ_communityQuoteFilterConfig__c> resultFilters  = new List<Renown_CPQ_communityQuoteFilterConfig__c>();
             system.debug('resultFilters'+ filters);
            for(Renown_CPQ_communityQuoteFilterConfig__c filter: filters){
                if(filter.Renown_CPQ_PageAPIName__c == urlPageApiName){
                    resultFilters.add(filter);
                }
            }
        system.debug('resultFilters'+resultFilters);
            return resultFilters;
    }

    @AuraEnabled(cacheable=true)
    public static Map<String, String> getRecordTypes(String[] recordTypes, String[] objectList){
        try {
            Map<String,String> dropDownValues = new Map<String,String>();
            for(RecordType r:[SELECT Name,DeveloperName FROM RecordType WHERE sObjectType in :objectList AND Name in :recordTypes]){
                System.debug(r);
                dropDownValues.put(r.Name,r.DeveloperName);
            }
            
            return dropDownValues;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<sObject> getSObject(String objectName,String filters,String[] fields){
        
        String query='SELECT Id,RecordType.DeveloperName,';
        string s = '';
        for (String r : fields) s += '\n' + r;
        for(String field: fields){
            query+=field+',';
        }
        query = query.removeEnd(',');
        if(filters != 'no'){
            query+= ' FROM '+objectName+' WHERE '+filters;
        } else {
            query+=' FROM '+objectName;
        }
        try { 
            System.debug('@@@ getSObject query: '+query);
            return database.query(query);
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<Renown_CPQ_CommunityQuoteViewConfig__c> getColumns(String urlPageApiName){
        List<Renown_CPQ_CommunityQuoteViewConfig__c> views = Renown_CPQ_CommunityQuoteViewConfig__c.getAll().values();
        List<Renown_CPQ_CommunityQuoteViewConfig__c> resultViews = new List<Renown_CPQ_CommunityQuoteViewConfig__c>();
        for(Renown_CPQ_CommunityQuoteViewConfig__c filter: views){
            if(filter.Renown_CPQ_PageAPIName__c == urlPageApiName){
                resultViews.add(filter);
            }
        }
        System.debug('@@@ getColumns: '+resultViews.size()+' values: '+resultViews);
        return resultViews;
    }
    
   /* @AuraEnabled(cacheable=true)
    public static Map<String,String> getSavedOmniscripts(String[] idList){
        try{
            Map<String,String> omniList = new Map<String,String>();
            for(vlocity_ins__OmniScriptInstance__c omniInstance:[SELECT Id,vlocity_ins__ObjectId__c,vlocity_ins__OmniScriptType__c,vlocity_ins__OmniScriptSubType__c,vlocity_ins__OmniScriptLanguage__c FROM vlocity_ins__OmniScriptInstance__c WHERE vlocity_ins__ObjectId__c in :idList Order By CreatedDate ASC]){
                if(omniInstance.vlocity_ins__OmniScriptType__c =='SGQuote'){
                    omniList.put(omniInstance.vlocity_ins__ObjectId__c,'small-group-quote?vlocity_ins__target=c:'+omniInstance.vlocity_ins__OmniScriptType__c+omniInstance.vlocity_ins__OmniScriptSubType__c+omniInstance.vlocity_ins__OmniScriptLanguage__c+'&c__layout=newport&c__instanceId='+omniInstance.Id);
                }
                if(omniInstance.vlocity_ins__OmniScriptType__c =='IFPEnrollment'){
                    omniList.put(omniInstance.vlocity_ins__ObjectId__c,'individual-and-family-enrollment?vlocity_ins__target=c:'+omniInstance.vlocity_ins__OmniScriptType__c+omniInstance.vlocity_ins__OmniScriptSubType__c+omniInstance.vlocity_ins__OmniScriptLanguage__c+'&c__layout=newport&c__instanceId='+omniInstance.Id);
                }
                if(omniInstance.vlocity_ins__OmniScriptType__c == 'SGRenewals'){
                    omniList.put(omniInstance.vlocity_ins__ObjectId__c,'small-group-renewals?vlocity_ins__target=c:'+omniInstance.vlocity_ins__OmniScriptType__c+omniInstance.vlocity_ins__OmniScriptSubType__c+omniInstance.vlocity_ins__OmniScriptLanguage__c+'&c__layout=newport&c__instanceId='+omniInstance.Id);
                }
                if(omniInstance.vlocity_ins__OmniScriptType__c == 'SGEnrollment'){
                    omniList.put(omniInstance.vlocity_ins__ObjectId__c,'small-group-enrollment?vlocity_ins__target=c:'+omniInstance.vlocity_ins__OmniScriptType__c+omniInstance.vlocity_ins__OmniScriptSubType__c+omniInstance.vlocity_ins__OmniScriptLanguage__c+'&c__layout=newport&c__instanceId='+omniInstance.Id);
                }
                if(omniInstance.vlocity_ins__OmniScriptType__c == 'SCPEnrollment'){
                    omniList.put(omniInstance.vlocity_ins__ObjectId__c,'scp-enrollment?vlocity_ins__target=c:'+omniInstance.vlocity_ins__OmniScriptType__c+omniInstance.vlocity_ins__OmniScriptSubType__c+omniInstance.vlocity_ins__OmniScriptLanguage__c+'&c__layout=newport&c__instanceId='+omniInstance.Id);
                }
                if(omniInstance.vlocity_ins__OmniScriptType__c == 'RenewalsIFPEnrollment'){
                    omniList.put(omniInstance.vlocity_ins__ObjectId__c,'individual-and-family-renewals?vlocity_ins__target=c:'+omniInstance.vlocity_ins__OmniScriptType__c+omniInstance.vlocity_ins__OmniScriptSubType__c+omniInstance.vlocity_ins__OmniScriptLanguage__c+'&c__layout=newport&c__instanceId='+omniInstance.Id);
                }
                if(omniInstance.vlocity_ins__OmniScriptType__c == 'RenewalsSCPEnrollment'){
                    omniList.put(omniInstance.vlocity_ins__ObjectId__c,'scp-enrollment-renewals?vlocity_ins__target=c:'+omniInstance.vlocity_ins__OmniScriptType__c+omniInstance.vlocity_ins__OmniScriptSubType__c+omniInstance.vlocity_ins__OmniScriptLanguage__c+'&c__layout=newport&c__instanceId='+omniInstance.Id);
                }
            }
            return omniList;
        }catch(Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    } */
    
}