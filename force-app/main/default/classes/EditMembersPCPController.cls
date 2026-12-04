public class EditMembersPCPController {

    /********************************************************************
  Purpose:  Get PCP details of Member                                                     
  Parameters: NA
  Returns: wrapper
  comment: logic is part of future US                                             
  ********************************************************************/  
  
   @AuraEnabled
  public static dscwrapper  getPCPDetails(){ 
     
     String response = '{"status":"Success","activePcp":{"Name":"DwayneJohn","GroupName":"FAMILYHEALTHCAREOFHAGERSTOWN","NPI":"193009","Address":"973ClemmieLand-Perris,PA33388","Phone":"1986589468","Fax":"1235695827","starteDate":"02/21/2023","EndDate":"09/21/2023"},"activePcd":{"Name":"Marklen","GroupName":"MARYLANDPRIMARYCAREPHYSICIANSLLC","NPI":"907856","Address":"2057KaraPines-Brookline,MT56664","Phone":"5669669948","Fax":"2272966918","starteDate":"04/21/2021","EndDate":"01/21/2021"},"pcpData":[{"ProviderName":"GwenTran","Type":"Medical Primary","GroupName":"FAMILYHEALTHCAREOFHAGERSTOWN","MemberID":"99899876","NPI":"109021","Address":"354NolanStravenue-RanchoPalosVerdes,WV48408","StartDate":"2021-06-09","EndDate":"2023-06-09","TermReason":"TermReason1"},{"ProviderName":"MateoNguyen","Type":"Medical Gynecologist","GroupName":"KIUMARCEKASHIMD","MemberID":"11229988","NPI":"109122","Address":"1344RodriguezGrove-Eastvale,MN12147","StartDate":"2023-05-09","EndDate":"2004-06-09","TermReason":"TermReason2"},{"ProviderName":"LucianFuller","Type":"Medical Gynecologist","GroupName":"FAMILYHEALTHCAREOFHAGERSTOWN","MemberID":"56696687","NPI":"109023","Address":"626MillerVia-BelAirSouth,KS74083","StartDate":"1970-03-09","EndDate":"2010-06-09","TermReason":"TermReason3"},{"ProviderName":"JasmineYates","Type":"Dental Primary","GroupName":"MARYLANDPRIMARYCAREPHYSICIANSLLC","MemberID":"91389093","NPI":"109024","Address":"822BergstromValleys-Kingsport,TX10937","StartDate":"2001-06-09","EndDate":"2000-07-09","TermReason":"TermReason4"},{"ProviderName":"EmilBurgess","Type":"Dental Primary","GroupName":"KIUMARCEKASHIMD","MemberID":"22729668","NPI":"109024","Address":"28977DestineeBridge-Hartford,CT30016","StartDate":"1980-06-08","EndDate":"2023-06-09","TermReason":"TermReason5"},{"ProviderName":"AntonHanson","Type":"Dental Primary","GroupName":"MARYLANDPRIMARYCAREPHYSICIANSLLC","MemberID":"22729668","NPI":"109025","Address":"751JennyferViews-Arvada,VT52716","StartDate":"1980-06-08","EndDate":"2023-06-09","TermReason":"TermReason6"}]}';
     return  (dscwrapper)System.JSON.deserialize(response, dscwrapper.class) ; 
   
  
  }
  
  
// wrapper 
  public class dscwrapper{
 
   @AuraEnabled public String status;
   @AuraEnabled public ActivePcp activePcp;
   @AuraEnabled public ActivePcp activePcd;
   @AuraEnabled public List<PcpData> pcpData;
  }

  public class ActivePcp {
   @AuraEnabled	public String Name;
   @AuraEnabled	public String GroupName;
   @AuraEnabled	public String NPI;
   @AuraEnabled	public String Address;
   @AuraEnabled	public String Phone;
   @AuraEnabled	public String Fax;
   @AuraEnabled	public String starteDate;
   @AuraEnabled	public String EndDate;
  }

    public class PcpData {
   @AuraEnabled	public String ProviderName;
   @AuraEnabled	public String Type;
   @AuraEnabled	public String GroupName;
   @AuraEnabled	public String MemberID;
   @AuraEnabled	public String NPI;
   @AuraEnabled	public String Address;
   @AuraEnabled	public String StartDate;
   @AuraEnabled	public String EndDate;
   @AuraEnabled	public String TermReason;
  }

  
  


}