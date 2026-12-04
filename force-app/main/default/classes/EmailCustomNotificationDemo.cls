public class EmailCustomNotificationDemo {
    
    public static void sendCustomNotification() {
        Messaging.CustomNotification notification = new Messaging.CustomNotification();
        notification.setBody('This is body of the custom notification!');
        notification.setTitle('Hi this is first notification sent using apex!');
        notification.setSenderId(Userinfo.getUserId());
        CustomNotificationType type = [SELECT Id FROM CustomNotificationType WHERE DeveloperName = 'GM_Notification'];
        notification.setNotificationTypeId(type.id);
        notification.setTargetId([SELECT Id,Name FROM Contact WHERE Name='Gopi Marri'].Id); // target object id
        notification.send(new Set<String> { Userinfo.getUserId() });
    }
    
}