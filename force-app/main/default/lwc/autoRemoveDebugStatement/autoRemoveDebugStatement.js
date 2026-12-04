import { LightningElement, track } from 'lwc';
// import server side apex class method 
import removeDebuStatementsByClassName from '@salesforce/apex/AutoRemoveSystemDebugStatFromApexCode.removeDebuStatementsByClassName';
// import standard toast event 
import {ShowToastEvent} from 'lightning/platformShowToastEvent'
 
export default class AutoRemoveDebugStatement extends LightningElement {
    //@track: Marks a property for internal monitoring. A template or function using- 
    //this property forces a component to rerender when the property’s value changes.
    @track processResult;
    @track searchValue = '';
 
    // update sVal var when input field value change
    updateSeachKey(event) {
        this.searchValue = event.target.value;
    }
 
    // call apex method on button click 
    handleSearch() {
        // if search input value is not blank then call apex method, else display error msg 
        if (this.searchValue !== '') {
            removeDebuStatementsByClassName({
                inputClassName: this.searchValue
                })
                .then(result => {
                    // set @track contacts variable with return contact list from server  
                    this.processResult = result;
                })
                .catch(error => {
                    // display server exception in toast msg 
                    const event = new ShowToastEvent({
                        title: 'Error',
                        variant: 'error',
                        message: error.body.message,
                    });
                    this.dispatchEvent(event);
                    // reset contacts var with null   
                    this.processResult = null;
                });
        } else {
            // fire toast event if input field is blank
            const event = new ShowToastEvent({
                variant: 'error',
                message: 'Search text missing..',
            });
            this.dispatchEvent(event);
        }
    }
}