public class RenderAsPDFController
{
    public List<Account> accList{get;set;}
    public RenderAsPDFController ()
    {
        accList = [select id,name,type,accountnumber,annualrevenue,Rating from account limit 10];
    }
    
}