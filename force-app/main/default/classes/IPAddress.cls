public class IPAddress 
{

    public string myIPAddress{get;set;}
    public void IPAddress()
    {
        myIPAddress = ApexPages.currentPage().getHeaders().get('X-Salesforce-SIP');
    }
    
    public static String GetUserIPAddress() {
        string ReturnValue = '';  
        
        // True-Client-IP has the value when the request is coming via the caching integration.
        ReturnValue = ApexPages.currentPage().getHeaders().get('True-Client-IP');
        
        // X-Salesforce-SIP has the value when no caching integration or via secure URL.
        if (ReturnValue == '' || ReturnValue == null) {
            ReturnValue = ApexPages.currentPage().getHeaders().get('X-Salesforce-SIP');
        } // get IP address when no caching (sandbox, dev, secure urls)
        
        if (ReturnValue == '' || ReturnValue == null) {
            ReturnValue = ApexPages.currentPage().getHeaders().get('X-Forwarded-For');
        } // get IP address from standard header if proxy in use
        
        return ReturnValue;
        
    } // GetUserIPAddress
    
    
    public static String ip()
    {
        String ipAddress;
        Map<String, String> mapHeaders = ApexPages.currentPage().getHeaders();
        if(mapHeaders != null){
            ipAddress = mapHeaders.get('True-Client-IP');
            if(ipAddress == null){
                ipAddress = mapHeaders.get('X-Salesforce-SIP');
            }
        }
        return ipAddress;
    }
    
    
}