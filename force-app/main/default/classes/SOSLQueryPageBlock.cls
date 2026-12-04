public class SOSLQueryPageBlock {
    
    public string searchText {get;set;}
    
    public list<list<sObject>> soslResults {
        get {
            if(searchText != null && searchText != '') {
                soslResults = [FIND :searchText IN ALL FIELDS RETURNING  lead(name, email), Contact(name, email), Account(name, phone)];
            }
            return soslResults;
        }
        set;
    }
    
    public class searchResultRow{
        public string sObjectTypeName {get;set;}
        public sObject record {get;set;}
        
        public searchResultRow(sObject pObject) {
            record = pObject;
            sObjectTypeName = pObject.getSObjectType().getDescribe().getLabel();
        }
    }   
    
    public list<searchResultRow> searchResults {
        get {
            searchResults = new list<searchResultRow>();
            if(soslResults != null) {
                //Loop through the list of list of sObjects from our sosl query
                for(list<sObject> objectList : soslResults) {
                    for(sObject obj : objectList) {
                        searchResults.add(
                            new searchResultRow(obj)
                        );
                    }
                }
            }
            return searchResults;
        }
        set;
    }
    
    
}