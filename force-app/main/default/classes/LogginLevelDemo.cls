public class LogginLevelDemo
{
    static final String sampleText = 'LogginLevelDemo**';
    public static void logginlevel_Debug()
    {
        System.debug(LoggingLevel.DEBUG, 'I am from logginlevel_debug:::::'+sampleText);
    }
    
    public static void logginlevel_Error()
    {
        System.debug(LoggingLevel.ERROR, 'I am from logginlevel_Error:::::'+sampleText);
    }
    
     public static void logginlevel_Info()
    {
        System.debug(LoggingLevel.INFO, 'I am from logginlevel_Info:::::'+sampleText);
    }
    
}