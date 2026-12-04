import { LightningElement } from "lwc";

export default class App extends LightningElement {
    title = "Welcome to Lightning Web Components!";
    activeSections = ['X', 'Y', 'Z'];
    showFeatures = true;
    handleSectionToggle() {
        alert('test');
    }
}