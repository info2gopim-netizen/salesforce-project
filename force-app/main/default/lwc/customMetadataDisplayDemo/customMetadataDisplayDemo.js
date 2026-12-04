import { LightningElement,wire } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';
const FIELDS = [
    'Employee_Setting__mdt.MasterLabel',
    'Employee_Setting__mdt.DeveloperName',
    'Employee_Setting__mdt.Name__c',
    'Employee_Setting__mdt.Language',
];
export default class CustomMetadataDisplayDemo extends LightningElement {

    //Id is hardcoded for demo purpose. You can pass a dynamic id here
    recordId = 'm090o000000kQ87AAE';

    @wire(getRecord, { recordId: '$recordId', fields: FIELDS })
    metadatarecord;

    get label() {
        return this.metadatarecord.data.fields.MasterLabel.value;
    }

    get developername() {
        return this.metadatarecord.data.fields.DeveloperName.value;
    }

    get active() {
        return this.metadatarecord.data.fields.Name__c.value;
    }

    get language() {
        return this.metadatarecord.data.fields.Language.value;
    }

}