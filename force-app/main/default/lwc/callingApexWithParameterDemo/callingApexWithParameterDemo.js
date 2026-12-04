import { LightningElement,wire } from 'lwc';
import getAcctDetailsByRating from '@salesforce/apex/AccountDetails.getAccountDetailsByRating';
export default class CallingApexWithParameterDemo extends LightningElement {

    accDataByRating = [];
    accRating='';
    @wire(getAcctDetailsByRating, { accRating: '$accRating' })
    wiredData({ error, data }) {
      if (data) {
        console.log('Data', JSON.stringify(data));
        this.accDataByRating = data;
      } else if (error) {
         console.log('Error:', error);
      }
    }

     get options() {
        return [
            {label:'Hot', value:'Hot'},
            {label:'Warm', value:'Warm'},
            {label:'Cold', value:'Cold'}
        ];
    }

   handleChange(event){
       this.accRating = event.target.value;
       console.log('accRating**'+ this.accRating);
   }
        
}