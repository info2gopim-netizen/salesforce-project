import { LightningElement } from 'lwc';
export default class LwcRadioGroupLwc extends LightningElement {

    value = '';
    get options() {

        return [

            { label: 'Tutorial w3web.net', value: 'option1' },

            { label: 'Salesforce LWC', value: 'option2' },

            { label: 'Aura Component', value: 'option3' },

        ];

    }

}