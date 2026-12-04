public inherited sharing class InheritedSharingClass {
    
    public List<Contact> getAllTheSecrets(){
        return [select Name from Contact];
    }

}