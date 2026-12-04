import { api, LightningElement } from 'lwc';

export default class ChildComp extends LightningElement {
    @api message;
    @api pageno;
    @api date = new Date();
    @api
    childMethod(messageFromParent, page_no){
        this.date = new Date();
        this.message = messageFromParent;
        this.pageno = page_no;
    } 
//Bubble example
    handleBubbleEvent(){
        const bubbleEvents = new CustomEvent(
            'simplebubble',
            {
                bubbles: true,
                composed : false
            }
        );
        this.dispatchEvent(bubbleEvents);
    }
    handleEvent(){
        // Step 1 - Create EVent
        const eventS = new CustomEvent(
                'simple',
                {
                    //detail : "Message from Child component" //if you want to pass sing value
                    detail : { message:this.message, pagenumber:this.pageno, staticmsg:"Gopi marri"}
                }
            );
       this.dispatchEvent(eventS);
    }
}