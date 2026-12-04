public class Integration_CallingPartnerEnterpriseWSDL {
    
    public static void callingPartnerWSDL(){
        String username = 'gopimarri@gm.com';
        String password = 'pranav@12345';
        partnerSoapSforceCom.Soap sp = new partnerSoapSforceCom.Soap();
        //Get the sessionId
        partnerSoapSforceCom.LoginResult loginResult = sp.login(username, password);
        System.debug('loginResult***'+ loginResult);
        //Set the sessionId
        AccountCreateWIthSoap.SessionHeader_element sessionHeader = new AccountCreateWIthSoap.SessionHeader_element();
        sessionHeader.sessionId = loginResult.sessionId;
        //Create a Account
        AccountCreateWIthSoap.Integration_AccountManager apexweb = new AccountCreateWIthSoap.Integration_AccountManager();
        apexweb.timeout_x =120000;
        apexweb.sessionHeader =sessionHeader;
        String response = apexweb.createAccount('Test','9878987675',12);
        system.debug(response);
    }
    
    /* public static void callingEnterpriseWSDL(){
String username = 'sbeintegrationuser@aetna.com.msfsb';
String password = 'MSFSBcvs!2';
enterpriseSoapSforceCom.Soap sp = new enterpriseSoapSforceCom.Soap();
enterpriseSoapSforceCom.LoginResult loginResult = sp.login(username, password);
System.debug('loginResult***'+ loginResult);
enterpriseSoapSforceCom.SessionHeader_element sessIonHdrObj = new enterpriseSoapSforceCom.SessionHeader_element();
sessIonHdrObj.sessionId = loginResult.sessionId;
}

public static void createLeadRecord(){
String username = 'sbeintegrationuser@aetna.com.msfsb';
String password = 'MSFSBcvs!2';
enterpriseSoapSforceCom.Soap sp = new enterpriseSoapSforceCom.Soap();
enterpriseSoapSforceCom.LoginResult loginResult = sp.login(username, password);
System.debug('loginResult***'+ loginResult);
SESSION_ID = loginResult.sessionId;
List<sobjectEnterpriseSoapSforceCom.sObject_x> lleadObj = new  List<sobjectEnterpriseSoapSforceCom.sObject_x>();
//sobjectEnterpriseSoapSforceCom.sObject_x leadObj = new  sobjectEnterpriseSoapSforceCom.sObject_x();
sobjectEnterpriseSoapSforceCom.SBE_lead_xc leadObj = new  sobjectEnterpriseSoapSforceCom.SBE_lead_xc();
enterpriseSoapSforceCom.Soap soapObj = new enterpriseSoapSforceCom.Soap();
enterpriseSoapSforceCom.SaveResult[] recordResult = soapObj.create(lleadObj);
} */
}