import { LightningElement, api } from 'lwc';
const columns = [
    { label: 'First Name', fieldName: 'PrimaryFirstName', type: 'text' },
    { label: 'Last Name', fieldName: 'PrimaryLastName', type: 'text' },
    { label: 'Plan Name', fieldName: 'ProductName', type: 'text' },
    { label: 'Date Of Birth', fieldName: 'PrimaryBirthdate', type: "text" },
    { label: 'Primary Member Price', fieldName: 'PrimaryPrice', type: 'currency' },
    { label: 'Product Price', fieldName: 'ProductPrice', type: 'currency' }
  ];
  
export default class JsonHandlerDemo extends LightningElement {
    
    rowOffset = 0;
    columnsList = columns;
    error;
    
    productsJSONData = '{"Products":[{"ProductDetails":[{"DependentLastName":"Emp1","DependentFirstName":"Spouse","CensusMemberRelationship":"Spouse","CensusMemberPrice":548.59,"CensusMemberBirthdate":"07\/31\/1982"},{"DependentLastName":"Emp1","DependentFirstName":"Child1","CensusMemberRelationship":"Child","CensusMemberPrice":429.26,"CensusMemberBirthdate":"07\/28\/2000"}],"ProductPrice":1256.95,"ProductName":"23 AHP AHP-BANN Gold X PPO","PrimaryPrice":647.32,"PrimaryLastName":"Smith","PrimaryFirstName":"Employee1","PrimaryBirthdate":"05\/01\/1980","IF_HasDependents":true},{"ProductDetails":[{"DependentLastName":"Spectre","DependentFirstName":"Lucas","CensusMemberRelationship":"Spouse","CensusMemberPrice":666.4,"CensusMemberBirthdate":"03\/16\/1979"}],"ProductPrice":1332.8,"ProductName":"23 AHP AHP-BANN Gold X PPO","PrimaryPrice":666.4,"PrimaryLastName":"Spectre","PrimaryFirstName":"Employee3","PrimaryBirthdate":"11\/10\/1978","IF_HasDependents":true}]}';
    ConvertJSONToObject = JSON.parse(this.productsJSONData);
    ProductsData = this.ConvertJSONToObject.Products;
    
    connectedCallback() {
     // productsJSONData = '{"Products":[{"ProductDetails":{"DependentLastName":"Emp1","DependentFirstName":"Child1","CensusMemberRelationship":"Spouse","CensusMemberPrice":609.63,"CensusMemberBirthdate":"07\/31\/1982"},"ProductPrice":1256.95,"ProductName":"23 AHP AHP-BANN Gold X PPO","PrimaryPrice":647.32,"PrimaryLastName":"Smith","PrimaryFirstName":"Employee1","PrimaryBirthdate":"05\/01\/1980","IF_HasDependents":true},{"ProductDetails":{"DependentLastName":"Spectre","DependentFirstName":"Lucas","CensusMemberRelationship":"Spouse","CensusMemberPrice":666.4,"CensusMemberBirthdate":"03\/16\/1979"},"ProductPrice":1332.8,"ProductName":"23 AHP AHP-BANN Gold X PPO","PrimaryPrice":666.4,"PrimaryLastName":"Spectre","PrimaryFirstName":"Employee3","PrimaryBirthdate":"11\/10\/1978","IF_HasDependents":true}]}';
    //  this.ProductsData = JSON.parse(productsJSONData);
        console.log('productsData', JSON.stringify(this.ProductsData));
    } 
  
}