import { LightningElement } from 'lwc';
export default class IfElseDemo extends LightningElement {

    isTom = false;
    isjerry = false;

    showTom(){
        this.isjerry = false;
        this.isTom = true;
    }

    showJerry(){
        this.isjerry = true;
        this.isTom = false;
    }

}