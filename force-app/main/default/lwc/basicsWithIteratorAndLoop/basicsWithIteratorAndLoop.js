import { LightningElement, track } from 'lwc';

export default class BasicsWithIteratorAndLoop extends LightningElement {

    @track displayData = 'Binding Data From JS to HTML';
    @track conditionalDisplay = false;
    @track citiesList = ['Yazali','Bapatla','Guntur','Chirala','Amaravati','bangalore'];

    changeGreetingMessage(event) {
        console.log(event);
        this.displayData = event.target.value;   
    }

    conditionalDisplayValue(event) {
        this.conditionalDisplay = event.target.checked;
    }

}