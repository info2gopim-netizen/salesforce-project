@isTest
global class RESTWSCallOutsDemoMock implements HttpCalloutMock {
    
    global HttpResponse respond(HttpRequest req){
        
        //create Dummy Response
        HttpResponse resp = new HttpResponse();
        resp.setBody('{"animals":["majestic badger","fluffy bunny","scary bear","chicken"]}');
        resp.setHeader('Content-Type', 'application/json;charset=UTF-8');
        resp.setStatusCode(200);
        
        return resp;
    }
    
}