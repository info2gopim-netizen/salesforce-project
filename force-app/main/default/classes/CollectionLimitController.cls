public class CollectionLimitController {
    
    public List<Account> collectionSizeVariable {get;set;}
    public CollectionLimitController(){
         collectionSizeVariable = new List<Account>();
        for(integer i = 0; i<2000;i++){
            collectionSizeVariable.add(new Account(Name='GM Test'+i, type='prospect'));
        }
    }

}