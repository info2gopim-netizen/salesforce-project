public class REST_CricketPlayerCallout_Version2
{
    @AuraEnabled
    public static List<PlayerDetailsWrapper> findPlayerDetails()
    {
        List<PlayerDetailsWrapper> playerslistobj = new List<PlayerDetailsWrapper>();
        try
        {
            String endPointurl = 'http://cricapi.com/api/playerFinder?name=Raina&apikey=dZGAkegmCIhDxBHlTHhtJ4oaqpC2';
            System.debug('Endpoint URL'+endPointurl);
            Http http = new Http();
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endPointurl);
            req.setMethod('GET');
            
            HttpResponse resp = http.send(req);
            if(resp.getStatusCode() == 200)
            {
                CricPlayerFinder cricketPlayerParser = CricPlayerFinder.parse(resp.getBody());
                System.debug('JSON to String Parsed Response ==> '+ cricketPlayerParser);
                for(CricPlayerFinder.FinderResponse parsedData : cricketPlayerParser.data)
                {
                    PlayerDetailsWrapper pdetailObj = new PlayerDetailsWrapper();
                    pdetailObj.player_id = parsedData.pid;
                    pdetailObj.fName = parsedData.fullName;
                    pdetailObj.uname = parsedData.name;
                    playerslistobj.add(pdetailObj);
                }
            }
        }
        catch(Exception e)
        {
            System.debug(e.getMessage());
        }
        return playerslistobj;
    }
    
    @AuraEnabled
    public static List<PlayerDetailsWrapper> findPlayerDetailsByName(String playerName)
    {
        List<PlayerDetailsWrapper> playerslistobj = new List<PlayerDetailsWrapper>();
        try
        {
            String endPointurl = 'http://cricapi.com/api/playerFinder?name='+playerName+'&apikey=dZGAkegmCIhDxBHlTHhtJ4oaqpC2';
            System.debug('Endpoint URL'+endPointurl);
            Http http = new Http();
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endPointurl);
            req.setMethod('GET');
            
            HttpResponse resp = http.send(req);
            if(resp.getStatusCode() == 200)
            {
                CricPlayerFinder cricketPlayerParser = CricPlayerFinder.parse(resp.getBody());
                System.debug('JSON to String Parsed Response ==> '+ cricketPlayerParser);
                for(CricPlayerFinder.FinderResponse parsedData : cricketPlayerParser.data)
                {
                    PlayerDetailsWrapper pdetailObj = new PlayerDetailsWrapper();
                    pdetailObj.player_id = parsedData.pid;
                    pdetailObj.fName = parsedData.fullName;
                    pdetailObj.uname = parsedData.name;
                    playerslistobj.add(pdetailObj);
                }
            }
        }
        catch(Exception e)
        {
            System.debug(e.getMessage());
        }
        return playerslistobj;
    }
    
    
    public class PlayerDetailsWrapper
    {
        @AuraEnabled
        public Integer player_id{set;get;}
        @AuraEnabled
        public String fName{set;get;}
        @AuraEnabled
        public String uname{set;get;}
    }
    
}