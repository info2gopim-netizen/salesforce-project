@RestResource(urlMapping='/AccountAPIDemo/*')
global class REST_CreateAccountAPIDemo 
{
    @HttpGet
    global static List<Account> searchAccounts()
    {
        String cName = RestContext.request.params.get('searchString');
        string searchName = '%' + cName + '%';
        List<Account> accList = new List<Account>();
        accList = [ Select ID, Name, Type,Industry, BillingCountry from Account where Name Like : searchName];
        return accList;
    }
    
    /*
{
"accName":"POSTMAN2 Test",
"aType":"New Customer",
"aIndustry":"Other"
}
*/
    @HttpPost   
    global static String createNewAccount() 
    {
        string returnString='';
        try{
            
            //Returns the RestRequest object for our Apex REST method.  
            RestRequest request = RestContext.request;  
            //Returns the RestResponse for our Apex REST method.  
            RestResponse response = RestContext.response;  
            //Access the request body with input data coming in the JSON format  
            String jSONRequestBody = request.requestBody.toString().trim();  
            system.debug('****accDetails sent by JSON:'+jSONRequestBody);
            AccountWrapperPost accDetails = (AccountWrapperPost) System.JSON.deserialize(jSONRequestBody, AccountWrapperPost.class);
            System.debug('Account Details ==>  '+ accDetails);
            Account acc=new Account();
            acc.Name= accDetails.accName;
            acc.Type = accDetails.aType;
            acc.Industry =accDetails.aIndustry;
            insert acc;
            returnString = 'Account created successfully with record Id:'+acc.id; 
        }
        catch(exception ex)
        {
            returnString = 'Request got failed: Error details-'+ex.getmessage();
        }
        
        return returnString;
    }

    global class AccountWrapperPost
    {
        global string accName;
        global string aType;
        global string aIndustry;
    }
}