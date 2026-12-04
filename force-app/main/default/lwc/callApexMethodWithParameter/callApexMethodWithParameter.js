import { LightningElement } from 'lwc';
import findContacts from '@salesforce/apex/DataTableController.findContacts';
const columns = [
    {label: 'Name', fieldName: 'Name'},
    {label: 'Title',  fieldName: 'Title'},
    {label: 'Email',      fieldName: 'Email'},
    {label: 'Phone',      fieldName: 'Phone'}
];
export default class CallApexMethodWithParameter extends LightningElement {

    searchKey = '';
    contacts;
    error;
    columnsList = columns;

    handleInput(event) {
        this.searchKey = event.target.value;
    }
    handleSearch() {
        console.log(this.searchKey);
        findContacts({ searchKey: this.searchKey })
            .then(result => {
                console.log('Result **: ', JSON.stringify(result));
                this.contacts = result;
                this.error = undefined;
            })
            .catch(error => {
                console.error('Error:', error);
                this.contacts = undefined;
                this.error = error;
            });
    }
}