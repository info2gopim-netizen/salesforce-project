/** This class is used to invoke external REST ENDPOINT URLS**/
public class RESTWSCallOutsDemo {
    
    private static FINAL String END_POINT_URL = 'https://th-apex-http-callout.herokuapp.com/animals';
    private static FINAL String WS_METHOD_TYPE = 'GET';
    private static FINAL String WS_HEADER_KEY = 'Content-Type';
    private static FINAL String WS_HEADER_VALUS = 'application/json;charset=UTF-8';
    
    /**Get the list of Animals from HEROKU URL**/
    public static HttpResponse getListOfAnimals(){
        
        Map<String,String> animalDetailsMap = new Map<String,String>();
        Integer i = 1;
        
        HttpRequest wsReq = new HttpRequest();
        wsReq.setEndpoint(END_POINT_URL);
        wsReq.setMethod(WS_METHOD_TYPE);
        wsReq.setHeader(WS_HEADER_KEY, WS_HEADER_VALUS);
        
        Http httpProtocol = new Http();
        HttpResponse wsResp ;
        
        try{
            wsResp = httpProtocol.send(wsReq);
            System.debug(wsResp.getBody());
            //Response |{"animals":["majestic badger","fluffy bunny","scary bear","chicken"]}
            if(wsResp.getStatusCode() == 200){
                
                Map<String,Object> animalsMap = (Map<String,Object>) JSON.deserializeUntyped(wsResp.getBody()) ;
                System.debug('Response Map>>>'+ animalsMap);
                List<Object> animalsList = (List<Object>)animalsMap.get('animals');
                for(Object an: animalsList){
                    System.debug('Animals'+an);
                    animalDetailsMap.put('Animal'+i,String.valueOf(an));
                    // animalDetailsMap = new Map<String,String>{'Animal'+i=> String.valueOf(an)};
                    i++;
                }
 
            }
        }
        catch(Exception ex){
            System.debug('Exception Occured.reason for failure is :: '+ex.getMessage());
            //If you don't configured in Remote Site Settings ==> Unauthorized endpoint, please check Setup->Security->Remote site settings. endpoint = https://th-apex-http-callout.herokuapp.com/animals
        }
        System.debug('Final Map'+ animalDetailsMap);
      return wsResp;
    }
    
    
}