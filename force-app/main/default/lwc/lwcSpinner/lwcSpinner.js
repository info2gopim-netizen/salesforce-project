import { LightningElement, api } from 'lwc';

export default class LwcSpinner extends LightningElement {
    @api spinnerStatus = false;

    toggleSpinner() {
        this.spinnerStatus = !this.spinnerStatus;
    }

    showSpinner() {
        this.spinnerStatus = true;
    }

    hideSpinner() {
        this.spinnerStatus = false;
    }

}