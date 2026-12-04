public class ParkLocator {
    
    //System.debug(ParkLocator.country('India'));
    public static string[] country(String country) {
        parkService.parksImplPort park = new parkService.parksImplPort();
        return park.byCountry(country);
    }
}