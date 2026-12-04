public class REST_CricketPlayerCallout_Version1
{
    public List<PlayerDetailsWrapper> listPlayersWrapperObj{set;get;}
    public String searchByName{set;get;}
    
    public REST_CricketPlayerCallout_Version1()
    {
        searchByName = null;
        listPlayersWrapperObj = new List<PlayerDetailsWrapper>();
    }
    
    public void findPlayerDetails()
    {
        try
        {
            String endPointurl = 'http://cricapi.com/api/playerFinder?name='+searchByName+'&apikey=dZGAkegmCIhDxBHlTHhtJ4oaqpC2';
            System.debug('Endpoint URL'+endPointurl);
            Http http = new Http();
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endPointurl);
            req.setMethod('GET');
            
            HttpResponse resp = http.send(req);
            listPlayersWrapperObj.clear();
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
                    listPlayersWrapperObj.add(pdetailObj);
                }
                
            }
        }
        catch(Exception e)
        {
            ApexPages.addMessage(new ApexPages.message(ApexPages.Severity.ERROR,e.getMessage()));
        }
    }
    
    public class PlayerDetailsWrapper
    {
        public Integer player_id{set;get;}
        public String fName{set;get;}
        public String uname{set;get;}
    }
    
}