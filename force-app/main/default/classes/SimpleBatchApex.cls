public with sharing class SimpleBatchApex implements Database.Batchable<String> {
    public Iterable<String> start(Database.BatchableContext BC) {
        return new List<String> { 'Do something', 'Do something else', 'And something more' };
    }

    public void execute(Database.BatchableContext info, List<String> strings) {
        // Do something really expensive with the string!
        String myString = strings[0];
        System.debug('myString**'+ myString);
    }

    public void finish(Database.BatchableContext info) {}
}