public class ExportDataToExcel {

    public List<Opportunity> oppsList{set;get;}
    
    public ExportDataToExcel(){
        
        oppsList = [SELECT id,Name,AccountId,Account.name,Amount,StageName,CloseDate FROM Opportunity LIMIT 20];
    }
}