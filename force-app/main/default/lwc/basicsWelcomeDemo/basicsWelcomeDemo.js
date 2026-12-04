import { LightningElement } from 'lwc';

export default class BasicsWelcomeDemo extends LightningElement {
  num1;
  num2;
  result;
  handleChangeNum1(evt) {
    this.num1 = evt.target.value;
  }
  handleChangeNum2(evt) {
    this.num2 = evt.target.value;
  }
 
  calcExpr() {
    this.result = Number(this.num1) + Number(this.num2);
  }
}