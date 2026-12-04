public class REST_CallingExternalRESTWSFromSFDC 
{
    public static HttpResponse getDataFromExternalRESTWS()
    {
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('GET');
        
        HttpResponse response = http.send(request);
        System.debug('Response Message:'+ response.getBody());
        if(response.getStatusCode() == 200)
        {
            // Deserialize the JSON string into collections of primitive data types.
            Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
            // Cast the values in the 'animals' key as a list
            List<Object> animals = (List<Object>) results.get('animals');
            System.debug('Received the following animals:');
            for (Object animal: animals) {
                System.debug(animal);
            }
            
        }
        return response;
    }
    
    public static HttpResponse dataFromExternalRESTWS()
    {
         HttpRequest requestParams = new HttpRequest();
        requestParams.setEndpoint(Label.ContactsEndpointURL);
        requestParams.setMethod('GET');
        
        Http http = new Http();
        HttpResponse  response = http.send(requestParams);
        
        String jsonResponse = response.getBody();
          if(response.getStatusCode() == 200)
        {
            // Deserialize the JSON string into collections of primitive data types.
            Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(jsonResponse);
            // Cast the values in the 'animals' key as a list
            List<Object> listContacts = (List<Object>) results.get('contacts');
            System.debug('Received the following contacts:');
            for (Object contObj: listContacts) {
                System.debug(contObj);
            }
            
        }
        return response;
    }
    
}