public class PlayersBioData
{
    
    public Integer pid;
    public String profile;
    public String imageURL;
    public String battingStyle;
    public String bowlingStyle;
    public String majorTeams;
    public String currentAge;
    public String born;
    public String fullName;
    public String name;
    public String country;
    public String playingRole;
    public String v;
    public Data data;
    public Integer ttl;
    public Provider provider;
    public Integer creditsLeft;
    
    public class Bowling {
        public ListA listA;
        public ListA firstClass;
        public ListA T20Is;
        public ListA ODIs;
        public ListA tests;
    }
    
    public class Batting {
        public ListA_Z listA;
        public ListA_Z firstClass;
        public ListA_Z T20Is;
        public ListA_Z ODIs;
        public ListA_Z tests;
    }
    
    public class Data {
        public Bowling bowling;
        public Batting batting;
    }
    
    
    public class ListA {
        public String NumberOfWickets_10s;
        public String NumberOfWickets_5s;
        public String NumberOfWickets_4s;
        public String SR;
        public String Econ;
        public String Ave;
        public String BBM;
        public String BBI;
        public String Wkts;
        public String Runs;
        public String Balls;
        public String Inns;
        public String Mat;
    }
    
    public class ListA_Z {
        public String NumberOf_50s;
        public String NumberOf_100s;
        public String St;
        public String Ct;
        public String NumberOf_6s;
        public String NumberOf_4s;
        public String SR;
        public String BF;
        public String Ave;
        public String HS;
        public String Runs;
        public String NO;
        public String Inns;
        public String Mat;
    }
    
    public class Provider {
        public String source;
        public String url;
        public String pubDate;
    }
    
    
    public static PlayersBioData parse(String json) {
        return (PlayersBioData) System.JSON.deserialize(json, PlayersBioData.class);
    }
}