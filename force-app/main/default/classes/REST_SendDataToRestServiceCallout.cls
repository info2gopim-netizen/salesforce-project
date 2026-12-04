public class REST_SendDataToRestServiceCallout 
{
    public static HttpResponse postDataToAnimalRest()
    {
        Http http= new Http();
        
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json;charset=UTF-8');
        req.setBody('{"name":"bowbow"}');
        
        HttpResponse resp = http.send(req);
        
        if(resp.getStatusCode() != 201)
        {
            System.debug('The status code returned was not expected: ' + resp.getStatusCode() + ' ' + resp.getStatus());
        }
        else
        {
            System.debug(resp.getBody());
        }
        
        return resp;
    }
    
}