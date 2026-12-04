import { LightningElement } from 'lwc';
import searchAccounts from '@salesforce/apex/AccountSearchController.searchAccounts';

export default class AccountSearch extends LightningElement {
    filters = {
        accountName: '',
        accountType: '',
        industry: ''
    };
    accounts = [];
    columns = [
        { label: 'Account Name', fieldName: 'Name', type: 'text' },
        { label: 'Account Type', fieldName: 'Type', type: 'text' },
        { label: 'Industry', fieldName: 'Industry', type: 'text' }
    ];

    // Standard values for Account Type and Industry
    accountTypeOptions = [
        { label: 'All', value: '' }, // Default empty value
        { label: 'Prospect', value: 'Prospect' },
        { label: 'Customer - Direct', value: 'Customer - Direct' },
        { label: 'Customer - Channel', value: 'Customer - Channel' },
        { label: 'Other', value: 'Other' }
    ];

    industryOptions = [
        { label: 'All', value: '' }, // Default empty value
        { label: 'Hospitality', value: 'Hospitality' },
        { label: 'Energy', value: 'Energy' },
        { label: 'Agriculture', value: 'Agriculture' },
        { label: 'Education', value: 'Education' }
    ];

    handleInputChange(event) {
        const { name, value } = event.target;
        this.filters[name] = value;
        console.log('filters : ',this.filters);
    }

    async handleSearch() {
        try {
            const results = await searchAccounts({
                accountName: this.filters.accountName,
                accountType: this.filters.accountType,
                industry: this.filters.industry
            });
            this.accounts = results;
        } catch (error) {
            console.error(error);
        }
    }
}