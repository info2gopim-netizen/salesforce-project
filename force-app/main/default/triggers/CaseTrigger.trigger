trigger CaseTrigger on Case (After update) {
    
    //Below logic is used to update the childCases from Parent case.
    List<Case> childCaseUpdate = new List<Case>();
    Map<Id,Case> mapOfParentCases = new Map<Id,Case>();
    
    //get the new list of cases
    for(Case pcase: Trigger.New)
    {
        if(pcase.Status != Trigger.oldMap.get(pcase.Id).status && pcase.IsClosed && pcase.ClosedDate !=null)
        {
            mapOfParentCases.put(pcase.Id, pcase); //adding to map wiht CaseId and Case
        }
        
    }
    
    if(!mapOfParentCases.isEmpty())
    {
        //query child fields which need to be update
        for(Case childCase: [SELECT Id,Status,Parent.Id,Reason, Subject, Description FROM Case WHERE Parent.Id IN:mapOfParentCases.keySet()])
        {
            if(mapOfParentCases.containsKey(childCase.Parent.Id))
            {
                childCase.Status = mapOfParentCases.get(childCase.Parent.Id).status;
                childCase.Reason = mapOfParentCases.get(childCase.Parent.Id).Reason;
                childCase.Subject = mapOfParentCases.get(childCase.Parent.Id).Subject;
                childCase.Description = mapOfParentCases.get(childCase.Parent.Id).Description;
                childCaseUpdate.add(childCase);
            }            
        }
        
        if(!childCaseUpdate.isEmpty())
        {
            update childCaseUpdate;
        }
        
    }
    
}