import { LightningElement, api } from 'lwc';

export default class ChildComponenDemo extends LightningElement {

    @api parentData; //Reading data from Parent to Child and display
    dataToSendToParent = "Ball Sending from Child to Parent";

    constructor() {
        super();
        //code to read data from parent
        console.log("Parent Data", this.parentData);
    }
    sendDataToParent(event){
        this.dataToSendToParent = event.target.value;
    }
    sendBackTheBall() {

        this.dispatchEvent(new CustomEvent("sendbacktheball", { detail: { msg: this.dataToSendToParent} }));
       
    }



}