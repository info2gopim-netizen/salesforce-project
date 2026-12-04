import { api, LightningElement } from 'lwc';
import { si } from 'c/utility';
export default class ReUsableScript extends LightningElement {

    @api p; 
    @api r;
    @api t;
    totalIntrestAndAmount;
    constructor(){
        super();
        const s = si(10000, 1, 10);
        console.log(' Simple Interest is ', s);
    }

    handleClickPrice(event){
          this.p = Number(event.target.value); 
    }
    handleClickTerm(event){
        this.t = Number(event.target.value); 
    }
    handleClickROI(event){
        this.r = Number(event.target.value); 
    }

    calculateSi(){
        const s = si(this.p, this.t, this.r);
        this.totalIntrestAndAmount = this.p + s;
        console.log(' Simple Interest is ', s);
    }
}