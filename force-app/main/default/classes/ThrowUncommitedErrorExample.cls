public class ThrowUncommitedErrorExample {
    public static void getPosts() {
        Http http = new Http();
        
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://jsonplaceholder.typicode.com/posts');
        request.setMethod('GET');
        
        HttpResponse response = http.send(request);
        
        if (response.getStatusCode() == 200) {
            
            //The first callout was successful, now perform dml before the next callout
            Account a = [SELECT Id, Name FROM Account LIMIT 1];
            a.Name = 'Some update';
            update a;
            
            //Now let's make a second callout, this will throw the uncommited error
            //System.CalloutException: You have uncommitted work pending. Please commit or rollback before calling out
            response = http.send(request);
            System.debug(response);
        }
    }
    public static void getPostsResolveError() {
        
        Http http = new Http();
        
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://jsonplaceholder.typicode.com/posts');
        request.setMethod('GET');
        
        HttpResponse response = http.send(request);
        
        if (response.getStatusCode() == 200) {
            
            //The first callout was successful, now perform dml before the next callout
            Account a = [SELECT Id, Name FROM Account LIMIT 1];
            //Here you could be storing information from the callout on the Account, I'll just hard-code a string for simplicity
            a.Name = 'Some update';
            //DO NOT UPDATE HERE
            
            //Now let's make a second callout, this will throw the uncommited error
            response = http.send(request);
            System.debug(response);
            
            //UPDATE HERE, after all callouts are completed
            update a;
        }
    }
}