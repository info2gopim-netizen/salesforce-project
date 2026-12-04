public class REST_CricketPlayerCallout_Version1_1
{
    public PlayerBioDataWrapper playerstatObj{set;get;}
    public List<PlayerBioDataWrapper> playerslisttatObj{set;get;}
    public String searchByPlayerId{set;get;}
    
    public REST_CricketPlayerCallout_Version1_1()
    {
        searchByPlayerId = null;
        playerstatObj = new PlayerBioDataWrapper();
        playerslisttatObj = new List<PlayerBioDataWrapper>();
    }
    
    public PageReference findPlayerBioData()
    {
        String endPointurl = 'http://cricapi.com/api/playerStats?pid='+searchByPlayerId+'&apikey=dZGAkegmCIhDxBHlTHhtJ4oaqpC2';
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint(endPointurl);
        req.setMethod('GET');
        try
        {
            HttpResponse resp = http.send(req);
            if(resp.getStatusCode() == 200)
            {
                PlayersBioData bioDataObj = PlayersBioData.parse(resp.getBody());
                System.debug('Player fullName ==> '+ bioDataObj);
                System.debug('Player ListA ==> '+ bioDataObj.data.bowling.listA.Ave);
                playerstatObj.pid = bioDataObj.pid;
                playerstatObj.profile = bioDataObj.profile;
                playerstatObj.imageURL = bioDataObj.imageURL;
                playerstatObj.battingStyle = bioDataObj.battingStyle;
                playerstatObj.bowlingStyle = bioDataObj.bowlingStyle;
                playerstatObj.majorTeams = bioDataObj.majorTeams;
                playerstatObj.currentAge = bioDataObj.currentAge;
                playerstatObj.born = bioDataObj.born;
                playerstatObj.fullName = bioDataObj.fullName;
                playerstatObj.name = bioDataObj.name;
                playerstatObj.country = bioDataObj.country;
                playerstatObj.playingRole = bioDataObj.playingRole;
                playerstatObj.v = bioDataObj.v;
                playerstatObj.ttl = bioDataObj.ttl;
                playerstatObj.creditsLeft = bioDataObj.creditsLeft;
                playerstatObj.source = bioDataObj.provider.source;
                playerstatObj.url = bioDataObj.provider.url;
                playerstatObj.pubDate = bioDataObj.provider.pubDate;
                //Bowling Result
                playerstatObj.NumberOfWickets_10s = bioDataObj.data.bowling.ODIs.NumberOfWickets_10s;
                playerstatObj.NumberOfWickets_5s = bioDataObj.data.bowling.ODIs.NumberOfWickets_5s;
                playerstatObj.NumberOfWickets_4s = bioDataObj.data.bowling.ODIs.NumberOfWickets_4s;
                playerstatObj.Bolwing_Mat = bioDataObj.data.bowling.ODIs.Mat;
                playerstatObj.Bolwing_Inns =  bioDataObj.data.bowling.ODIs.Inns;
                playerstatObj.Bowling_SR =  bioDataObj.data.bowling.ODIs.SR;
                playerstatObj.Bowling_Runs =  bioDataObj.data.bowling.ODIs.Runs;
                playerstatObj.Bowling_Ave =  bioDataObj.data.bowling.ODIs.Ave;
                playerstatObj.Econ = bioDataObj.data.bowling.ODIs.Econ;
                playerstatObj.BBM = bioDataObj.data.bowling.ODIs.BBM;
                playerstatObj.BBI = bioDataObj.data.bowling.ODIs.BBI;
                playerstatObj.Wkts = bioDataObj.data.bowling.ODIs.Wkts;
                playerstatObj.Balls = bioDataObj.data.bowling.ODIs.Balls;
                
                //Batting Result
                playerstatObj.Batting_SR = bioDataObj.data.batting.ODIs.SR;
                playerstatObj.Batting_Ave = bioDataObj.data.batting.ODIs.Ave;
                playerstatObj.Batting_Runs = bioDataObj.data.batting.ODIs.Runs;
                playerstatObj.Batting_Inns = bioDataObj.data.batting.ODIs.Inns;
                playerstatObj.Batting_Mat = bioDataObj.data.batting.ODIs.Mat;
                playerstatObj.NumberOf_50s = bioDataObj.data.batting.ODIs.NumberOf_50s;
                playerstatObj.NumberOf_100s = bioDataObj.data.batting.ODIs.NumberOf_100s;
                playerstatObj.St = bioDataObj.data.batting.ODIs.St;
                playerstatObj.Ct = bioDataObj.data.batting.ODIs.Ct;
                playerstatObj.NumberOf_6s = bioDataObj.data.batting.ODIs.NumberOf_6s;
                playerstatObj.NumberOf_4s = bioDataObj.data.batting.ODIs.NumberOf_4s;  
                playerstatObj.BF = bioDataObj.data.batting.ODIs.BF;      
                playerstatObj.HS = bioDataObj.data.batting.ODIs.HS;      
                playerstatObj.NO = bioDataObj.data.batting.ODIs.NO;      
                playerslisttatObj.add(playerstatObj);
                //Players ListA Career details.
                PlayerBioDataWrapper playerslistAObj = new PlayerBioDataWrapper();
                
                //Bowling Result
                playerslistAObj.NumberOfWickets_10s = bioDataObj.data.bowling.listA.NumberOfWickets_10s;
                playerslistAObj.NumberOfWickets_5s = bioDataObj.data.bowling.listA.NumberOfWickets_5s;
                playerslistAObj.NumberOfWickets_4s = bioDataObj.data.bowling.listA.NumberOfWickets_4s;
                playerslistAObj.Bolwing_Mat = bioDataObj.data.bowling.listA.Mat;
                playerslistAObj.Bolwing_Inns =  bioDataObj.data.bowling.listA.Inns;
                playerslistAObj.Bowling_SR =  bioDataObj.data.bowling.listA.SR;
                playerslistAObj.Bowling_Runs =  bioDataObj.data.bowling.listA.Runs;
                playerslistAObj.Bowling_Ave =  bioDataObj.data.bowling.listA.Ave;
                playerslistAObj.Econ = bioDataObj.data.bowling.listA.Econ;
                playerslistAObj.BBM = bioDataObj.data.bowling.listA.BBM;
                playerslistAObj.BBI = bioDataObj.data.bowling.listA.BBI;
                playerslistAObj.Wkts = bioDataObj.data.bowling.listA.Wkts;
                playerslistAObj.Balls = bioDataObj.data.bowling.listA.Balls;
                
                //Batting Result
                playerslistAObj.Batting_SR = bioDataObj.data.batting.listA.SR;
                playerslistAObj.Batting_Ave = bioDataObj.data.batting.listA.Ave;
                playerslistAObj.Batting_Runs = bioDataObj.data.batting.listA.Runs;
                playerslistAObj.Batting_Inns = bioDataObj.data.batting.listA.Inns;
                playerslistAObj.Batting_Mat = bioDataObj.data.batting.listA.Mat;
                playerslistAObj.NumberOf_50s = bioDataObj.data.batting.listA.NumberOf_50s;
                playerslistAObj.NumberOf_100s = bioDataObj.data.batting.listA.NumberOf_100s;
                playerslistAObj.St = bioDataObj.data.batting.listA.St;
                playerslistAObj.Ct = bioDataObj.data.batting.listA.Ct;
                playerslistAObj.NumberOf_6s = bioDataObj.data.batting.listA.NumberOf_6s;
                playerslistAObj.NumberOf_4s = bioDataObj.data.batting.listA.NumberOf_4s;  
                playerslistAObj.BF = bioDataObj.data.batting.listA.BF;      
                playerslistAObj.HS = bioDataObj.data.batting.listA.HS;      
                playerslistAObj.NO = bioDataObj.data.batting.listA.NO;     
                playerslisttatObj.add(playerslistAObj);
                //Players FirstClass Career details.			    
                
                PlayerBioDataWrapper playersfirstclassObj = new PlayerBioDataWrapper();		  
                
                //Bowling Result
                playerstatObj.NumberOfWickets_10s = bioDataObj.data.bowling.firstClass.NumberOfWickets_10s;
                playerstatObj.NumberOfWickets_5s = bioDataObj.data.bowling.firstClass.NumberOfWickets_5s;
                playerstatObj.NumberOfWickets_4s = bioDataObj.data.bowling.firstClass.NumberOfWickets_4s;
                playerstatObj.Bolwing_Mat = bioDataObj.data.bowling.firstClass.Mat;
                playerstatObj.Bolwing_Inns =  bioDataObj.data.bowling.firstClass.Inns;
                playerstatObj.Bowling_SR =  bioDataObj.data.bowling.firstClass.SR;
                playerstatObj.Bowling_Runs =  bioDataObj.data.bowling.firstClass.Runs;
                playerstatObj.Bowling_Ave =  bioDataObj.data.bowling.firstClass.Ave;
                playerstatObj.Econ = bioDataObj.data.bowling.firstClass.Econ;
                playerstatObj.BBM = bioDataObj.data.bowling.firstClass.BBM;
                playerstatObj.BBI = bioDataObj.data.bowling.firstClass.BBI;
                playerstatObj.Wkts = bioDataObj.data.bowling.firstClass.Wkts;
                playerstatObj.Balls = bioDataObj.data.bowling.firstClass.Balls;
                
                //Batting Result
                playerstatObj.Batting_SR = bioDataObj.data.batting.firstClass.SR;
                playerstatObj.Batting_Ave = bioDataObj.data.batting.firstClass.Ave;
                playerstatObj.Batting_Runs = bioDataObj.data.batting.firstClass.Runs;
                playerstatObj.Batting_Inns = bioDataObj.data.batting.firstClass.Inns;
                playerstatObj.Batting_Mat = bioDataObj.data.batting.firstClass.Mat;
                playerstatObj.NumberOf_50s = bioDataObj.data.batting.firstClass.NumberOf_50s;
                playerstatObj.NumberOf_100s = bioDataObj.data.batting.firstClass.NumberOf_100s;
                playerstatObj.St = bioDataObj.data.batting.firstClass.St;
                playerstatObj.Ct = bioDataObj.data.batting.firstClass.Ct;
                playerstatObj.NumberOf_6s = bioDataObj.data.batting.firstClass.NumberOf_6s;
                playerstatObj.NumberOf_4s = bioDataObj.data.batting.firstClass.NumberOf_4s;  
                playerstatObj.BF = bioDataObj.data.batting.firstClass.BF;      
                playerstatObj.HS = bioDataObj.data.batting.firstClass.HS;      
                playerstatObj.NO = bioDataObj.data.batting.firstClass.NO;   
                
                playerslisttatObj.add(playerstatObj);
                //Players test Career details.			
                PlayerBioDataWrapper playerstestsObj = new PlayerBioDataWrapper();	
                
                //Bowling Result
                playerstestsObj.NumberOfWickets_10s = bioDataObj.data.bowling.tests.NumberOfWickets_10s;
                playerstestsObj.NumberOfWickets_5s = bioDataObj.data.bowling.tests.NumberOfWickets_5s;
                playerstestsObj.NumberOfWickets_4s = bioDataObj.data.bowling.tests.NumberOfWickets_4s;
                playerstestsObj.Bolwing_Mat = bioDataObj.data.bowling.tests.Mat;
                playerstestsObj.Bolwing_Inns =  bioDataObj.data.bowling.tests.Inns;
                playerstestsObj.Bowling_SR =  bioDataObj.data.bowling.tests.SR;
                playerstestsObj.Bowling_Runs =  bioDataObj.data.bowling.tests.Runs;
                playerstestsObj.Bowling_Ave =  bioDataObj.data.bowling.tests.Ave;
                playerstestsObj.Econ = bioDataObj.data.bowling.tests.Econ;
                playerstestsObj.BBM = bioDataObj.data.bowling.tests.BBM;
                playerstestsObj.BBI = bioDataObj.data.bowling.tests.BBI;
                playerstestsObj.Wkts = bioDataObj.data.bowling.tests.Wkts;
                playerstestsObj.Balls = bioDataObj.data.bowling.tests.Balls;
                
                //Batting Result
                playerstestsObj.Batting_SR = bioDataObj.data.batting.tests.SR;
                playerstestsObj.Batting_Ave = bioDataObj.data.batting.tests.Ave;
                playerstestsObj.Batting_Runs = bioDataObj.data.batting.tests.Runs;
                playerstestsObj.Batting_Inns = bioDataObj.data.batting.tests.Inns;
                playerstestsObj.Batting_Mat = bioDataObj.data.batting.tests.Mat;
                playerstestsObj.NumberOf_50s = bioDataObj.data.batting.tests.NumberOf_50s;
                playerstestsObj.NumberOf_100s = bioDataObj.data.batting.tests.NumberOf_100s;
                playerstestsObj.St = bioDataObj.data.batting.tests.St;
                playerstestsObj.Ct = bioDataObj.data.batting.tests.Ct;
                playerstestsObj.NumberOf_6s = bioDataObj.data.batting.tests.NumberOf_6s;
                playerstestsObj.NumberOf_4s = bioDataObj.data.batting.tests.NumberOf_4s;  
                playerstestsObj.BF = bioDataObj.data.batting.tests.BF;      
                playerstestsObj.HS = bioDataObj.data.batting.tests.HS;      
                playerstestsObj.NO = bioDataObj.data.batting.tests.NO;  
                playerslisttatObj.add(playerstestsObj);
                //Players T20Is Career details.
                PlayerBioDataWrapper playersT20IsObj = new PlayerBioDataWrapper();	
                
                //Bowling Result
                playersT20IsObj.NumberOfWickets_10s = bioDataObj.data.bowling.T20Is.NumberOfWickets_10s;
                playersT20IsObj.NumberOfWickets_5s = bioDataObj.data.bowling.T20Is.NumberOfWickets_5s;
                playersT20IsObj.NumberOfWickets_4s = bioDataObj.data.bowling.T20Is.NumberOfWickets_4s;
                playersT20IsObj.Bolwing_Mat = bioDataObj.data.bowling.T20Is.Mat;
                playersT20IsObj.Bolwing_Inns =  bioDataObj.data.bowling.T20Is.Inns;
                playersT20IsObj.Bowling_SR =  bioDataObj.data.bowling.T20Is.SR;
                playersT20IsObj.Bowling_Runs =  bioDataObj.data.bowling.T20Is.Runs;
                playersT20IsObj.Bowling_Ave =  bioDataObj.data.bowling.T20Is.Ave;
                playersT20IsObj.Econ = bioDataObj.data.bowling.T20Is.Econ;
                playersT20IsObj.BBM = bioDataObj.data.bowling.T20Is.BBM;
                playersT20IsObj.BBI = bioDataObj.data.bowling.T20Is.BBI;
                playersT20IsObj.Wkts = bioDataObj.data.bowling.T20Is.Wkts;
                playersT20IsObj.Balls = bioDataObj.data.bowling.T20Is.Balls;
                
                //Batting Result
                playersT20IsObj.Batting_SR = bioDataObj.data.batting.T20Is.SR;
                playersT20IsObj.Batting_Ave = bioDataObj.data.batting.T20Is.Ave;
                playersT20IsObj.Batting_Runs = bioDataObj.data.batting.T20Is.Runs;
                playersT20IsObj.Batting_Inns = bioDataObj.data.batting.T20Is.Inns;
                playersT20IsObj.Batting_Mat = bioDataObj.data.batting.T20Is.Mat;
                playersT20IsObj.NumberOf_50s = bioDataObj.data.batting.T20Is.NumberOf_50s;
                playersT20IsObj.NumberOf_100s = bioDataObj.data.batting.T20Is.NumberOf_100s;
                playersT20IsObj.St = bioDataObj.data.batting.T20Is.St;
                playersT20IsObj.Ct = bioDataObj.data.batting.T20Is.Ct;
                playersT20IsObj.NumberOf_6s = bioDataObj.data.batting.T20Is.NumberOf_6s;
                playersT20IsObj.NumberOf_4s = bioDataObj.data.batting.T20Is.NumberOf_4s;  
                playersT20IsObj.BF = bioDataObj.data.batting.T20Is.BF;      
                playersT20IsObj.HS = bioDataObj.data.batting.T20Is.HS;      
                playersT20IsObj.NO = bioDataObj.data.batting.T20Is.NO;     
                
                playerslisttatObj.add(playersT20IsObj);
     
            }
        }
        catch(Exception e)
        {
            ApexPages.addMessage(new ApexPages.message(ApexPages.Severity.ERROR,e.getMessage()));
        }
        return null;
    }
    
    public class PlayerBioDataWrapper
    {
        public Integer pid{set;get;}
        public String profile{set;get;}
        public String imageURL{set;get;}
        public String battingStyle{set;get;}
        public String bowlingStyle{set;get;}
        public String majorTeams{set;get;}
        public String currentAge{set;get;}
        public String born{set;get;}
        public String fullName{set;get;}
        public String name{set;get;}
        public String country{set;get;}
        public String playingRole{set;get;}
        public String v{set;get;}
        public Integer ttl{set;get;}
        public Integer creditsLeft{set;get;}
        public String NumberOfWickets_10s{set;get;}
        public String NumberOfWickets_5s{set;get;}
        public String NumberOfWickets_4s{set;get;}
        public String Batting_SR{set;get;}
        public String Econ{set;get;}
        public String Batting_Ave{set;get;}
        public String BBM{set;get;}
        public String BBI{set;get;}
        public String Wkts{set;get;}
        public String Batting_Runs{set;get;}
        public String Balls{set;get;}
        public String Batting_Inns{set;get;}
        public String Batting_Mat{set;get;}
        public String NumberOf_50s{set;get;}
        public String NumberOf_100s{set;get;}
        public String St{set;get;}
        public String Ct{set;get;}
        public String NumberOf_6s{set;get;}
        public String NumberOf_4s{set;get;}
        public String Bowling_SR{set;get;}
        public String BF{set;get;}
        public String Bowling_Ave{set;get;}
        public String HS{set;get;}
        public String Bowling_Runs{set;get;}
        public String NO{set;get;}
        public String Bolwing_Inns{set;get;}
        public String Bolwing_Mat{set;get;}
        public String source{set;get;}
        public String url{set;get;}
        public String pubDate{set;get;}
    }
    
}