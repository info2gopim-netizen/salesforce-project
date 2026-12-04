public with sharing class InvokeRemoteActionController {

    public String accountName { get; set; }
    public String sNetworkId { get; set; }
    public static Account account { get; set; }
    public InvokeRemoteActionController() { 
        sNetworkId = Network.getNetworkId();
    } // empty constructor
    
    @RemoteAction
    public static Account getAccount(String accountName) {
        System.debug('networkId'+ Network.getNetworkId());
        account = [SELECT Id, Name, Phone, Type, NumberOfEmployees 
                   FROM Account WHERE Name = :accountName]; //Sample Account Name: Edge Communications
        return account;
    }
    
       /*
     * @return the Community ID for the community context in which the
     *         controller is operating, based on the location at which
     *         a particular Visualforce page is requested
     */
    public Id getNetworkId() {
        return Network.getNetworkId();
    }
}