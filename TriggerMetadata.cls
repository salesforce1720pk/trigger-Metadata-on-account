public with sharing class TriggerMetadata {

    @AuraEnabled(cacheable=false)
    public static List<String>  triggerCallout(){

        //make endpoint
        String baseUrl = URL.getOrgDomainURL().toExternalForm();
        String endpoint = baseUrl+'/services/data/v60.0/tooling/query/?q=SELECT+Id,Name,TableEnumOrId,ApiVersion,Status,UsageAfterInsert,UsageAfterUpdate,UsageBeforeInsert,UsageBeforeUpdate+FROM+ApexTrigger+WHERE+TableEnumOrId=\'Account\'';
        System.debug(endpoint);

        // http request
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint(endpoint);
        request.setMethod('GET');
        request.setHeader('Authorization', 'Bearer ' + PASS_YOUR_ACCESS_TOKEN_HERE);
        request.setHeader('Content-Type', 'application/json');


        //send request
        HttpResponse response = http.send(request);

       // parsing the json
        Map<String, Object> jsonMap = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
        List<Object> records = (List<Object>) jsonMap.get('records');

        // display just name
        List<String> triggerNames = new List<String>();

        for (Object recordObj : records) {
            Map<String, Object> recordMap = (Map<String, Object>) recordObj;
            triggerNames.add((String) recordMap.get('Name'));
        }
        return triggerNames;

    }
}
