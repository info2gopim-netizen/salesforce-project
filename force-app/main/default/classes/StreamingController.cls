//This controller queries 10 opprotunities randomly
public class StreamingController {
public List<Announcement__c> announcList{get;set;}

    public streamingController(){
        announcList = [SELECT Id, Name, Details__c FROM Announcement__c WHERE CreatedDate = THIS_WEEK LIMIT 5];
    }

}