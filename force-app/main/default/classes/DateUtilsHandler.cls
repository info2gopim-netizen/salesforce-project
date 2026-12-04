public class DateUtilsHandler
{
    
     //method to handle potential checks against two dates
    public static Date CheckDates(Date date1, Date date2) {
        //if date2 is within the next 30 days of date1, use date2.  Otherwise use the end of the month
        if(DateWithin30Days(date1,date2)) {
            return date2;
        } else {
            return SetEndOfMonthDate(date1);
        }
    }
    
    //method to check if date2 is within the next 30 days of date1
    public static Boolean DateWithin30Days(Date date1, Date date2) {
        //check for date2 being in the past
        if( date2 < date1) { return false; }
        
        //check that date2 is within (>=) 30 days of date1
        Date date30Days = date1.addDays(30); //create a date 30 days away from date1
        if( date2 >= date30Days ) { return false; }
        else { return true; }
    }
    
    //method to return the end of the month of a given date
    public static Date SetEndOfMonthDate(Date date1) {
        Integer totalDays = Date.daysInMonth(date1.year(), date1.month());
        Date lastDay = Date.newInstance(date1.year(), date1.month(), totalDays);
        return lastDay;
    }
    
    //Convertig flat value to date format
    public static void getFormattedDateValue()
    {
        String myDate = '20171117090900';
        Integer yearId = Integer.ValueOF(myDate.substring(0,4));   
        Integer monthId = Integer.ValueOF(myDate.substring(4,6));   
        Integer dayId =  Integer.ValueOF(myDate.substring(6,8));   
        Integer hourId = Integer.ValueOF(myDate.substring(8,10));   
        Integer minuteId = Integer.ValueOF(myDate.substring(10,12));   
        Integer secondsId = Integer.ValueOF(myDate.substring(12,14));  
        
        Datetime datetimeVal = Datetime.newInstance(yearId,monthId,dayId,hourId,minuteId,secondsId);
        String strConvertedDate = datetimeVal.format('dd/MM/yyyy - HH:mm:ss');
        System.debug('Date Value2==>  '+ strConvertedDate);
        
    }
    
    //Converting date value from YYYY-MM-DD to DD/MM
    
    public static void getFormattedDateValue2()
    {
        String myDate = '2018-11-14';
        Integer yearId = Integer.ValueOF(myDate.substring(0,3));   
        Integer monthId = Integer.ValueOF(myDate.substring(5,6));   
        Integer dayId =  Integer.ValueOF(myDate.substring(8,9));   
        
        Datetime datetimeVal = Datetime.newInstance(yearId,monthId,dayId);
        String strConvertedDate = datetimeVal.format('dd/MM/yyyy - HH:mm:ss');
        System.debug('Date Value2==>  '+ strConvertedDate);
        
    }
    
    
    public static String getDayandMonth2(Date dateVale,Integer remDays)
    {
        String  nextbillingDateval;
        if(dateVale!= null && remDays > 0)
        {
            //calculate the billing date and return in the format 'DD/MM (x dias)'.
            nextbillingDateval = String.ValueOF(dateVale.day()) + '/' + String.ValueOF(dateVale.month()) + ' (' +String.ValueOF(remDays)+' days)' ;
            System.debug('Result of Date ***'+ nextbillingDateval);
        }
        return nextbillingDateval;
    }
    
    /**
* @description: This Method is used to convert date format from 2018-11-07 00:00:00 ==> 07/11/2018 17:09(dd / mm / yyyy HH:MM)
* @param: args inputDate 
* @return: String It will return the formatted Date Value.
* @Author: Gopi Marri
*/
    public static String getFormattedDate1()
    {
        String inputDate = '2018-11-07 00:00:00';
        String formattedDate;
        if(inputDate != null)
        {
            Integer yearId = Integer.ValueOF(inputDate.substring(0,4)); 
            Integer monthId = Integer.ValueOF(inputDate.substring(5,7)); 
            Integer dayId =  Integer.ValueOF(inputDate.substring(8,10));  
            Integer hourId = Integer.ValueOF(inputDate.substring(12,13)); 
            Integer minuteId = Integer.ValueOF(inputDate.substring(15,16));   
            Integer secondsId = Integer.ValueOF(inputDate.substring(18,19));  
            Datetime datetimeVal = Datetime.newInstance(yearId,monthId,dayId,hourId,minuteId,secondsId);
            formattedDate = datetimeVal.format('dd/MM/yyyy HH:mm');
            System.debug('Date Value2==>  '+ formattedDate);
            
            //Mehtod-2 date
            DateTime dt = DateTime.valueOf('2018-11-07 00:00:00');
            String dateString = dt.format('dd/MM/yyyy HH:mm');
            System.debug(dateString); // 07/11/2018 00:00
        }
        return formattedDate;
    }
    
       /**
* @description: This Method is used to convert date format from 2018-11-07 00:00:00 ==> 07/11/2018 17:09(dd / mm / yyyy HH:MM)
* @param: args inputDate 
* @return: String It will return the formatted Date Value.
* @Author: Gopi Marri
*/
    public static String getDateDDMMYYYHHMM(String inputDate)
    {
        //String inputDate = '2018-11-07 00:00:00';
        String formattedDate;
        if(inputDate != null)
        {
            //Mehtod-2 date
            DateTime dt = DateTime.valueOf(inputDate);
            formattedDate = dt.format('dd/MM/yyyy HH:mm');
        }
        return formattedDate;
    }
    
    
     /************************************************************************************
* Method Name       :   customFormatDate
* Usage             :   To construct date in YYYY-MM-DD format as formatDate function is retrieving junk data.
*                       Eg - Todays' date 2020-02-03 is being returned as 2020-02-33.
* Author            :   Gopi Marri
* Last Modified By  :  
* Version           :   1.0
* Params            :   String, String,String, String, String
*
*************************************************************************************/
    public static String customFormatDate(Date dateVal) {
        
        String dateFormatString = 'yyyy-MM-dd';
        Date d = dateVal;
        Datetime dt = Datetime.newInstance(d.year(), d.month(),d.day());
        String formattedDate = dt.format(dateFormatString);
        System.debug('Formatted Date**'+formattedDate);
        return formattedDate;
    }
    
}