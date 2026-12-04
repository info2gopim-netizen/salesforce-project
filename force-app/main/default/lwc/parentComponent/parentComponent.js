import { LightningElement } from 'lwc';

export default class ParentComponent extends LightningElement {
    handleSimpleEvent(event){
        const childMsg = event.detail.message;
        const pageNumber = event.detail.pagenumber;
        const statMSG = event.detail.staticmsg;
        alert(childMsg);
        console.log('parentToChildMessage : ', childMsg);
        console.log('pagenumber : ', pageNumber);
        console.log('statMSG : ', statMSG);
    }
    handleEventWithBubble(event){
        const childMsg = event.target.message;
        const pageNumber = event.target.pageno;
        console.log('parentToChildMessage bubble: ', childMsg);
        console.log('pagenumber bubble : ', pageNumber);
    }
    callChildCompMethod(){
        this.template.querySelector('c-child-comp').childMethod("Message from callChildCompMethod parent ", 123);
    }
    
}