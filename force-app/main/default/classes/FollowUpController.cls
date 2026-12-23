public with sharing class FollowUpController {
   
    @AuraEnabled
public static Id createFollowUp(Id leadId, Date followUpDate, String notes) {
    try {
        Follow_Up__c followUp = new Follow_Up__c();
        followUp.Lead__c = leadId;
        followUp.Follow_Up_Date__c = followUpDate;
        followUp.Notes__c = notes;
        followUp.Status__c = 'Planned';

        insert followUp;
        return followUp.Id;
    } catch (Exception ex) {
        ErrorLogger.logError('FollowUpController', 'createFollowUp', ex.getMessage(), String.valueOf(leadId));
        throw new AuraHandledException('Unable to create follow-up.');
    }
}

@AuraEnabled(cacheable=true)
public static List<Follow_Up__c> getFollowUps(Id leadId) {
    return [
        SELECT Id, Name, Follow_Up_Date__c, Status__c, Notes__c, Owner.Name
        FROM Follow_Up__c
        WHERE Lead__c = :leadId
        ORDER BY Follow_Up_Date__c ASC
    ];
}

@AuraEnabled
public static void markFollowUpCompleted(Id followUpId) {
    try {
        Follow_Up__c followUp = new Follow_Up__c(
            Id = followUpId,
            Status__c = 'Completed'
        );

        update followUp;
    } catch (Exception ex) {
        ErrorLogger.logError('FollowUpController', 'markFollowUpCompleted', ex.getMessage(), String.valueOf(followUpId));
        throw new AuraHandledException('Unable to update follow-up.');
    }
}


}