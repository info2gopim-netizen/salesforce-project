public class ContactsJSONWrapper
{
    public cls_contacts[] contacts;
    
    public class cls_contacts 
    {
        public String id;	//c200
        public String name;	//Ravi Tamada
        public String email;	//ravi@gmail.com
        public String address;	//xx-xx-xxxx,x - street, x - country
        public String gender;	//male
        public cls_phone phone;
    }
    public class cls_phone 
    {
        public String mobile;	//+91 0000000000
        public String home;	//00 000000
        public String office;	//00 000000
    }
    
    public static ContactsJSONWrapper parse(String json)
    {
        return (ContactsJSONWrapper) System.JSON.deserialize(json, ContactsJSONWrapper.class);
    }
    
    
}