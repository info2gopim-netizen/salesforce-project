public with sharing class AccountSharingDemo {

    public static void createAllPossibleShares(Id accountId, Id userId) {

        // 1. MANUAL SHARE (only one allowed via Apex)
        AccountShare manualShare = new AccountShare();
        manualShare.AccountId = accountId;
        manualShare.UserOrGroupId = userId;
        manualShare.AccountAccessLevel = 'Edit';
        manualShare.OpportunityAccessLevel = 'Read';
        manualShare.CaseAccessLevel = 'Read';
        manualShare.RowCause = Schema.AccountShare.RowCause.Manual;

        insert manualShare;
        System.debug('Manual Share Created: ' + manualShare.Id);


        // 2. TEAM SHARE (creates AccountShare internally with RowCause = Team)
        AccountTeamMember teamMember = new AccountTeamMember();
        teamMember.AccountId = accountId;
        teamMember.UserId = userId;
        teamMember.TeamMemberRole = 'Sales Rep';

        insert teamMember;
        System.debug('Team Member Created');


        // 3. PRINT ALL ACCOUNT SHARES
        List<AccountShare> shares = [
            SELECT Id, UserOrGroupId, RowCause, AccountAccessLevel
            FROM AccountShare
            WHERE AccountId = :accountId
        ];

        System.debug('--- All Account Shares ---');
        for (AccountShare sh : shares) {
            System.debug(
                'RowCause: ' + sh.RowCause +
                ' | Access: ' + sh.AccountAccessLevel +
                ' | User/Group: ' + sh.UserOrGroupId
            );
        }
    }


    // DELETE ONLY MANUAL SHARES
    public static void deleteManualShares(Id accountId) {

        List<AccountShare> manualShares = [
            SELECT Id, RowCause
            FROM AccountShare
            WHERE AccountId = :accountId
            AND RowCause = 'Manual'
        ];

        delete manualShares;

        System.debug('Deleted Manual Shares: ' + manualShares.size());
    }
}