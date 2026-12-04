@isTest
global class MKTsoapSforceComSbeleadsoaMock implements WebServiceMock {
    
    global void doInvoke(
        Object stub,
        Object request,
        Map<String, Object> response,
        String endpoint,
        String soapAction,
        String requestName,
        String responseNS,
        String responseName,
        String responseType) {
            // start - specify the response you want to send createSBELead
            MKTsoapSforceComSchemasClassSbeleadsoa.createSBELeadResponse_element response_x = new  MKTsoapSforceComSchemasClassSbeleadsoa.createSBELeadResponse_element();
            String responseNode = 'jljkTejljklj';
            response_x.result = responseNode;
            response.put('response_x', response_x); 
        }
}