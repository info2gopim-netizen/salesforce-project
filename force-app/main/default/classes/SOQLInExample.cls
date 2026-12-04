public class SOQLInExample {
    
    public List<Account> accs {set;get;}
    public List<Contact> cons {set;get;}
    public boolean flag1 {set;get;}
    public boolean flag2 {set;get;}
    
    public void staticList()
    {
        flag1 = true;
        flag2 = false;
        accs = [select name,industry from Account where industry in ('Banking','Education')];    
    }
    
    public void listVariable()
    {   
        flag1 = true;
        flag2 = false;
        List<String> indValues = new List<String>{'Banking','Energy'};
            accs = [select name,industry from Account where industry in :indValues];    
    }
    public void accsList()
    {
        flag1 = false;
        flag2 = true;
        List<Account> accvals = [select Id,Name from Account where industry = 'Energy'];
        cons = [select FirstName,LastName from Contact where accountId in:accvals];
    }
    public void subQueryList()
    {
        flag1 = false;
        flag2 = true;
        cons = [select LastName,FirstName from contact where accountId in (select Id from Account where industry = 'Energy')];
    }
    
}