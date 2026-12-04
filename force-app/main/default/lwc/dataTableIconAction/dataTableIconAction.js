import { LightningElement, wire } from 'lwc';
import getApexData from '@salesforce/apex/DataTableController.getContactsList';

const columns = [
    {
        label: 'Name', fieldName: 'contracturl', type: 'url',
        typeAttributes: {
            label: {
                fieldName: 'Name'
            },
            target: "_blank"
        },
        cellAttributes: {
            iconName: {
                fieldName: 'contactIcon'
            },
            iconPosition: 'left',
            iconAlternativeText: 'Contact Icon'
        }

    },
    { label: 'Title', fieldName: 'Title', type: "text" },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' },
    { label: 'Birthdate', fieldName: 'Birthdate', type: 'date' },
    { label: 'AccountId', fieldName: 'AccountId', type: 'text' },
    {
        label: 'Account Name', fieldName: 'accounturl', type: 'url',
        typeAttributes: {
            label: {
                fieldName: 'ACCOUNT_NAME'
            },
            target: "_blank"
        },
        cellAttributes: {
            iconName: 'action:approval',
            iconPosition: 'left',
            iconAlternativeText: 'Account Icon'
        }
    }
];

export default class DataTableIconAction extends LightningElement {

    contactData;
    columnsList = columns;
    error;
    @wire(getApexData)
    wiredData({ error, data }) {
        if (data) {
            console.log('Before conversion Data \n', data);
            //To Avoid  object is not extensible parsing actual data
            let parseData = JSON.parse(JSON.stringify(data));
            //get the domain url
            let domainURL = "https://" + location.host + "/";
            //Iterating each record and updating accout name
            parseData.forEach(contObj => {
                if (contObj.AccountId) {
                    contObj.ACCOUNT_NAME = contObj.Account.Name;
                    contObj.contracturl = domainURL + contObj.Id;
                    contObj.accounturl = domainURL + contObj.AccountId;
                    contObj.contactIcon = "standard:contact";
                }
            });
            console.log('After converstion Data \n', parseData);
            this.contactData = parseData;
            this.error = undefined;

        } else if (error) {
            console.error('Error:', error);
            this.error = error;
            this.contactData = undefined;
        }
    }
}