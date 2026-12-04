public class REST_ParseXMLResponse2 
{
    public List<ItemsWrapper> itemlist{set;get;}
    public String searchId{set;get;}
    
    public REST_ParseXMLResponse2()
    {
        itemlist = new List<ItemsWrapper>();
        itemlist.clear();
    }
    
    public pageReference searchByCustId()
    {
        try
        {
            HttpRequest requestParams = new HttpRequest();
            String endPoint = Label.ItemEndpointURL+ Decimal.valueOf(searchId);
            requestParams.setEndpoint(endPoint);
            requestParams.setMethod('GET');
            
            Http http = new Http();
            HttpResponse  response = http.send(requestParams);
            String customerXMLResp = response.getBody();
            
            dom.Document doc = new Dom.Document();
            doc.load(customerXMLResp);
            
            //Retrieve the root element for this document.
            Dom.XMLNode custDtls = doc.getRootElement();
            
            // String inId = custDtls.getChildElement('INVOICEID', null).getText();
            
            ItemsWrapper customerWrap = new ItemsWrapper();
            List<String> itemVal = new List<String>();
            List<String> pid = new List<String>();
            List<String> qt = new List<String>();
            List<String> ct = new List<String>();
            List<String> inv = new List<String>();
            itemlist.clear();
            for(Dom.XMLNode childNode : custDtls.getChildElements()) 
            {
                if(childNode.getName() == 'ITEM')
                {
                    itemVal.add(childNode.getText());
                    customerWrap.item = itemVal;
                }
                
                if(childNode.getName() == 'PRODUCTID')
                {
                    pid.add(childNode.getText());
                    customerWrap.prodId = pid;
                }
                
                if(childNode.getName() == 'QUANTITY')
                {
                    qt.add(childNode.getText());
                    customerWrap.qty = qt;
                }
                
                if(childNode.getName() == 'COST')
                {
                    ct.add(childNode.getText());
                    customerWrap.cost = ct;
                }
                
                if(childNode.getName() == 'INVOICEID')
                {
                    inv.add(childNode.getText());
                    customerWrap.inId = inv;
                }
                
            } 
            itemlist.add(customerWrap);
        }
        catch(Exception e)
        {
            ApexPages.addMessage(new ApexPages.message(ApexPages.Severity.ERROR,e.getMessage()));
        }
        return null;
    }
    
    //Wrapper class for storing REST response param values
    public class ItemsWrapper
    {
        public List<String> inId{set;get;}
        public List<String> item{set;get;}
        public List<String> prodId{set;get;}
        public List<String> qty{set;get;}
        public List<String> cost{set;get;}
    }
    
}

/* Sample response
 * <ITEM xmlns:xlink="http://www.w3.org/1999/xlink">
	<INVOICEID xlink:href="http://www.thomas-bayer.com/sqlrest/INVOICE/1/">1</INVOICEID>
	<ITEM>0</ITEM>
	<PRODUCTID xlink:href="http://www.thomas-bayer.com/sqlrest/PRODUCT/40/">40</PRODUCTID>
	<QUANTITY>8</QUANTITY>
	<COST>4.20</COST>
	<INVOICEID xlink:href="http://www.thomas-bayer.com/sqlrest/INVOICE/1/">1</INVOICEID>
	<ITEM>1</ITEM>
	<PRODUCTID xlink:href="http://www.thomas-bayer.com/sqlrest/PRODUCT/0/">0</PRODUCTID>
	<QUANTITY>9</QUANTITY>
	<COST>8.10</COST>
	<INVOICEID xlink:href="http://www.thomas-bayer.com/sqlrest/INVOICE/1/">1</INVOICEID>
	<ITEM>2</ITEM>
	<PRODUCTID xlink:href="http://www.thomas-bayer.com/sqlrest/PRODUCT/19/">19</PRODUCTID>
	<QUANTITY>6</QUANTITY>
	<COST>16.50</COST>
	<INVOICEID xlink:href="http://www.thomas-bayer.com/sqlrest/INVOICE/1/">1</INVOICEID>
	<ITEM>3</ITEM>
	<PRODUCTID xlink:href="http://www.thomas-bayer.com/sqlrest/PRODUCT/38/">38</PRODUCTID>
	<QUANTITY>8</QUANTITY>
	<COST>32.40</COST>
	<INVOICEID xlink:href="http://www.thomas-bayer.com/sqlrest/INVOICE/1/">1</INVOICEID>
	<ITEM>4</ITEM>
	<PRODUCTID xlink:href="http://www.thomas-bayer.com/sqlrest/PRODUCT/16/">16</PRODUCTID>
	<QUANTITY>16</QUANTITY>
	<COST>29.10</COST>
	<INVOICEID xlink:href="http://www.thomas-bayer.com/sqlrest/INVOICE/1/">1</INVOICEID>
	<ITEM>5</ITEM>
	<PRODUCTID xlink:href="http://www.thomas-bayer.com/sqlrest/PRODUCT/25/">25</PRODUCTID>
	<QUANTITY>9</QUANTITY>
	<COST>24.30</COST>
	<INVOICEID xlink:href="http://www.thomas-bayer.com/sqlrest/INVOICE/1/">1</INVOICEID>
	<ITEM>6</ITEM>
	<PRODUCTID xlink:href="http://www.thomas-bayer.com/sqlrest/PRODUCT/25/">25</PRODUCTID>
	<QUANTITY>19</QUANTITY>
	<COST>24.30</COST>
</ITEM>*/