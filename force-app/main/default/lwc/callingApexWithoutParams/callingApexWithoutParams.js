import { LightningElement, wire } from 'lwc';
import getAccountList from '@salesforce/apex/AccountDetails.fetchAccounts';
export default class CallApexMethodInLWC extends LightningElement {

    @wire(getAccountList) accounts;
}