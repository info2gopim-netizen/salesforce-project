import { LightningElement, api } from 'lwc';

export default class CustomEventPlayerChild extends LightningElement {
    @api abc='volume';
    @api volume;
    increaseHandler(){
        this.dispatchEvent(new CustomEvent('increasesound',{detail:'Volume'}));
    }

    decreaseHandler(){
        const dec = new CustomEvent("decreasesound");
        this.dispatchEvent(dec);
    }

}