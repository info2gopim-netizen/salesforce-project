global class OktaJITHandlerCtrl implements Auth.SamlJitHandler {

    public static Boolean assignPSInTest = false;
    private static final String EMAIL = 'Email';
    private static final String FIRSTNAME = 'FirstName';
    private static final String AGENCY_NAME = 'Agency Name';
    private static final String LASTNAME = 'lastName';
    private static final String BROKER_PSG = 'DBP_Broker_PSG';
    public static final String PROFILE_NAME = 'DBP Broker/Agency External User';

    @TestVisible
    private OktaJITHandlerCtrl() {}

    // Created below static method to handle PMD (MissingStaticMethodInNonInstantiatableClass) issue
    public static void toHandlePMD() {}

    private void handleUser(boolean create, User usrRec, Map<String, String> attributes, String federationIdentifier, String accountId) {
        usrRec.Username = attributes.get(FIRSTNAME) + attributes.get(LASTNAME) + '@carefirst.com.hc360.devba3';
        usrRec.FederationIdentifier = federationIdentifier;
        usrRec.Email = attributes.get(EMAIL);
        usrRec.FirstName = attributes.get(FIRSTNAME);
        usrRec.LastName = attributes.get(LASTNAME);
        
        Profile prfl = [SELECT Id FROM Profile WHERE Name = :PROFILE_NAME LIMIT 1];
        usrRec.ProfileId = prfl.Id;

        User currentUser = [SELECT LocaleSidKey, LanguageLocaleKey, TimeZoneSidKey, EmailEncodingKey 
                            FROM User WHERE Id = :UserInfo.getUserId() LIMIT 1];

        usrRec.LocaleSidKey = currentUser.LocaleSidKey;
        usrRec.LanguageLocaleKey = currentUser.LanguageLocaleKey;
        usrRec.TimeZoneSidKey = currentUser.TimeZoneSidKey;
        usrRec.EmailEncodingKey = currentUser.EmailEncodingKey;
        usrRec.ContactId = '0037500000S1jjyAAB';

        if (create) {
            String alias = (usrRec.FirstName == null) ? usrRec.LastName : usrRec.FirstName.charAt(0) + usrRec.LastName;
            usrRec.Alias = alias.length() > 5 ? alias.substring(0, 5) : alias;
        }
        assignPermissionToUser(JSON.serialize(usrRec), create);
    }

    @future
    private static void assignPermissionToUser(String userRecStr, Boolean create) {
        User usrRec = (User) JSON.deserialize(userRecStr, User.class);
        if (create) {
            insert usrRec;
        } else {
            update usrRec;
        }

        PermissionSetGroup psg = [SELECT Id FROM PermissionSetGroup WHERE DeveloperName = :BROKER_PSG LIMIT 1];
        List<PermissionSetAssignment> psaList = [SELECT Id FROM PermissionSetAssignment 
                                                 WHERE AssigneeId = :usrRec.Id AND PermissionSetGroupId = :psg.Id];
        if (psaList.isEmpty()) {
            if (Test.isRunningTest()) {
                Test.calculatePermissionSetGroup(psg.Id);
            }
            insert new PermissionSetAssignment(PermissionSetGroupId = psg.Id, AssigneeId = usrRec.Id);
        }
    }

    private String handleAccount(boolean create, User usr, Map<String, String> attributes, ID communityId) {
        String accountId = null;
        if (attributes.get(AGENCY_NAME) != '') {
            List<Account> accList = [SELECT Id, Name FROM Account WHERE Name = :attributes.get(AGENCY_NAME) LIMIT 1];
            if (!accList.isEmpty()) {
                accountId = accList[0].Id;
            } else {
                Account accRec = new Account(Name = attributes.get(FIRSTNAME), OwnerId = getDefaultAccountOwnerId());
                insert accRec;
                accountId = accRec.Id;
            }
        }
        return accountId;
    }

    private Id getDefaultAccountOwnerId() {
        return [SELECT Id FROM User WHERE UserRoleId != null LIMIT 1].Id;
    }

    private void handleJit(boolean create, User usr, Id samlSsoProviderId, Id communityId, Id portalId, String federationIdentifier, Map<String, String> attributes, String assertion) {
        try {
            if ((communityId != null || portalId != null) && !assignPSInTest) {
                String accountId = handleAccount(create, usr, attributes, communityId);
                handleUser(create, usr, attributes, federationIdentifier, accountId);
            }
        } catch (Exception ex) {
          //  PE_Logger.logException(ex, 'DSC_JITHandlerCtrl - handleJit', null, null);
          //  PE_Logger.log();
            throw ex;
        }
    }

    global User createUser(Id samlSsoProviderId, Id communityId, Id portalId, String federationIdentifier, Map<String, String> attributes, String assertion) {
        User usr = new User();
        Boolean create = true;
        List<User> userList = [SELECT Id, ContactId FROM User WHERE FederationIdentifier = :federationIdentifier LIMIT 1];
        if (!userList.isEmpty()) {
            usr = userList[0];
            create = false;
        }
        handleJit(create, usr, samlSsoProviderId, communityId, portalId, federationIdentifier, attributes, assertion);
        return usr;
    }

    global void updateUser(Id userId, Id samlSsoProviderId, Id communityId, Id portalId, String federationIdentifier, Map<String, String> attributes, String assertion) {
        User usr = [SELECT Id FROM User WHERE Id = :userId LIMIT 1];
        handleJit(false, usr, samlSsoProviderId, communityId, portalId, federationIdentifier, attributes, assertion);
    }
}