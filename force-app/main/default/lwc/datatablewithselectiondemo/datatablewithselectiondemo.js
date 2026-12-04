import { LightningElement, track } from 'lwc';  
  
export default class Datatablewithselectiondemo extends LightningElement {  
    @track accountData = [  
        { Id: '001', Name: 'Account 1' },  
        { Id: '002', Name: 'Account 2' },  
        { Id: '003', Name: 'Account 3' }  
    ];  
    @track contactData = [  
        { Id: '001', Name: 'Contact 1' },  
        { Id: '002', Name: 'Contact 2' },  
        { Id: '003', Name: 'Contact 3' }  
    ];  
    @track selectedAccountRows = [];  
    @track selectedContactRows = [];  
  
    get accountColumns() {  
        return [  
            { label: 'Account Name', fieldName: 'Name' }  
        ];  
    }  
  
    get contactColumns() {  
        return [  
            { label: 'Contact Name', fieldName: 'Name' }  
        ];  
    }  
  
    get disableNextButton() {  
        return !(this.selectedAccountRows.length > 0 || this.selectedContactRows.length > 0);  
    }  
  
    handleAccountRowSelection(event) {  
        this.selectedAccountRows = event.detail.selectedRows;  
        this.selectedContactRows = [];  
    }  
  
    handleContactRowSelection(event) {  
        this.selectedContactRows = event.detail.selectedRows;  
        this.selectedAccountRows = [];  
    }  
  
    handleNextClick() {  
        // Proceed to the next screen  
    }  
}