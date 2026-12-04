import { LightningElement, wire } from 'lwc';
import { CurrentPageReference } from 'lightning/navigation';
export default class ReadCurrentPageURLParameters extends LightningElement {
    BrandName = null;
    @wire(CurrentPageReference)
    getStateParameters(currentPageReference) {
        //Sample URL     https://gmlwc-dev-ed.lightning.force.com/lightning/r/Opportunity/0060o00001eRszGAAS/view?c__BrandName=GopiMarri
        if (currentPageReference) {
            this.BrandName = currentPageReference.state?.c__BrandName;
        }
    }

}