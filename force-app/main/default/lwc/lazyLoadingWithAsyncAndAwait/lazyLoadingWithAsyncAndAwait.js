import { LightningElement, track } from 'lwc';
import getAccountListOffset from '@salesforce/apex/LazyLoadingController.getAccountListOffset';
const COLS = [
     
    {
        label: 'Account Name', fieldName: 'linkAccount', type: 'url',editable: true, sortable:true,iconName: 'standard:account',alternativeText :'Name',title :'Name' ,
        typeAttributes: {
            label: { fieldName: 'Name' },
            target: '_self'
        }
    },
    { label: 'Phone', fieldName: 'Phone', type: 'phone', editable: true, typeAttributes:'phone',iconName: 'standard:call' },
    { label: 'BillingCountry', fieldName: 'BillingCountry', type: 'text', editable: true, sortable:true},
    { label: 'BillingCity', fieldName: 'BillingCity', type: 'text', editable: true, sortable:true},
    { label: 'Country', fieldName: 'BillingCity', type: 'text', editable: true,iconName: 'standard:location' }
];
export default class LazyLoadingWithAsyncAndAwait extends LightningElement {
    @track accounts=[];
    error;
    columns = COLS;
    rowLimit=20;
    rowOffset=0;
    async connectedCallback(){
        this.accounts = await this.loadData();
    }
    async loadData(){
        let result;
        try {
            result = await getAccountListOffset({rows:this.rowLimit  , offset: this.rowOffset});
            result.forEach(record => {
                record.linkAccount = '/' + record.Id;
            });
             
        } catch (error) {
            this.accounts = undefined;
        }
        finally{
            return result;
        }
    }
    async loadMoreData(event){
        const currentRecords = this.accounts;
        const {target} = event;
        target.isLoading = true;
        this.rowOffset = this.rowOffset + this.rowLimit
        let newAccounts = await this.loadData();
        this.accounts = [...this.accounts, ...newAccounts];
        target.isLoading = false;
    }
}