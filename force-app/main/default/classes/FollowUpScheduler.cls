
public with sharing class FollowUpScheduler implements Schedulable {

    public void execute(SchedulableContext sc) {

        Database.executeBatch(new FollowUpBatch(), 200);

    }
}
