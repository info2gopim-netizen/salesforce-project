import { LightningElement, wire } from 'lwc';

import { publish, MessageContext } from 'lightning/messageService';
import SAMPLEMC from '@salesforce/messageChannel/lwcMessage__c';

export default class PublisherComponent extends LightningElement {

    @wire(MessageContext) messageContext;
    enteredText = "This is simple message from LWC";
    handleChange(event){
        this.enteredText = event.target.value;
    }
    handleClick() {
        window.console.log('pubslising the message...')
        const message = {
            recordId: '0010o00002DlYeSAAV',
            message : this.enteredText ,
            source: "LWC",
            recordData: {accountName: 'Burlington Textiles Corp of America', accountSite : 'GM.com' }
        };
        publish(this.messageContext, SAMPLEMC, message);
        window.console.log('published the message...')
    }
}