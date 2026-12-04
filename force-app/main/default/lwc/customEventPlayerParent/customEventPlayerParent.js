import { LightningElement } from 'lwc';

export default class CustomEventPlayerParent extends LightningElement {

    control;
    volumenum=0;
    increasethesound(event){
        const A = event.detail;
        this.control = A;
        alert(A);
        this.volumenum = this.volumenum+1;
    }
    decresethesound(event){
        if(this.volumenum > 0){
             this.volumenum = this.volumenum-1;
        }
    }
}