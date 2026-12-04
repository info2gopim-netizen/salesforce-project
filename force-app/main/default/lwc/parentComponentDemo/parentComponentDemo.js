import { LightningElement } from 'lwc';

export default class ParentComponentDemo extends LightningElement {
    
    data = "Ball Sending From Parent to Child";
    childData;
    constructor() {
        super();
        //code
    }
    handleChildData(event){
       this.childData = event.detail.msg;
    }
}