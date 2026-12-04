public class XMLUtilityClass {
    
    
    public static void removeXMLTags(){
        
        String sLastUpdate = 'CSTN_LAST_UPD_DTM';
        String sLastUpdateUSID = 'CSTN_LAST_UPD_USID';
        String sSEQS = 'CSTN_CSCF_SEQ_S';
        String sCSCFSEQ = 'CSTN_CSCF_SEQ_S';
        String finalResult = '';
        String strResp = '<tagRoot><CSTN_LAST_UPD_DTM>04/02/2009 14:00:48.328</CSTN_LAST_UPD_DTM><CSTN_LAST_UPD_USID>tjohnson5</CSTN_LAST_UPD_USID><CSTN_CSCF_SEQ_S>0</CSTN_CSCF_SEQ_S><CSTN_CSCF_SEQ_E>0</CSTN_CSCF_SEQ_E></tagRoot>';
        Dom.Document doc = new Dom.Document();  
        doc.load(strResp);  
        Dom.XMLNode rootElement = doc.getRootElement();  
        for ( Dom.XMLNode childElement : rootElement.getChildElements() ) {
            //root elements of each array
            system.debug(childElement.getName() + '-' + childElement.getText());
            if(childElement.getName() == sLastUpdate){
                finalResult += 'LastUpdated' + '-' + childElement.getText()+'\n';
            }
            
            if(childElement.getName() == sLastUpdateUSID){
                finalResult += 'LastUpdatedUSID' + '-' + childElement.getText()+'\n';
            }
            
            if(childElement.getName() == sSEQS){
                finalResult += 'CSSequence' + '-' + childElement.getText()+'\n';
            }
            
            if(childElement.getName() == sCSCFSEQ){
                finalResult += 'Sequence Value' + '-' + childElement.getText();
            }
            /*    for (Dom.XMLNode detailElement : childElement.getChildElements()){
//childs elements of each array
system.debug(detailElement.getName() + '-' + detailElement.getText());

for (Dom.XMLNode detailElement1 : detailElement.getChildElements()){
//childs elements of each childs array
system.debug(detailElement1.getName() + '-' + detailElement1.getText());
} 
} */
        }
        System.debug('finalResult**'+ finalResult);
    }
    
    public static void parseXMLNodeToText(){
        String notes = '<tagRoot><CSTN_LAST_UPD_DTM>04/02/2009 14:00:48.328</CSTN_LAST_UPD_DTM><CSTN_LAST_UPD_USID>tjohnson5</CSTN_LAST_UPD_USID><CSTN_CSCF_SEQ_S>0</CSTN_CSCF_SEQ_S><CSTN_CSCF_SEQ_E>0</CSTN_CSCF_SEQ_E></tagRoot>';
        Dom.Document doc = new Dom.Document();  
        //if(strResp.contains('</tagRoot>') && strResp.split('</tagRoot>').size() == 1){
        if(notes.contains('</tagRoot>') && notes.contains('<tagRoot>') && notes.split('</tagRoot>').size() == 1){
            doc.load(notes);  
            Dom.XMLNode rootElement = doc.getRootElement();  
            for ( Dom.XMLNode childElement : rootElement.getChildElements() ) {
                //root elements of each array
                system.debug(childElement.getName() + '-' + childElement.getText());
            } 
        } else {
            system.debug('XML Format is not correct'+notes);
        }
    }
    public static void parseXMl(){
        String strResp = '<?xml version="1.0" encoding="UTF-8"?><Results><Account><UserId> userId</UserId><Active> true </Active></Account><Quotes><Company><Name>Test1</Name><Type>IT</Type></Company><Company><Name>Test12</Name><Type>Farm</Type></Company></Quotes></Results>';
        Dom.Document doc = new Dom.Document();  
        doc.load(strResp);  
        Dom.XMLNode rootElement = doc.getRootElement();  
        for ( Dom.XMLNode childElement : rootElement.getChildElements() ) {
            //root elements of each array
            system.debug(childElement.getName() + '-' + childElement.getText());
            for (Dom.XMLNode detailElement : childElement.getChildElements()){
                //childs elements of each array
                system.debug(detailElement.getName() + '-' + detailElement.getText());
                
                for (Dom.XMLNode detailElement1 : detailElement.getChildElements()){
                    //childs elements of each childs array
                    system.debug(detailElement1.getName() + '-' + detailElement1.getText());
                }
            } 
        }  
    }
}