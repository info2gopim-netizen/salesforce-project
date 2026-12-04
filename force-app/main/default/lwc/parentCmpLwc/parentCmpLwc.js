import { LightningElement, wire } from 'lwc';
import retrieveContactRecords from '@salesforce/apex/DataTableController.retrieveContactRecords';

export default class ParentCmpLwc extends LightningElement {

    accountId;
    records;
    errorMsg;

    @wire(retrieveContactRecords, { accId: '$accountId' })
    wireConRecord({ error, data }) {
        if (data) {
            this.records = data;
            this.errorMsg = undefined;
        } else {
            this.errorMsg = error;
            this.records = undefined;
        }
    }

    handleChangeAction(event) {
        this.accountId = event.detail;
        window.console.log('accountId ' + this.accountId);
    }


}