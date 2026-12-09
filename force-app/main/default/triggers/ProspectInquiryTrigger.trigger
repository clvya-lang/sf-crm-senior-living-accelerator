trigger ProspectInquiryTrigger on Prospect_Inquiry__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) { ProspectInquiryTriggerHandler.validateInquiries(Trigger.new); }
}
