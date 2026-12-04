public with sharing class ProductJsonGenerator {

    public static String generateProductJsonFromObjectData() {
        // Initialize main map
        Map<String, Object> outMap = new Map<String, Object>();
        List<Object> productList = new List<Object>();

        // Define a list of product master records
        List<Map<String, Object>> productRecords = new List<Map<String, Object>>{
            new Map<String, Object>{
                'productName' => 'BlueChoice HMO HSA/HRA Gold 1700 Ded',
                'RQEIndicator' => 'D1',
                'pdpdid' => 'AHHMC036',
                'policytype' => 'HMO',
                'pdrcEffDt' => '01/01/2025',
                'pdrcEndDt' => '31/12/2100'
            },
            new Map<String, Object>{
                'productName' => 'BlueChoice HMO Referral Silver 5350 Ded',
                'RQEIndicator' => 'A',
                'pdpdid' => 'ACNMC00B',
                'policytype' => 'HMO',
                'pdrcEffDt' => '01/01/2025',
                'pdrcEndDt' => '31/12/2100'
            },
            new Map<String, Object>{
                'productName' => 'Preferred Dental',
                'RQEIndicator' => 'P',
                'pdpdid' => 'DDBDCA20',
                'policytype' => 'BlueDental EPO',
                'pdrcEffDt' => '01/07/2011',
                'pdrcEndDt' => '31/12/2030'
            }
        };

        for (Map<String, Object> prod : productRecords) {
            Map<String, Object> productWrapper = new Map<String, Object>();

            // Product details
            Map<String, Object> productDetail = new Map<String, Object>();
            productDetail.put('productName', prod.get('productName'));
            productDetail.put('embeddedDrugProductId', '');
            productDetail.put('category', 'Medical');
            productDetail.put('rateMethod', '');
            productDetail.put('pdrcEndDt', prod.get('pdrcEndDt'));
            productDetail.put('RQEIndicator', prod.get('RQEIndicator'));
            productDetail.put('pdrcEffDt', prod.get('pdrcEffDt'));
            productDetail.put('pdpdid', prod.get('pdpdid'));
            productDetail.put('policytype', prod.get('policytype'));
            productDetail.put('hiosid', '');

            productWrapper.put('products', productDetail);

            // Member based rates
            Map<String, Object> memberBasedRateDetail = new Map<String, Object>{
                'tobaccoRate' => '',
                'rate3' => '',
                'rate2' => '',
                'rate' => '',
                'ageMax' => '',
                'ageMin' => '',
                'rate5' => '',
                'rate4' => ''
            };

            Map<String, Object> memberRate = new Map<String, Object>{
                'subgroupid' => '',
                'memberBasedRate' => new List<Object>{ memberBasedRateDetail }
            };

            productWrapper.put('memberBasedRates', new List<Object>{ memberRate });

            // Product rates
            List<Object> productRates = new List<Object>();
            for (Integer i = 0; i < 3; i++) {
                Map<String, Object> rate = new Map<String, Object>{
                    'subgroupid' => '0001',
                    'individualchildrate' => '$105.00',
                    'individualspouserate' => '$100.00',
                    'individualrate' => '$105.00',
                    'medicarerate' => '$400.00',
                    'ratetype' => 'Deductible'
                };
                productRates.add(rate);
            }

            productWrapper.put('productRate', productRates);

            productList.add(productWrapper);
        }

        outMap.put('productList', productList);
        System.debug(JSON.serializePretty(outMap));
        return JSON.serializePretty(outMap);
    }
}