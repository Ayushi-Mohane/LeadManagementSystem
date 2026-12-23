public with sharing class ErrorLogger {
    public ErrorLogger() {

    }
    public static void logError(String className, String methodName, String errorMessage, String recordId) {
    try {
        Error_Log__c log = new Error_Log__c();
        log.Class_Name__c = className;
        log.Method_Name__c = methodName;
        log.Error_Message__c = errorMessage;
        log.Record_Id__c = recordId;
        log.Logged_Date__c = System.now();

        insert log;
    } catch (Exception ex) {
        System.debug('Error while logging exception: ' + ex.getMessage());
    }
}

}