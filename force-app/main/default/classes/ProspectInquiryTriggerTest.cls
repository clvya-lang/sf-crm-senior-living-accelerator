@IsTest private class ProspectInquiryTriggerTest {
    @IsTest static void testValidWaitlist() {
        Prospect_Inquiry__c p = new Prospect_Inquiry__c(Name='TEST-WL', Pipeline_Stage__c='Waitlist', Waitlist_Priority__c='Priority 1 - Immediate');
        insert p;
        System.assertEquals('Waitlist', [SELECT Pipeline_Stage__c FROM Prospect_Inquiry__c WHERE Id=:p.Id].Pipeline_Stage__c);
    }
    @IsTest static void testBlocksMoveInWithoutUnit() {
        try { insert new Prospect_Inquiry__c(Name='BAD-UNIT', Pipeline_Stage__c='Move-In Prep'); System.assert(false); } catch (DmlException e) { System.assert(e.getMessage().contains('Community Unit')); }
    }
    @IsTest static void testBlocksWaitlistWithoutPriority() {
        try { insert new Prospect_Inquiry__c(Name='BAD-WL', Pipeline_Stage__c='Waitlist', Waitlist_Priority__c='None'); System.assert(false); } catch (DmlException e) { System.assert(e.getMessage().contains('Waitlist Priority')); }
    }
}
