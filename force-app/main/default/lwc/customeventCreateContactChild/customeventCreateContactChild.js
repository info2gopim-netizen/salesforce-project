import { LightningElement } from 'lwc';

export default class CustomeventCreateContactChild extends LightningElement {
    FName;
    LName;
    Phone;
    callFName(event) {
        this.FName = event.target.value;
    }
    callLName(event) {
        this.LName = event.target.value;
    }
    callPhone(event) {
        this.Phone = event.target.value;
    }
    createcon() {
        this.dispatchEvent(new CustomEvent("senddata", { detail: { fn: this.FName, ln: this.LName, ph: this.Phone } }));
    }
}