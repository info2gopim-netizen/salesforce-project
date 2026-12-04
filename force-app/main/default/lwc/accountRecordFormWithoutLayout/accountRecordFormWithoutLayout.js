import { LightningElement, track } from 'lwc';
import NAME_FIELD from '@salesforce/schema/Account.Name';
import Website_FIELD from '@salesforce/schema/Account.Website';
import Phone_FIELD from '@salesforce/schema/Account.Phone';
export default class AccountRecordForm extends LightningElement {
    @track recordId;
    fieldsArray = [NAME_FIELD,Website_FIELD,Phone_FIELD ];

    handleSuccess(event){
        this.recordId = event.detail.id;
    }
}