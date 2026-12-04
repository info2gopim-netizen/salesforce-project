import { LightningElement } from 'lwc';

export default class BubbleupGrandParentAddlistener extends LightningElement {
    
    messageFromChild;
    connectedCallback(){
        console.log('This is connected call back BubbleupGrandParentAddlistener');
        this.template.addEventListener('notify', this.handleButtonClick.bind(this), true);    
    }
    errorCallback(error, stack) {
        this.error = error;
        console.log('error',error);
    }
    handleButtonClick(event){
        console.log('@@@ PARENT EVENT LISTENING  :');
        this.messageFromChild = event.detail.captureValue;
        console.log('@@@ PARENT CAPTURE MESSAGE ::'+this.messageFromChild);
    }
    disconnectedCallback() {
        console.log('This is disconnected call back from BubbleupGrandParentAddlistener');
    }
    
}