public class REST_ParseXMLResponse
{
    public List<CustmoerWrapper> customerlist{set;get;}
    public String searchId{set;get;}
    
    public REST_ParseXMLResponse()
    {
        customerlist = new List<CustmoerWrapper>();
    }
    
    public void searchByCustId()
    {
        try
        {
                HttpRequest requestParams = new HttpRequest();
                String endPoint = Label.CustomerEndPointURL+ Decimal.valueOf(searchId);
                requestParams.setEndpoint(endPoint);
                requestParams.setMethod('GET');
                
                Http http = new Http();
                HttpResponse  response = http.send(requestParams);
                String customerXMLResp = response.getBody();
                System.debug('CustomerDetails details'+ customerXMLResp);
                
                dom.Document doc = new Dom.Document();
                doc.load(customerXMLResp);
                
                //Retrieve the root element for this document.
                Dom.XMLNode custDtls = doc.getRootElement();
                
                String custFirstName = custDtls.getChildElement('FIRSTNAME', null).getText();
                System.debug('FIRSTNAME : ' + custFirstName );
                customerlist.clear();
                CustmoerWrapper customerWrap = new CustmoerWrapper();
                customerWrap.idVal = custDtls.getChildElement('ID', null).getText();
                customerWrap.firstName = custFirstName;
                customerWrap.lastName = custDtls.getChildElement('LASTNAME', null).getText();
                customerWrap.street = custDtls.getChildElement('STREET', null).getText();
                customerWrap.city = custDtls.getChildElement('CITY', null).getText();
                customerlist.add(customerWrap);
                      
        /*
            // Alternatively, loop through the child elements.This prints out all the elements of the address
            for(Dom.XMLNode child : custDtls.getChildElements()) 
            {
            System.debug(child.getText());
            } 
        */
            }
            catch(Exception e)
            {
                ApexPages.addMessage(new ApexPages.message(ApexPages.Severity.ERROR,e.getMessage()));
            }
       
    }
    
    //Wrapper class for storing REST response param values
    public class CustmoerWrapper
    {
        public String idval{set;get;}
        public String firstName{set;get;}
        public String lastName{set;get;}
        public String street{set;get;}
        public String city{set;get;}
    }
}