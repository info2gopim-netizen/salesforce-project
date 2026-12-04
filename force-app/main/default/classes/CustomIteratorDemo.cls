//Implementing Iterator class
global class CustomIteratorDemo implements Iterator<Opportunity>{
    
    List<Opportunity> listOpps{set;get;}
    Integer i{set;get;}
    public CustomIteratorDemo(){
        //initializing variables 
        i=0;
        listOpps = [SELECT id,Name,AccountId,Account.name,Amount,StageName,CloseDate FROM Opportunity LIMIT 10];
    }
   
    global Boolean hasNext(){
         System.debug('ListOpps'+ i);
        if(i >= listOpps.size()){ //checking the condtion if i value is greater than list then return false else true
            return false;
        }
        else{
            return true;
        }
    }
    
    global Opportunity next(){
        //Here 10 is the orbitrary constant in this example that represents the maximum size of the list.
        if(i == 10){
            return null;
        }
        i++;
        return listOpps[i-1];
    }
    
}