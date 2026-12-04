import { LightningElement, api } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class LightningRecordEditCreateFormDemo extends LightningElement {
    @api objectApiName;
    handleSubmit(event){
        alert("I am from handle submit");
         //you can change values from here
            //const fields = event.detail.fields;
            //fields.Name = 'My Custom  Name'; // modify a field
            console.log('Opportunity detail : ',event.detail.fields);
            console.log('Opportunity name : ',event.detail.fields.Name);
    }

    handleError(){
        console.log("Error occured");
    }

    handleSuccess(event){
        console.log("Succesfully record updated!");
        const evt = new ShowToastEvent({
            title: 'Opportunity created',
            message: 'Record ID: ' + event.detail.id,
            variant: 'success',
        });
        this.dispatchEvent(evt);
    }
}