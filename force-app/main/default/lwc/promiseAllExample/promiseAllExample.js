import { LightningElement } from 'lwc';
import getAccounts from '@salesforce/apex/DataController.getAccounts';
import getContacts from '@salesforce/apex/DataController.getContacts';

export default class PromiseAllExample extends LightningElement {
    accounts = [];
    contacts = [];
    error;

    handleFetchData() {
        // Fetch Account and Contact data in parallel
        Promise.all([getAccounts(), getContacts()])
            .then((results) => {
                this.accounts = results[0]; // First result: Accounts
                this.contacts = results[1]; // Second result: Contacts
                console.log('Accounts:', this.accounts);
                console.log('Contacts:', this.contacts);
            })
            .catch((error) => {
                this.error = error;
                console.error('Error:', this.error);
            });
    }
}