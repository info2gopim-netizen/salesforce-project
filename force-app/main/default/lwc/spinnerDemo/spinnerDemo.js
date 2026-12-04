import { LightningElement, api } from 'lwc';
import getAccountList from '@salesforce/apex/AccountHelper.getAccountList';
export default class SpinnerDemo extends LightningElement {


    accounts;
    error;
    isLoading = false;
    //Code Starts
    message = 'Ready to search...';
    isLoading = false;
    async search() {
        this.isLoading = true;
        this.message = 'Searching...';
        // Simulate waiting for three seconds
        await new Promise((resolve) => setTimeout(resolve, 3000));
        this.isLoading = false;
        this.message = 'Done searching';
    }
    //Code Ends
    handleLoad() {
        this.isLoading = true;
        getAccountList()
            .then(result => {
                this.accounts = result;
                this.isLoading = false;
            })
            .catch(error => {
                this.error = error;
                this.isLoading = false;
            });
    }
}