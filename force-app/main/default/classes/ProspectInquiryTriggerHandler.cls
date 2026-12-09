public with sharing class ProspectInquiryTriggerHandler {
    private static final Set<String> MOVE_IN_STAGES = new Set<String>{'Move-In Prep', 'Moved In'};
    public static void validateInquiries(List<Prospect_Inquiry__c> inquiries) {
        for (Prospect_Inquiry__c inq : inquiries) {
            if (MOVE_IN_STAGES.contains(inq.Pipeline_Stage__c) && inq.Community_Unit__c == null) inq.Community_Unit__c.addError('An assigned Community Unit is required before Move-In Prep or Moved In.');
            if (inq.Pipeline_Stage__c == 'Waitlist' && (String.isBlank(inq.Waitlist_Priority__c) || inq.Waitlist_Priority__c == 'None')) inq.Waitlist_Priority__c.addError('Waitlist Priority must be set when Pipeline Stage is Waitlist.');
            if (inq.Pipeline_Stage__c == 'Moved In' && inq.Target_Move_In_Date__c == null) inq.Target_Move_In_Date__c.addError('Target Move-In Date is required before marking a prospect Moved In.');
        }
    }
}
