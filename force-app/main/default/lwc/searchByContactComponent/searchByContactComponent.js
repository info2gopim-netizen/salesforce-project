import { LightningElement } from 'lwc';
import searchContact from '@salesforce/apex/ContactController.serachContactDetails';
import { NavigationMixin } from 'lightning/navigation';
export default class SearchByContactComponent extends NavigationMixin(LightningElement) {

    constructor() {
        super();
    }
    firstName;
    lastName;
    phoneNumber;
    zipCode;
    DOB;
    email;
    contacts;
    error;
    recordId;
    handleInput(event) {
        let name = event.target.name;
        let inputvalue = event.target.value;
        if (name == 'firstame') {
            this.firstName = inputvalue;
        } else if (name == 'lastname') {
            this.lastName = inputvalue;
        } else if (name == 'phonenumber') {
            this.phoneNumber = inputvalue;
        } else if (name == 'zipcode') {
            this.zipCode = inputvalue;
        } else if (name == 'dob') {
            this.DOB = inputvalue;
        } else if (name == 'email') {
            this.email = inputvalue;
        }
        // console.log(this.firstName + ' ' + this.lastName + ' ' + this.email + ' ' + this.DOB + ' ' + this.phoneNumber + ' ');
    }

    handleSearch() {
        if (this.firstName != undefined) {
            searchContact({ firstName: this.firstName })
                .then(data => {
                    this.contacts = data;
                    console.log('Data', data);
                    this.error = null;
                })
                .catch(error => {
                    this.contacts = null;
                    console.error('Error:', error);
                    this.error = error;
                });
        } else {
            this.error = "Please enter First Name.";
        }
    }
    handleReset() {
        this.firstName = undefined;
        this.lastName = undefined;
        this.DOB = undefined;
        this.zipCode = undefined;
        this.phoneNumber = undefined;
        this.email = undefined;
    }

    handleContactView(event) {
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: event.target.value,
                //objectApiName: 'Contact', // objectApiName is optional
                actionName: 'view'
            }
        });
    }
    handleCheckBoxChange(event) {
        this.recordId = event.target.id.split('-')[0];
        console.log(event.target);
        var newItems = [];
        let checkboxes = this.template.querySelectorAll('[data-id="checkbox"]')
        console.log(checkboxes);
        for (let i = 0; i < checkboxes.length; i++) {
            //checkboxes[i].checked = event.target.checked;
            if (checkboxes[i].checked) {
                var Item = { SelectedContactId: checkboxes[i].id.split('-')[0], isDuplicateRecd: checkboxes[i].checked };
                newItems.push(Item);
            }
        }
        console.log('newItems-> ' + JSON.stringify(newItems));
        const dataupd = {
            SelectedDupRecords: newItems,
            SelectedDupRecordsCount: newItems.length,
        };
        console.log(JSON.stringify(dataupd));
    }

}