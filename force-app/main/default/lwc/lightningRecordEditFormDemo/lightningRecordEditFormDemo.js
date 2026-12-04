import { api, LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class LightningRecordEditFormDemo extends LightningElement {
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
        console.log("Something went wrong!");
        let message = event.detail.detail;
        //do some stuff with message to make it more readable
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