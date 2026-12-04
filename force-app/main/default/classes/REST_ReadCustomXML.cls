public class REST_ReadCustomXML
{
    public static void readXMLDataDisplay()
    {
        DOM.Document doc = new DOM.Document();
        doc.load('<Student><firstname>Raju</firstname><lastname>marri</lastname></Student>');
        DOM.XmlNode nodeVal = doc.getRootElement();
        String fname = nodeVal.getChildElement('firstname',null).getText();
        System.debug('First Name Vlaue : '+ fname);
    }
    
    public static void parseRESTXML()
    {
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        // url that returns the XML in the response body
        String endPoint = Label.CustomerEndPointURL+ Decimal.valueOf(1);
        req.setEndpoint(endPoint);
        req.setMethod('GET');
        HttpResponse res = h.send(req);
        Dom.Document doc = res.getBodyDocument();
        
        //Retrieve the root element for this document.
        Dom.XMLNode address = doc.getRootElement();
         
        String name = address.getChildElement('FIRSTNAME', null).getText();
        String state = address.getChildElement('CITY', null).getText();
        // print out specific elements
        System.debug('Name: ' + name);
        System.debug('State: ' + state);
        
        // Alternatively, loop through the child elements.
        // This prints out all the elements of the address
        for(Dom.XMLNode child : address.getChildElements()) {
            System.debug(child.getText());
        }
    }
    
}