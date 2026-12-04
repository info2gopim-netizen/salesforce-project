import { api, LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class LightningRecordFormDemo extends LightningElement {

    @api recordId; /* to get the record Id */
    @api objectApiName; /* Account, Opportunity */

    handleSubmit(event){
        alert("I am from handle submit");
         //you can change values from here
            //const fields = event.detail.fields;
            //fields.Name = 'My Custom  Name'; // modify a field
            console.log('Opportunity detail : ',event.detail.fields);
            console.log('Opportunity name : ',event.detail.fields.Name);
    }

    handleError(event){
        console.log("Error occured", event);
    }

    handleSuccess(event){
        console.log("Succesfully record updated!");
        const evt = new ShowToastEvent({
            title: 'Opportunity updated',
            message: 'Record ID: ' + event.detail.id,
            variant: 'success',
        });
        this.dispatchEvent(evt);
    }
}