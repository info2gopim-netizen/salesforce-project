public class RandomNumberGenerator
{
    public static void geneateRandomNumber()
    {
        Integer len = 10;
        Blob bKey = crypto.generateAesKey(128);
        System.debug('Blob Key'+ bKey);
        String key = EncodingUtil.convertToHex(bkey);
        System.debug('Encoding Key'+ Key);
        String pwd = key.substring(0, len);
        System.debug('Password: '+ pwd);
    }
}