import { LightningElement, wire } from 'lwc';
import retrieveAccountRecords from '@salesforce/apex/DataTableController.retrieveAccountRecords';

export default class DisplayContactsOnAccountId extends LightningElement {
    @wire(retrieveAccountRecords) accData;
    getAccId;

    handleChangeRadio(event) {
        this.getAccId = event.target.value;
        window.console.log('getAccId ' + this.getAccId);
        const myCustomEventItem = new CustomEvent('myeventdemo', {
            detail: this.getAccId
        });
        this.dispatchEvent(myCustomEventItem);

    }
}