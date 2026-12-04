import { getRecord } from 'lightning/uiRecordApi';
import { LightningElement, api, wire } from 'lwc';

export default class UIGetRecordAPI extends LightningElement {

    @api recordId;
    AccountName;
    Name;
    ContactBirthDate;
    @wire(getRecord, { recordId: '$recordId',
                       layoutTypes : ['Full', 'Compact'],
                        modes: ['View','Edit','Create']})
     wirerecord({error, data}) {
        if (error) {
            console.log('Error occured', error);
        } else if (data) {
            this.AccountName = data.fields.Account.displayValue; //Relationship values
            this.ContactBirthDate = data.fields.Birthdate.value; 
            this.Name = data.fields.FirstName.value +' '+ data.fields.LastName.value; 
            console.log('AccountName** ', this.AccountName);
            console.log('ContactBirthDate** ', this.ContactBirthDate);
            console.log('Name** ', this.Name);
        }
    }
}