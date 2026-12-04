import { LightningElement, wire } from 'lwc';
import getOpptntyDat from '@salesforce/apex/lwcWrapperClassCtrl.getRelatedOpptntyData';
export default class LwcSelectedRecordId extends LightningElement {

    @wire(getOpptntyDat) opportunityData;
    displaySelectedRecordId;
    handleClick(event) {
        alert(event.target.value);
        this.displaySelectedRecordId = event.target.value;
    }

}