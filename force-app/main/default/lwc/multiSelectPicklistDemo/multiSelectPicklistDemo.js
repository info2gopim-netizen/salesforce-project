import { LightningElement } from 'lwc';

export default class MultiSelectPicklistDemo extends LightningElement {
    selectedVal = [];
    get options() {
        return [
            { label: 'Salesforce LWC', value: 'Salesforce LWC' },
            { label: 'Aura Component', value: 'Aura Component' },
            { label: 'Visualforce Page', value: 'Visualforce Page' },
            { label: 'Apex Trigger', value: 'Apex Trigger' },
            { label: 'Javascript and JQuery', value: 'Javascript and JQuery' },
            { label: 'W3web Tutorial', value: 'W3web Tutorial' },
        ];
    }
    get selected() {
        return this.selectedVal.length ? this.selectedVal : 'none';
    }

    handleChange(e) {
        this.selectedVal = e.detail.value;
    }
}