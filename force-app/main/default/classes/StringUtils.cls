public class StringUtils {
    public static String removeWhiteSpace(String varValue)
    {
        System.debug('Before with space Value'+varValue);
        System.debug('After without space Value'+varValue.deleteWhiteSpace());
        return varValue.deleteWhiteSpace();
    }
    

}