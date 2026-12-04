import { LightningElement } from 'lwc';

export default class BubbleupGrandParent extends LightningElement {
    messageFromChild;
    handleButtonClick(event) {
     this.messageFromChild = event.detail;
    }
}