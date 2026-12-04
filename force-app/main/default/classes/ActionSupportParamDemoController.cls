public class ActionSupportParamDemoController {

    public String selectedValue {get; set;}
    private Id targetAccountId;
    public Id selectedAccountId { get; set; }
    
    public List<Account> getAccounts() {
        return [
            SELECT Id, Name, Website,IsActive__c FROM Account LIMIT  2
        ];
    }
    
    public Id getTargetAccountId() {
        return targetAccountId;
    }
    
    public PageReference handleAccountCheckboxChange() {
        System.debug('targetAccountId: ' + targetAccountId);
        selectedAccountId = targetAccountId;
           if(selectedValue == null){
			ApexPages.addMessage(new  ApexPages.Message(ApexPages.Severity.ERROR, 'Please select Errata/Read and Sign.'));
            return null;
        }
        return null;
    }
    
    public void setTargetAccountId(Id value) {
        targetAccountId = value;
    }
    
    public List<SelectOption> getRecOptions()
    {
        List<SelectOption> options = new List<SelectOption>();
        
        options.add(new SelectOption('PR', 'PR'));
        options.add(new SelectOption('A', 'A'));
        options.add(new SelectOption('NO', 'NO'));
        options.add(new SelectOption('R', 'R'));
        options.add(new SelectOption('D', 'D'));
        return options;
        
    }
    
    public void pmRecPR() {
      
        System.debug('selectedValue'+ selectedValue);
      
    }

}