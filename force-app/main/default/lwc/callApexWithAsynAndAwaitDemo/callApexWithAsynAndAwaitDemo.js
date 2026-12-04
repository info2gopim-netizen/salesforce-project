import { LightningElement,wire } from 'lwc';
import getContactDetails from '@salesforce/apex/AccountDetails.getContactDetails';
import getAccountDetails from '@salesforce/apex/AccountDetails.getAccountDetails';
export default class CallApexWithAsynAndAwaitDemo extends LightningElement {

    asynAccountDetails = [];
    asynContactDetails = [];

    //Use Of Asyn and Await function
    async asyncButtonHandler() {
        console.log('Inside async Button Handler');
        this.asynAccountDetails = await this.callAccount();
        console.log('Account Data');
        console.log(this.asynAccountDetails);
        this.asynContactDetails = await this.callContacts();
        console.log('Contact Data');
        console.log(this.asynContactDetails);
    }

    callAccount() {
        return getAccountDetails()
            .then(result => {
                return result;
            })
            .catch(error => {
                console.log('Error:', error);
            });
    }

    callContacts() {
        return getContactDetails()
            .then(result => {
                return result;
            })
            .catch(error => {
                console.log('Error:', error);
            });
    }
}