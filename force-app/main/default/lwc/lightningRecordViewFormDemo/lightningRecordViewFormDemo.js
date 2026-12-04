import { LightningElement, api } from 'lwc';

export default class LightningRecordViewFormDemo extends LightningElement {
    @api recordId; /* to get the record Id */
    @api objectApiName; /* Account, Opportunity */
}