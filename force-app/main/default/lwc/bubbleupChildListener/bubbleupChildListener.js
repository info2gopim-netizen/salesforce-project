import { LightningElement } from 'lwc';

export default class BubbleupChildListener extends LightningElement {
    message;
    handleChange(event){
        this.message = event.target.value;
    }
    handleClick(){
        const selectEvent = new CustomEvent("notify",
        {
            bubbles : true,
            composed : true,
            detail :
                {
                    captureValue : this.message,
                },
        });


        this.dispatchEvent(selectEvent);
    }
}