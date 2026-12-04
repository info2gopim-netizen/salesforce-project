import { LightningElement } from 'lwc';

export default class TabSetDemo extends LightningElement {

    // Js Properties start
    activeTab = '1';
    // JS functions start 
    handleActive(event) {
        this.activeTab = event.target.value;
        console.log("Current Tab", this.activeTab);
    }
}