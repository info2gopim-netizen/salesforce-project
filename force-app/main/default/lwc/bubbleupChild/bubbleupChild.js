import { LightningElement } from 'lwc';

export default class BubbleupChild extends LightningElement {
    
    message = 'This is from bubbleup Child';
   handleChange(event){
        this.message = event.target.value;
    }
    handleClick(){
        const selectEvent = new CustomEvent("buttonclick",
        {
            bubbles : true,
            composed : true,
            detail : this.message,
        });
        this.dispatchEvent(selectEvent);
    }
}