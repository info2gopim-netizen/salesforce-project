import { LightningElement } from 'lwc';

export default class CustomeventCreateContactParent extends LightningElement {
    contactfirstname;
    contactlastname;
    contactphone;

    getdata(event){
        this.contactfirstname = event.detail.fn;
        this.contactlastname = event.detail.ln;
        this.contactphone = event.detail.ph;
    }

}