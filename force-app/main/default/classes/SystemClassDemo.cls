public class SystemClassDemo {
    
    public static void getOrgLimits(){
        
        Map<String,System.OrgLimit> limitsMap = OrgLimits.getMap();
        for(String strLimitName:limitsMap.keySet()) {
            System.debug('Limit Name ==> ' +strLimitName);
        }
        
        List<System.OrgLimit> limits = OrgLimits.getAll();
        for (System.OrgLimit aLimit: limits) {
            System.debug('Limit Name  ' + aLimit.getName());
        }
        
        
        Map<String,System.OrgLimit> limitsMapObj = OrgLimits.getMap();
        System.OrgLimit workFlowLimit = limitsMapObj.get('DailyWorkflowEmails');
        System.OrgLimit massEmailLimit = limitsMapObj.get('MassEmail');
        
        // Max and ussage limit values of workFlowLimit
        System.debug('Usage Value: ' + workFlowLimit.getValue());
        System.debug('Maximum Limit: ' + workFlowLimit.getLimit());
        
        // Max and ussage limit values of MassEmail
        System.debug('Usage Value: ' + massEmailLimit.getValue());
        System.debug('Maximum Limit: ' + massEmailLimit.getLimit());
    }
    
    
}