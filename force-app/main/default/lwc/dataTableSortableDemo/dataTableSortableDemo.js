import { LightningElement, wire } from 'lwc';
import getApexData from '@salesforce/apex/DataTableController.getContactsList';

//Below actions are used to display in dropdown button.
const actions = [
    { label: 'Show details', name: 'details' },
    { label: 'Delete', name: 'delete' }
];
const columns = [
    {
        label: 'Name', fieldName: 'contracturl', type: 'url',
        //typeAttributes is used to create a Hyperlink with name 
        typeAttributes: {
            label: {
                fieldName: 'Name'
            },
            target: "_blank"
        }
    },
    { label: 'Title', fieldName: 'Title', type: "text",sortable:true },
    {
        label: 'Phone', fieldName: 'Phone', type: 'phone',sortable:true,
        //cellAttributes is used to create a icon left side of the text
        cellAttributes: {
            iconName: 'standard:voice_call',
            iconPosition: 'left',
            iconAlternativeText: 'Phone Icon'
        }
    },
    { label: 'Birthdate', fieldName: 'Birthdate', type: 'date',sortable:true },
    { label: 'AccountId', fieldName: 'AccountId', type: 'text',sortable:true },
    { label: 'Account Name', fieldName: 'ACCOUNT_NAME', type: 'text', sortable:true, wrapText:true },
    {//below code is used to create a button at each row
        type: "button", fixedWidth: 150,
        typeAttributes: {
            label: 'View Details',
            title: 'View Details',
            name: 'viewDetails',
            value: 'viewDetails',
            variant: 'brand',
            class: 'scaled-down'
        }
    },
    { type: 'action', typeAttributes: { rowActions: actions } },//this is used to display actions dropdown
];

export default class DataTableSortableDemo extends LightningElement {

    contactData;
    columnsList = columns;
    error;
     /* Attributes for Datatable Sorting */
     sortBy        = 'Phone';
     sortDirection = 'asc';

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

    handleRowAction(event) {
        const actionDetails = event.detail.action;
        console.log("Action Details:",JSON.stringify(actionDetails));
        alert("Selected Action Details  "+ JSON.stringify(actionDetails));
        const selectedRow = event.detail.row;
        console.log("SelectedRow",JSON.stringify(selectedRow));
        switch (actionDetails.name) {
            case "details":
                this.showDetails(selectedRow.Id);
                break;
            case "delete":
                this.handleDelete(selectedRow.Id);
                break;
            case "viewDetails":
                this.showDetails(selectedRow.Id);
                break;
        }
    }
    handleDelete(recordId){
        alert('Deleting Record '+recordId);
    }
    showDetails(recordId){
        alert('viewDetails: ' + recordId);
    }

    handleSortdata(event) {
        this.sortBy = event.detail.fieldName;
        this.sortDirection = event.detail.sortDirection;
        this.sortData(event.detail.fieldName, event.detail.sortDirection);
    }

    sortData(fieldname, direction) {
        let parseData = JSON.parse(JSON.stringify(this.contactData));
        let keyValue = (a) => {
            return a[fieldname];
        };
        let isReverse = direction === 'asc' ? 1: -1;
        parseData.sort( (x, y) => {
            x = keyValue(x) ? keyValue(x) : '';
            y = keyValue(y) ? keyValue(y) : '';
            return isReverse * ((x > y) - (y > x));
        });
        /*
        if ( a.numberField < b.numberField ){
            return -1;
        }
        if ( a.numberField > b.numberField ){
            return 1;
        }
        retrun 0;*/
        this.contactData = parseData;
    }

}