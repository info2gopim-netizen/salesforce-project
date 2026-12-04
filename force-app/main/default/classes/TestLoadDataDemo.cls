@isTest
public class TestLoadDataDemo {
    
    static testMethod  void testLoadData()
    {
        List<SObject> listAccts = Test.loadData(Account.sobjectType, 'SampleTestData');
        Account acct = (Account)listAccts[0];
        String name = acct.Name;
        System.debug('Accoun>>>'+name);
        System.assertEquals('sForceTest1', name);
        System.assertEquals(3, listAccts.size());
        for(Account acctObj: (List<Account>)listAccts)
        {
            System.debug('Account*****'+acctObj);
        }
    }
}