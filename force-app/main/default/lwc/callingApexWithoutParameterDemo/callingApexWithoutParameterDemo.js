import { LightningElement,wire } from 'lwc';
import getAccountDetails from '@salesforce/apex/AccountDetails.getAccountDetails';
export default class CallingApexWithoutParameterDemo extends LightningElement {

    accData = [];
    
    @wire(getAccountDetails)
    accDetails({ error, data }) {
      if (data) {
        this.accData = data;
        console.log('Data', data);
      } else if (error) {
        console.error('Error:', error);
        console.log('Error:', error);
      }
    }
}