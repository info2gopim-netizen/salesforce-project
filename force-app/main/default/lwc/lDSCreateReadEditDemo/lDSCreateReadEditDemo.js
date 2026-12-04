import { LightningElement, api, wire } from 'lwc';
import ACCT_NAME from '@salesforce/schema/Account.Name';
import ACCT_INDUST from '@salesforce/schema/Account.Industry';
import ACCT_REVN from '@salesforce/schema/Account.AnnualRevenue';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import ACCOUNT_OBJ from '@salesforce/schema/Account';
import { getRecord, createRecord, updateRecord, deleteRecord, getRecordUi, getFieldValue, getFieldDisplayValue, getRecordCreateDefaults, createRecordInputFilteredByEditedFields, generateRecordInputForCreate, generateRecordInputForUpdate } from 'lightning/uiRecordApi';

export default class LDSCreateReadEditDemo extends LightningElement {

    fields = [ACCT_NAME,ACCT_INDUST,ACCT_REVN];
    objectApiName = ACCOUNT_OBJ;
    
    handleCreatedRecord(event){
        const successMSG = this.dispatchEvent(new ShowToastEvent({
            title: 'Account Created Succesfully!',
            message: 'Record Id: '+ event.detail.id,
            variant: 'success'
        }));
    }

    @api recordId;
    data;
    error;
    @wire(getRecord, { recordId: '$recordId', fields: [ACCT_NAME, ACCT_INDUST] })
    wiredAccount({data, error}) {
        console.log('Execute logic each time a new value is provisioned');
        if (data) {
            this.data = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.data = undefined;
        }
    }

    createAccount(){
        const recordInput = {
            apiName: ACCOUNT_OBJECT.objectApiName,
            fields: {
                [ACCOUNT_NAME_FIELD.fieldApiName] : 'Gopi Marri'
            }
        };
        createRecord(recordInput)
            .then(account => {
                const successMSG = this.dispatchEvent(new ShowToastEvent({
                    title: 'Account Created Succesfully!',
                    message: 'Record Id: '+ account.Id,
                    variant: 'success'
                }));
                // code to execute if create operation is successful
            })
            .catch(error => {
                // code to execute if create operation is not successful
            });
    }
}