public with sharing class AnnouncementController {
public List<Announcement__c> announcList{get;set;}

    public AnnouncementController(){
      announcList = [SELECT Id, Name, Details__c,Is_Important_Announcement__c FROM Announcement__c 
                        WHERE Announcement_End_Date__c >= TODAY ORDER BY CreatedDate desc];
    }
}