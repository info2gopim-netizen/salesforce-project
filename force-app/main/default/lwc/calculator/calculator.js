import { LightningElement, track } from 'lwc';  
  
export default class Calculator extends LightningElement {  
    @track expression = '';  
    @track result = '';  
    buttons = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0', '+', '-', '*', '/'];  
  
    handleButtonClick(event) {  
        this.expression += event.target.label;  
    }  
  
    clearExpression() {  
        this.expression = '';  
        this.result = '';  
    }  
  
    calculateExpression() {  
        try {  
            this.result = eval(this.expression);  
        } catch (error) {  
            this.result = 'Error';  
        }  
    }  
}