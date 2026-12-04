public class REST_WSCalloutJSONResponseParseMethod2
{
    public List<ContactsWrapper> listConsWrapper{set;get;}
    public  ContactsWrapper cw{set;get;}
    
    public REST_WSCalloutJSONResponseParseMethod2()
    {
        
        HttpRequest requestParams = new HttpRequest();
        requestParams.setEndpoint(Label.ContactsEndpointURL);
        requestParams.setMethod('GET');
        
        Http http = new Http();
        HttpResponse  response = http.send(requestParams);
        
        String jsonResponse = response.getBody();
        
        listConsWrapper = new List<ContactsWrapper>();
        
        //Below piece of code will parse the JSON response and display the data 
        ContactsJSONWrapper parseJson = ContactsJSONWrapper.parse(jsonResponse);
        System.debug('JSON to String Parsed Response ==> '+ parseJson);
        
        //ContactsJSONWrapper.cls_contacts[] assignToArray = parseJson.contacts;
        
        for(ContactsJSONWrapper.cls_contacts parsedData : parseJson.contacts){
            cw = new ContactsWrapper();
            cw.cname = parsedData.name;
            cw.contID = parsedData.id;
            cw.isChecked = false;
            cw.cemailID = parsedData.email;
            cw.gender = parsedData.gender;
            cw.phone = parsedData.Phone.mobile;  // Phone Number ==>cls_phone:[home=00 000000, mobile=+91 0000000000, office=00 000000]
            cw.address = parsedData.address;
            listConsWrapper.add(cw); 
            System.debug('Parsed Data'+ cw);
            
        }   
        
        System.debug('Contact details'+ listConsWrapper);
    }
    
    public PageReference doSave()
    {
        return null;
    }
    
    //Wrapper class for storing REST response param values
    public Class ContactsWrapper
    {
        public String contID {set;get;}
        public String cname {set;get;}
        public String cemailID {set;get;}
        public String gender {set;get;}
        public String phone {set;get;}
        public String address {set;get;}
        public boolean isChecked{set;get;}
    }
}