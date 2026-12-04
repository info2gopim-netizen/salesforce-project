public inherited sharing class UtilityClass {
    public static List<sObject> queryObjects(String theObject, List<String> theFields, List<String> theFilters, String sortField, String sortOrder) {
        String theQuery = 'SELECT ' + string.join(theFields, ',');
        theQuery += ' FROM ' + theObject;
        boolean firstFilter = true;
        for (String filter : theFilters) { //loop through the filters
            String clauseToUse = (firstFilter) ? ' WHERE ' : ' AND '; //get the right clause
            filter = filter.trim();
            filter = filter.replaceAll('(\\s+)', ' ');  //remove white spaces
            theQuery += clauseToUse + filter;  //add the filter to the query
            firstFilter = false;  //changes the filter clause
        }
        if(!String.isEmpty(sortField)) {
            theQuery += ' ORDER BY ' + sortField;
            if(!String.isEmpty(sortOrder)) {
                theQuery += ' ' + sortOrder;
            }
        }
        String theQueryResult = string.escapeSingleQuotes(theQuery);  //escapes the string
        return database.query(theQueryResult);
    }
    
    /************************************************************************************
* Method Name       :   generateId
* Usage             :   To generate 20 digit random Id
* Author            :   Gopi Marri
* Last Modified By  :  
* Version           :   1.0
* Params            :    
*************************************************************************************/
    private static String generateId (){
        Blob blobKey = crypto.generateAesKey(128);
        String key = EncodingUtil.convertToHex(blobKey);
        return key.substring(0,20);
    }
    
    //This Method will take visulaforce page name as parameter and 	returns the code written in it
    public static String VFPageCode(String pageName)
    {
        ApexPage testPage = new ApexPage();
        String pageText = '';
        
        if(pageName != '')
        {
            //Fetching the visual force page code
            testPage = [select Id,Markup from ApexPage where name =:pageName];   //Fetching ApexClass code select Id,Name,Body from ApexClass
            pageText = testPage.Markup;
        }
        
        return pageText;
    }
    
    
}