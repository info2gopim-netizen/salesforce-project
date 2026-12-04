import { LightningElement } from 'lwc';

export default class LwcParent extends LightningElement {

    fname;
    lname;
    fullNameVal;
    handleChange(event) {
        let inputName = event.target.name;
        let inputValue = event.target.value;
        if (inputName == 'firstname') {
            this.fname = inputValue;
        }
        if (inputName == 'lastname') {
            this.lname = inputValue;
        }
    }
    sendDataToChild() {
        this.fullNameVal = this.fname + ' ' + this.lname;
    }
}