import { LightningElement,wire } from 'lwc';
import getAcctDetailsByRatingImperative from '@salesforce/apex/AccountDetails.getAccountDetailsByRatingDemo';
export default class CallingApexImperativeWithParameterDemo extends LightningElement {

    accDataByRating = [];
    accRating='';
    error='';
    get options() {
        return [
            {label:'Hot', value:'Hot'},
            {label:'Warm', value:'Warm'},
            {label:'Cold', value:'Cold'}
        ];
    }
    handleRatingChange(event){
        this.accRating = event.target.value;
        console.log('accRating**'+ this.accRating);
    }

    buttonHandler(){
        getAcctDetailsByRatingImperative({ accRating: this.accRating })
          .then(result => {
            this.accDataByRating = result;
            this.error = undefined;
            console.log('Result', result);
          })
          .catch(error => {
            this.error = error;
            this.accDataByRating = undefined;
            console.error('Error:', error);
        });
    }
  
        
}