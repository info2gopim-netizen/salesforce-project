public class ForLoopDemo {
    
   private static String strStgName = 'Qualification';
    public static void traditionalForLoop(){
        
        List<Opportunity> lstOpp = [SELECT Id, Name, StageName FROM Opportunity LIMIT 5000];
        
        Integer strtTime = Limits.getCPUTime(); //Fetch the time consumed so far
        //Iterate through all the opportunities
        //In an enhanced for-loop by iterating through collection oppList
        //Created a new variable "j" to hold the size(size will be calculated only once)
        for(Integer i=0, j=lstOpp.size(); i<j; i++){
            lstOpp[i].stageName = strStgName;
        }
        Integer endTime = Limits.getCPUTime(); //Get the time consumed so far
        //Print the time consumed by the for-loop
        system.debug('Time consumed by for-loop is '+(endTime-strtTime) +'ms');
        
    }
    
    public static void enhancedForLoop(){
        
        List<Opportunity> oppList = [SELECT Id, Name, StageName FROM Opportunity LIMIT 5000];
        
        Integer strtTime = Limits.getCPUTime(); //Fetch the time consumed so far
        //Iterate through all the opportunities
        //In an enhanced for-loop by iterating through collection oppList
        for(Opportunity opp : oppList){
            opp.stageName = strStgName;
        }
        Integer endTime = Limits.getCPUTime(); //Get the time consumed so far
        //Print the time consumed by the for-loop
        system.debug('Time consumed by for-loop is '+(endTime-strtTime) +'ms');
    }
    
}