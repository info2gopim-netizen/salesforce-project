trigger ContactTrigger on Contact (After update) {
    
    //below logic is used to update the phone number of Account from Contact phone.
    List<Account> updateAcctList = new List<Account>();
    Set<Id> listAcctIds = new Set<Id>();
    for(Contact con: Trigger.New)
    {
        listAcctIds.add(con.AccountId);
    }
    
    if(!listAcctIds.isEmpty())
    {
        Map<Id,Account> mapAccts = new Map<Id,Account>([SELECT Name,Phone from Account Where ID IN:listAcctIds]);
        
        for(Contact con: Trigger.New)
        {
            if(mapAccts!=null){
                Account acct =  mapAccts.get(con.AccountId);
                acct.Id = con.AccountId;
                acct.Phone = con.MobilePhone;
                updateAcctList.add(acct); 
            }
        }        
    }
    if(!updateAcctList.isEmpty())
    {
        update updateAcctList;
    }
    
}