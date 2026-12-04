import { LightningElement, wire } from 'lwc';
import getOpptntyDat from '@salesforce/apex/lwcWrapperClassCtrl.getRelatedOpptntyData';
export default class LwcWrapperClassDemo extends LightningElement {
    @wire(getOpptntyDat) opportunityData;

}