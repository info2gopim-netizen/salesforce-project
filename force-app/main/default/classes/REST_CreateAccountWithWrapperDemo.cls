@RestResource(urlMapping='/wrapperAccount/*')
global class REST_CreateAccountWithWrapperDemo
{
   /*    https://mgr-dev-ed.my.salesforce.com/services/apexrest/mgr/wrapperAccount
          {
         "accDetails":{
          "accName":"POSTMAN Test by GOpi",
          "aType":"New Customer",
          "aIndustry":"IT"
         }
        }
 */
    
    @HttpPost   
    global static String createNewAccount(WrapperAccount accDetails) 
    {
        string returnString='';
        try
        {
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
    
      global class WrapperAccount
    {
        global string accName;
        global string aType;
        global string aIndustry;
    }
    
}