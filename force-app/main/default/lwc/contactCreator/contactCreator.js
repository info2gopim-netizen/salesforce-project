import CONT_OBJ from '@salesforce/schema/Contact';
import CONT_FN from '@salesforce/schema/Contact.FirstName';
import CONT_LN from '@salesforce/schema/Contact.LastName';
import CONT_EMAIL from '@salesforce/schema/Contact.Email';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { LightningElement } from 'lwc';
Contact
export default class ContactCreator extends LightningElement {
    fields = [CONT_FN, CONT_LN, CONT_EMAIL];
    objectApiName = CONT_OBJ;
    handleSuccess(event){
           const successMSG = this.dispatchEvent(new ShowToastEvent({
               title: 'Contact created succesfully!!',
               message: 'Record Id:'+ event.detail.id,
               variant: 'success'
           }));
    }
}