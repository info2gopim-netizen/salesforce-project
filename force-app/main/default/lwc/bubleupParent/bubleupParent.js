import { LightningElement } from 'lwc';

export default class BubleupParent extends LightningElement {
    messageFromChild;
    handleButtonClick(event){
        this.messageFromChild = event.detail;
    }
}