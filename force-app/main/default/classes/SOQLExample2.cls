public class SOQLExample2 {
    
    public List<Opportunity> opps {set;get;}
    
    public SOQLExample2()
    {
        opps = [select Name,stageName,amount,CloseDate,CreatedDate from Opportunity];
    }
    public void after2013()
    {
         opps = [select Name,stageName,amount,CloseDate,CreatedDate from Opportunity where CloseDate > LAST_N_YEARS:2] ;
    }
     public void lastYear()
    {
         opps = [select Name,stageName,amount,CloseDate,CreatedDate from Opportunity where CloseDate = LAST_YEAR] ;
    }
    public void thisYear()
    {
         opps = [select Name,stageName,amount,CloseDate,CreatedDate from Opportunity where CloseDate > THIS_YEAR] ;
    }
     public void lastMonth()
    {
         opps = [select Name,stageName,amount,CloseDate,CreatedDate from Opportunity where CreatedDate > LAST_MONTH] ;
    }
    public void lastNMonth()
    {
         opps = [select Name,stageName,amount,CloseDate,CreatedDate from Opportunity where CloseDate > LAST_N_MONTHS:4] ;
    }
     public void thisWeek()
    {
         opps = [select Name,stageName,amount,CloseDate,CreatedDate from Opportunity where CreatedDate = THIS_WEEK] ;
    }
   
}