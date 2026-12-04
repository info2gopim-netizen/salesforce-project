public class JSONHandler {
    
    public static void mergeTwoMapsWithKey(){
        Map<String,String> newConMap = new Map<String,String>{'004' => '{"CONTACTID":"004", "EMAIL":"abc@gmail.com", "FIRST_NAME":"Test", "TELEPHONE":"129922"}'};
            Map<String,String> newRoleMap = new Map<String,String>{'004' => '{"CONTACTID":"004", "PROJECTNAME":"Test"}'};
                Map<String,String> mergedMap = new Map<String,String>();
        
        for(String newConKey : newConMap.keySet()){
            String newConDataString = (String)newConMap.get(newConKey);
            Map<String, Object> newConData = (Map<String, Object>)JSON.deserializeUntyped(newConDataString);
            String newRoleDataString = (String)newRoleMap.get(newConKey);
            Map<String, Object> newRoleData = (Map<String, Object>)JSON.deserializeUntyped(newRoleDataString);
            
            Map<String, Object> tempMap = new Map<String, Object>();
            tempMap.putAll(newConData);
            tempMap.putAll(newRoleData);
            
            mergedMap.put(newConKey, JSON.serialize(tempMap));
        }
        
        System.debug('mergedMap' + mergedMap);
        
    }
    /*Simple JSON generation**/
    public static void contactJSON(){
        // fetching records from database
        List<contact> clist=[select id,name,email from contact limit 10];
        // serialization of records in JSON
        string convertedContactJsonString = JSON.serialize(clist); 
        system.debug(convertedContactJsonString +'JSON Data');
        
    }
    //{"SelectPlans":{"AppointmentBlock":{"BestMeetingPlaceRadio":"Home Address","Lookup_TimeSlots":"00U0q000002aYjvEAE"}}}
    public static void createComplexJSON(){
        Map<String, Object> mapLookup_TimeSlots = new Map<String, Object>();
        mapLookup_TimeSlots.put('Lookup_TimeSlots', '00U0q000002aYjvEAE');
        mapLookup_TimeSlots.put('BestMeetingPlaceRadio', 'Home Address');
        Map<String,Map<String,object>> appintMnt = new Map<String,Map<String,object>>();
        appintMnt.put('AppointmentBlock',mapLookup_TimeSlots);
        Map<String,Map<String,Map<String,object>>> mapSelectPlans = new Map<String,Map<String,Map<String,object>>>();
        mapSelectPlans.put('SelectPlans', appintMnt);
        Map<String, Object> outMap = new Map<String, Object>();
        outMap.put('SelectPlans',mapSelectPlans.get('SelectPlans'));
        string jsonstring = JSON.serialize(outMap);
        System.debug(jsonstring);
    }
    
    /** Below method is used to create webservice request body from Apex to JSON*/
    public static String createWSRequestBody(){
        
        //Root Tag
        Map<String,Object> body = new Map<String,Object>();
        
        //List of body parameters.
        List<Map<String,Object>> listBodyParamsObj = new List<Map<String,Object>>();
        
        //Inside Body Params
        Map<String,Object> bodyParam1 = new Map<String,Object>();
        bodyParam1.put('City', '1');
        bodyParam1.put('Street', 'Gopi');
        bodyParam1.put('PinCode', 'Marri');
        listBodyParamsObj.add(bodyParam1);
        
        Map<String,Object> bodyParam2 = new Map<String,Object>();
        bodyParam2.put('City', '1');
        bodyParam2.put('Street', 'Gopi');
        bodyParam2.put('Pincode', 'Marri');
        listBodyParamsObj.add(bodyParam2);
        
        //Request Parameters
        Map<String,Object> bodyReq = new Map<String,Object>();     
        
        bodyReq.put('FirstName','Pranav');
        bodyReq.put('LastName','M');
        bodyReq.put('Phone','1233455667');       
        bodyReq.put('address',listBodyParamsObj);
        
        //Adding body parameters to body roo node
        body.put('body',bodyReq);
        
        System.debug('JSON Request Body***'+ JSON.serialize(body));
        return JSON.serialize(body);
        
    }
    
    @TestVisible
    private static Map<String, String> jsonPayLoadProcessing(String jsonPayload){
        
        /*        String jsonPayLoadPage = ApexPages.currentpage().getParameters().get('VF_test');
if( !String.isBlank(jsonPayLoad)){
payLoadMap = jsonPayLoadProcessing(jsonPayLoad);
}*/
        
        String jsonPayloadStr = '[{"key":"ANI","value":"9724760394"},{"key":"TFN","value":"83332068760"},{"key":"TFNDescription","value":"2022_AHA_ALWAYSON_DISPLAY_1_NONMTG"},{"key":"PRODUCT","value":"MAPD"},{"key":"TIMING","value":"ALWAYS ON"},{"key":"CAMPAIGNCODE","value":"25A13"},{"key":"CAMPAIGNNAME","value":"2022_ALWAYSON_ACQ_MAPD_LOCKIN"},{"key":"BRAND","value":"AETNA"},{"key":"ZIPCODE","value":"75035"},{"key":"LANGUAGE","value":"ENGLISH"},{"key":"RSVP_TO_CALLCENTER","value":"N"},{"key":"SESSIONID","value":"bb492e198ba95a6d7bc6002463781d2e"}]';
        
        //Iterate each value
        List<Object> listObjJSOnPayld = (List<Object>)JSON.deserializeUntyped(jsonPayloadStr);
        //Iterate each value
        Map<String, String> caseValuesMap = new Map<String, String>();
        for(Object eachObjVal: listObjJSOnPayld){
            Map<String, Object> mapEachVal = (Map<String, Object>)eachObjVal;
            caseValuesMap.put(String.valueOf(mapEachVal.get('key')), String.valueOf(mapEachVal.get('value')));
        }
        return caseValuesMap;
    } 
    
    public static Map<String,Object> createListRequestBody(){
        
        Map<String,Object> body = new Map<String,Object>();  //Main body root node
        Map<String,Object> bodyReqParams = new Map<String,Object>();
        List<Map<String,Object>> listCons = new List<Map<String,Object>>(); //List Of Contacts
        List<Map<String,Object>> listAccts = new List<Map<String,Object>>(); //List Of Accounts
        
        List<Contact> listOfCons = [SELECT FirstName,LastName,Phone,CreatedDate FROM Contact LIMIT 2];
        for(Contact con: listOfCons){
            listCons.add(new Map<String,Object>{'Firstname'=>con.FirstName,'CreatedDate'=>con.CreatedDate,'Phone'=>con.Phone}); 
        }
        
        List<Account> listaccs = [SELECT Name,Industry,Phone,CreatedDate FROM Account LIMIT 2];
        for(Account acct: listaccs){
            listAccts.add(new Map<String,Object>{'Name'=>acct.Name,'Industry'=>acct.Industry,'CreatedDate'=>acct.CreatedDate}); 
        }
        
        bodyReqParams.put('Contact', listCons);
        bodyReqParams.put('Account', listAccts);
        bodyReqParams.put('TotalContacts', listCons.size());
        bodyReqParams.put('TotalAccounts', listAccts.size());
        body.put('body',bodyReqParams);
        System.debug('JSON Request Body***'+ JSON.serialize(body)); 
        return body;  
    }
    
    /**Below method is used to read the complex JSON structure and return as map**/
    public static Map<String,Object> readBigResponse(){
        
        Map<String,Object> returnResult = new Map<String,Object>();
        List<Map<String,String>> attibutesInfo = new List<Map<String,String>>();
        String responseJson = '{"FAN_ATTCAT_000040":[{"$$AttributeDefinitionStart$$":null,"objectid__c":"01tc000000578L1AAI","attributeid__c":"a0Jc0000008AjcuEAC","attributecategoryid__c":"a0Ic000000HHYRjEAP","categorycode__c":"FAN_ATTCAT_000040","categoryname__c":"Comportamiento Recurrencia","attributeuniquecode__c":"FAN_ATT_000020","attributeconfigurable__c":true,"attributedisplaysequence__c":"1","attributefilterable__c":true,"attributecloneable__c":true,"isactive__c":true,"attributedisplayname__c":"Modo de Recurrencia","displaysequence__c":"null","categorydisplaysequence__c":80,"customconfiguitemplate__c":null,"formatmask__c":null,"hasrule__c":false,"isconfigurable__c":false,"ishidden__c":false,"valueinnumber__c":null,"objecttype__c":"Product2","querycode__c":null,"isreadonly__c":true,"isquerydriven__c":false,"querylabel__c":null,"id":"a0G2a000004NGjvEAG","isrequired__c":false,"rulemessage__c":null,"uidisplaytype__c":"Dropdown","value__c":"C","valuedatatype__c":"Picklist","valuedescription__c":null,"isnottranslatable__c":false,"attributeRunTimeInfo":{"dataType":"Picklist","uiDisplayType":"Dropdown","default":[{"displayText":"Ciclo","id":"7fad6126-e54c-f1b9-f27a-43b16ed46106","sequence":10,"value":"C"}],"values":[{"displayText":"Ciclo","id":"7fad6126-e54c-f1b9-f27a-43b16ed46106","sequence":10,"value":"C"},{"displayText":"Unica vez","id":"770c401c-8a7e-e7d5-9386-1ec8b7940b37","sequence":20,"value":"O"},{"displayText":"Mismo que el plan","id":"5e31a6ff-a37f-664e-f2b0-bfbb80844c18","sequence":30,"value":"S"}],"selectedItem":{"displayText":"Ciclo","id":"7fad6126-e54c-f1b9-f27a-43b16ed46106","sequence":10,"value":"C"}},"$$AttributeDefinitionEnd$$":null},{"$$AttributeDefinitionStart$$":null,"objectid__c":"01tc000000578L1AAI","attributeid__c":"a0Jc0000008AjcwEAC","attributecategoryid__c":"a0Ic000000HHYRjEAP","categorycode__c":"FAN_ATTCAT_000040","categoryname__c":"Comportamiento Recurrencia","attributeuniquecode__c":"FAN_ATT_000022","attributeconfigurable__c":true,"attributedisplaysequence__c":"1","attributefilterable__c":true,"attributecloneable__c":true,"isactive__c":true,"attributedisplayname__c":"Comienzo de Ciclo","displaysequence__c":"null","categorydisplaysequence__c":80,"customconfiguitemplate__c":null,"formatmask__c":null,"hasrule__c":false,"isconfigurable__c":false,"ishidden__c":false,"valueinnumber__c":0,"objecttype__c":"Product2","querycode__c":null,"isreadonly__c":true,"isquerydriven__c":false,"querylabel__c":null,"id":"a0G2a000004NGjsEAG","isrequired__c":false,"rulemessage__c":null,"uidisplaytype__c":"Dropdown","value__c":"0","valuedatatype__c":"Picklist","valuedescription__c":null,"isnottranslatable__c":false,"attributeRunTimeInfo":{"dataType":"Picklist","uiDisplayType":"Dropdown","default":[],"values":[{"displayText":"<no aplica>","id":"811b30a2-305e-edea-8e90-84f9d21235cb","sequence":1,"value":"FAN_PKV_NOAPLICA"},{"displayText":"Con la activaci\u00f3n de la oferta","id":"46b414ad-21d1-92ab-d891-161b35426cba","sequence":10,"value":"FAN_PKV_ACTOFER"}],"selectedItem":{}},"$$AttributeDefinitionEnd$$":null},{"$$AttributeDefinitionStart$$":null,"objectid__c":"01tc000000578L1AAI","attributeid__c":"a0Jc0000008AjcxEAC","attributecategoryid__c":"a0Ic000000HHYRjEAP","categorycode__c":"FAN_ATTCAT_000040","categoryname__c":"Comportamiento Recurrencia","attributeuniquecode__c":"FAN_ATT_000023","attributeconfigurable__c":true,"attributedisplaysequence__c":"1","attributefilterable__c":true,"attributecloneable__c":true,"isactive__c":true,"attributedisplayname__c":"Mitad de Ciclo","displaysequence__c":"null","categorydisplaysequence__c":80,"customconfiguitemplate__c":null,"formatmask__c":null,"hasrule__c":false,"isconfigurable__c":false,"ishidden__c":false,"valueinnumber__c":null,"objecttype__c":"Product2","querycode__c":null,"isreadonly__c":false,"isquerydriven__c":false,"querylabel__c":null,"id":"a0G2a000004NGjuEAG","isrequired__c":false,"rulemessage__c":null,"uidisplaytype__c":"Dropdown","value__c":"N","valuedatatype__c":"Picklist","valuedescription__c":null,"isnottranslatable__c":false,"attributeRunTimeInfo":{"dataType":"Picklist","uiDisplayType":"Dropdown","default":[],"values":[{"displayText":"<no aplica>","id":"183903cb-c118-0eb2-a203-deb11119a35e","sequence":1,"value":"FAN_PKV_NOAPLICA"},{"displayText":"Prorrateo","id":"e6280ea7-e74a-79bc-f475-55719c7e26eb","sequence":10,"value":"FAN_PKV_PRORRATEO"},{"displayText":"Ciclo Fijo No Prorrateado","id":"9d52390f-8cb2-e91d-b8bc-8ade1eeeac0e","sequence":20,"value":"FAN_PKV_CICLOFIJO_NOPRORRATEO"}],"selectedItem":{}},"$$AttributeDefinitionEnd$$":null}]}';
        Map<String,Object> responseMap = (Map<String,Object>)JSON.deserializeUntyped(responseJson);
        List<Object> listFAN_ATTCAT_000040 = (List<Object>)responseMap.get('FAN_ATTCAT_000040');
        System.debug('List Size>>'+listFAN_ATTCAT_000040.size());
        try{
            if(listFAN_ATTCAT_000040.size() >0 ){
                for(Object eachItem: listFAN_ATTCAT_000040){
                    Map<String,Object> eachObject = (Map<String,Object>)eachItem;
                    Object attributeListObj = (Object)eachObject.get('attributeRunTimeInfo');
                    System.debug('attributeListObj**'+ attributeListObj);
                    
                    if( attributeListObj != null){
                        Map<String,Object> attributeMap = (Map<String,Object>)attributeListObj;
                        List<Object> listValues = (List<Object>)attributeMap.get('values');
                        
                        for(Object attVals:  listValues){
                            Map<String,Object> eachAttrb = (Map<String,Object>)attVals;
                            attibutesInfo.add(new Map<String,String>{'Sequence'=>String.valueOf(eachAttrb.get('sequence'))}); 
                            attibutesInfo.add(new Map<String,String>{'DisplayText'=>String.valueOf(eachAttrb.get('displayText'))}); 
                            attibutesInfo.add(new Map<String,String>{'value'=>String.valueOf(eachAttrb.get('value'))}); 
                            attibutesInfo.add(new Map<String,String>{'id'=>String.valueOf(eachAttrb.get('id'))}); 
                        }
                        
                    }
                }
                
            }
            returnResult.put('AttibuteInfo', attibutesInfo);
            System.debug('Final Information'+attibutesInfo );
            System.debug('Final Information'+JSON.serialize(returnResult) );
            
        }
        catch(Exception ex){
            returnResult.put('ErrorOccured', ex.getMessage());
        }
        return returnResult;
    }
    
    public Map<String,Object> constructJSONString(String type, String taxId, Object factorObj, 
                                                  String overrideTaxId, Object overrideFactorObj){
                                                      Map<String,String> tempMap = new Map<String,String>();
                                                      tempMap.put('type', String.isNotBlank(type) ? type : '');
                                                      tempMap.put('taxId', String.isNotBlank(taxId) ? taxId : '');
                                                      String factor = String.valueOf(factorObj);                                                        
                                                      tempMap.put('factor', String.isNotBlank(factor) ? factor : '');
                                                      tempMap.put('overrideTaxId', String.isNotBlank(overrideTaxId) ? overrideTaxId : '');
                                                      String overrideFactor = String.valueOf(overrideFactorObj);  
                                                      tempMap.put('overrideFactor',overrideFactor);
                                                      Map<String,Object> returnMapData = new Map<String,Object>();                                                     
                                                      returnMapData.put('commissionAgreement',new List<Map<String,Object>>{tempMap});                                                        
                                                      System.debug('JSON String**'+ System.JSON.serialize(returnMapData));
                                                      return returnMapData; 
                                                  }
    
    public static Map<String, Object> getBalanceInfo()
    {
        Map<String, Object> balanceMap = new Map<String, Object>();
        List<Object>  consumptionList = new List<Object>();
        List<String> consumpString = new List<String>();
        String consumptionType = null;
        
        try
        {
            String ifs018Resp = '{ "listaInfoBalance": { "infoBalance": [ { "listaDeBalances": { "balance": [ { "detalleBalance": { "detalleItemBalance": [ { "fechaVigenciaHastaProdAdq": "2017-12-31 00:00:00", "fechaVigenciaDesdeProdAdq": "2017-09-01 00:00:00", "saldoAnteriorBalance": "0.0000", "saldoBalance": "1425.6900", "codBalance": "701000000000000004" } ] }, "codMoneda": "ARS", "flagReembolsoEfectivo": "N", "flagCuentaDeposito": "N", "saldoPorTipoBalance": "1425.6900", "codTipoBalance": "C_MAIN_BILLING_ACCOUNT" } ] }, "codCuenta": "2380001051410001", "saldoPorTipoBalance": "0.0000" }, { "listaCicloFacturacion": { "cicloFacturacion": [ { "detalleCicloFacturacion": { "detalleItemCicloFacturacion": [ { "codMoneda": "ARS", "balanceCuenta": "859.6500" } ] }, "fechaVencimientoFacturacion": "2018-08-10 00:00:00", "fechaCorteFacturacion": "2018-07-30 00:00:00", "fechaInicioFacturacion": "2018-07-01 00:00:00", "cicloFacturacion": "20180701" }, { "detalleCicloFacturacion": { "detalleItemCicloFacturacion": [ { "codMoneda": "ARS", "balanceCuenta": "20.0400" } ] }, "fechaVencimientoFacturacion": "2018-09-10 00:00:00", "fechaCorteFacturacion": "2018-08-31 00:00:00", "fechaInicioFacturacion": "2018-08-01 00:00:00", "cicloFacturacion": "20180801" } ] }, "listaDeBalances": { "balance": [ { "detalleBalance": { "detalleItemBalance": [ { "fechaVigenciaHastaProdAdq": "2017-12-31 00:00:00", "fechaVigenciaDesdeProdAdq": "2018-07-01 00:00:00", "saldoAnteriorBalance": "0.0000", "saldoBalance": "0.0000", "codBalance": "701000000000000004" } ] }, "codMoneda": "ARS", "flagReembolsoEfectivo": "N", "flagCuentaDeposito": "N", "saldoPorTipoBalance": "0.0000", "codTipoBalance": "C_MAIN_BILLING_ACCOUNT" } ] }, "listaInfoCredito": { "infoCredito": [ { "codTipoPerfilCrediticio": "string", "nombrePerfilCrediticio": "string", "limiteCreditoActual": "0.0000", "limiteCreditoConsumido": "0.0000", "limiteCreditoRemanente": "0.0000", "codMoneda": "ARS", "listaInfoCuentaCredito": { "infoCuentaCredito": [ { "codPerfilCrediticio": "Unknown Type: Long", "tipoPerfilCrediticio": "string", "limiteCreditoOriginal": "Unknown Type: Long", "fechaVigenciaPerfilDesde": "2018-07-31 00:00:00", "fechaVigenciaPerfilHasta": "2018-08-31 00:00:00" } ] } } ] }, "codCuenta": "2380001051310001", "saldoPorTipoBalance": "880.0500" } ] } }';
            
            Map<String, Object> infoBalanceMapObj = (Map<String, Object>)JSON.deserializeUntyped(ifs018Resp);
            Map <String, Object> infoBalanceMap =(Map <String, Object>)infoBalanceMapObj.get('listaInfoBalance');
            List<Object> infoBalanceList = GetListObjectsFromMap.getListObjectsFromMap(infoBalanceMap, 'infoBalance');
            Map<String, Object> fieldsMap = new Map<String, Object>();
            if(infoBalanceList.size() > 0)
            {
                for (Object balanceobj : infoBalanceList )
                {
                    fieldsMap = new Map<String, Object>();
                    Map<String, Object> infoBalanceobj = (Map<String, Object>)balanceobj;
                    Map <String, Object> balMap = (Map <String, Object>)infoBalanceobj.get('listaDeBalances');
                    List<Object> balanceList = GetListObjectsFromMap.getListObjectsFromMap(balMap, 'balance');
                    
                    if(balanceList.size() > 0)
                    {
                        for (Object obj : balanceList )
                        {
                            Map<String, Object> balanceobjMap = (Map<String, Object>)obj;
                            if(String.valueOf(balanceobjMap.get('codTipoBalance')) == 'C_MAIN_BILLING_ACCOUNT') //PFTA-11259
                            {
                                consumptionType = 'RechargeBlance';
                                fieldsMap.put('RechargeBlance',Decimal.valueOf((String)balanceobjMap.get('saldoPorTipoBalance')));
                            }
                            else  if(String.valueOf(balanceobjMap.get('codTipoBalance')) == 'C_BA_ABONO_FIJO')
                            {
                                consumptionType = 'MonthlyBalance';
                                fieldsMap.put('MonthlyBalance',Decimal.valueOf((String)balanceobjMap.get('saldoPorTipoBalance')));
                            }
                            else
                            {
                                consumptionType = 'PromotionalBalance';
                                fieldsMap.put('PromotionalBalance',Decimal.valueOf((String)balanceobjMap.get('saldoPorTipoBalance')));
                            }
                            fieldsMap.put('ConsumptionType',consumptionType);
                            Map<String, Object> balDetailsobjMap = (Map<String, Object>)balanceobjMap.get('detalleBalance');
                            List<Object> detalleItemBalanceList = GetListObjectsFromMap.getListObjectsFromMap(balDetailsobjMap, 'detalleItemBalance');
                            
                            if(detalleItemBalanceList.size() > 0)
                            {
                                for(Object itemObj : detalleItemBalanceList )
                                {
                                    Map<String, Object> balItemobjMap = (Map<String, Object>)itemObj;
                                    fieldsMap.put('AssignedAmount',String.valueOf(balItemobjMap.get('saldoBalance')));
                                    fieldsMap.put('AvailableAmount',String.valueOf(balItemobjMap.get('saldoAnteriorBalance')));
                                    fieldsMap.put('AssignmentDate',getFormattedDate(String.valueOf(balItemobjMap.get('fechaVigenciaHastaProdAdq'))));
                                    fieldsMap.put('ExpireDate',getFormattedDate(String.valueOf(balItemobjMap.get('fechaVigenciaDesdeProdAdq'))));
                                }
                            }
                        }
                    }
                    consumptionList.add(fieldsMap);
                    consumpString.add(String.valueOf(fieldsMap.get('AssignedAmount')));
                    System.debug('****fieldsMap out****'+fieldsMap);
                    
                }
                
            }
            System.debug('consumptionList0****'+consumptionList[0]);
            System.debug('consumptionList size****'+consumptionList.size());
            System.debug('consumptionList1****'+consumptionList[1]);
            System.debug('consumpString***'+ consumpString);
            balanceMap.put('BalanceInfo',consumptionList);
            return balanceMap;
        }
        catch(Exception ex)
        {
            System.debug('Error en CompleteWithBalance: '+ ex.getMessage());
            throw ex;
        }
        
    }
    
    /**
* @description: This Method is used to convert date format from 2018-11-07 00:00:00 ==> 07/11/2018 17:09(dd / mm / yyyy HH:MM)
* @param: args inputDate 
* @return: String It will return the formatted Date Value.
* @Author: Gopi Marri
*/
    public static String getFormattedDate(String inputDate)
    {
        String DATE_FORMAT_VAL = 'dd/MM/yyyy HH:mm';
        //String inputDate = '2018-11-07 00:00:00';
        String formattedDate;
        if(inputDate != null)
        {
            //Mehtod-2 date
            DateTime dt = DateTime.valueOf(inputDate);
            formattedDate = dt.format(DATE_FORMAT_VAL);
        }
        return formattedDate;
    }
    
    /************************************************************************************
* Method Name       :   getComparePlanDataJSON
* Usage             :   Method is used to transform the JSON structure for ComparePlandocument and used in the smallGroup_ComparePlansDocGen IP.
* Date              :   09/Feb/2022
* @param            :   <Map<String, Object> inputMap, <Map<String, Object> outMap
* @return           :   returns the outMap with the Transformed JSON.
*************************************************************************************/
    // the method is used to send contract renenwal mail to the respective account team members
    public static void getComparePlanDataJSON(Map<String,Object> outMap){
        
        String inputJSON ='{"comparePlanData":{"itemscount":2,"coverages":[],"attributes":[{"values":["2022_AHPHMO22118-00","2022_AHPHMO22113-00"],"label":"Product Code"},{"values":["HMO","HMO"],"label":"Product Segment"},{"values":["$1400","$250"],"label":"Deductible"},{"values":["$0","$0"],"label":"Inpatient Hospital Benefit"},{"values":["Silver","Gold"],"label":"Metal Tier"},{"values":["$7000","$5000"],"label":"Out of Pocket Maximum"},{"values":["$0","$0"],"label":"PCP Co-Pay"},{"values":["$0","$0"],"label":"Specialist Co-pay"},{"values":["AHP","AHP"],"label":"Type"}],"headers":[{"price":"0.00","label":"22 AP HMO 10-70 CINS U D1400X2 HSA"},{"price":"0.00","label":"22 AP HMO 10-CO 2000 A D0250X2"}],"ContextId":"GMGM"}}';
        Map<String, Object> inputMapObj = (Map<String, Object>)JSON.deserializeUntyped(inputJSON); 
        List<Map<String, Object>> listPlansMap = new List<Map<String, Object>>();
        Map<string , List<string>> attributeMap = new Map<string , List<string>>();
        List<string> productNameList = new List<string>();
        List<string> productPriceList = new List<string>();        
        Map<String, Object> comparePlanObj = (Map<String, Object>)inputMapObj.get('comparePlanData');
        List<Object> listHeaders = (List<Object>)comparePlanObj.get('headers');
        List<Object> listAttribts = (List<Object>)comparePlanObj.get('attributes');
        
        for(Object eachAttrObj: listAttribts){
            Map<String, Object> eachAttrbtMap = (Map<String, Object>)eachAttrObj;
            String label = String.valueOf(eachAttrbtMap.get('label'));       
            List<String> valueList = new List<string>();
            valueList = (List<string>)JSON.deserialize(JSON.serialize(eachAttrbtMap.get('values')),List<string>.class);
            /*
string attributeVal = String.valueOf(eachAttrbtMap.get('values')).removeEnd(')').removeStart('(');

if(attributeVal.contains('$')){

valueList  = new List<String>(attributeVal.split('\\$'));
List<string> tempList = new List<string>();
for(integer z = 0 ; z<valueList.size();z++){
if(String.IsNotBlank(valueList[z])){                
tempList.add('$'+valueList[z].replaceAll( '\\s+', '').removeEnd(','));
}
}
valueList.clear();
valueList = tempList;

} else{
valueList = new List<String>(String.valueOf(eachAttrbtMap.get('values')).removeEnd(')').removeStart('(').split(',')); 
} */
            attributeMap.put(label , valueList);
            //attributeMap.put(label , new List<String>(String.valueOf(eachAttrbtMap.get('values')).removeEnd(')').removeStart('(').split(',')));  
        }
        for(Object eachHeader: listHeaders){            
            Map<String, Object> eachHeaderMap = (Map<String, Object>)eachHeader;
            if(eachHeaderMap.get('label') != null){
                productNameList.add(String.ValueOf(eachHeaderMap.get('label')));                
            }
            if(eachHeaderMap.get('price') != null){
                productPriceList.add(String.ValueOf(eachHeaderMap.get('price')));
            } 
        }
        attributeMap.put('label', productNameList);   
        attributeMap.put('price', productPriceList); 
        for(Integer i = 0 ; i < attributeMap.get('Product Code').size(); i++){
            
            Map<String, Object> productSet = new Map<String, Object>();
            productSet.put('ProductSegment',attributeMap.get('Product Segment')[i]);   
            productSet.put('Deductible',attributeMap.get('Deductible')[i]);   
            productSet.put('InpatientHospitalBenefit',attributeMap.get('Inpatient Hospital Benefit')[i]);   
            productSet.put('MetalTier',attributeMap.get('Metal Tier')[i]);   
            productSet.put('OutofPocketMaximum',attributeMap.get('Out of Pocket Maximum')[i]);   
            productSet.put('PCPCoPay',attributeMap.get('PCP Co-Pay')[i]);   
            productSet.put('SpecialistCopay',attributeMap.get('Specialist Co-pay')[i]);   
            productSet.put('Type',attributeMap.get('Type')[i]); 
            productSet.put('ProductPrice',attributeMap.get('price')[i]);   
            productSet.put('ProductName',String.Valueof(attributeMap.get('label')[i])); 
            listPlansMap.add(productSet);
        }
        outMap.put('ComparePlanDetails',listPlansMap);
    }
}

/*JSONHandler handler = new JSONHandler();
Map<String,Object> result = handler.constructJSONString('gopi','12345','factorobj','tax','');
System.debug('Result**'+ result);
System.debug('JSON String**'+ System.JSON.serialize(result));*/