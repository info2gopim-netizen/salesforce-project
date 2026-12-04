import { api, LightningElement } from 'lwc';
import temp1 from './templateOne.html';
import parent from './renderLWCDemo.html';
export default class RenderLWCDemo extends LightningElement {

     toggleTemplate = false;
      @api myVal = "I am my values Test";
     render(){
       return this.toggleTemplate?temp1:parent;
     }

     handleClick(){
        this.toggleTemplate = this.toggleTemplate?false:true;
     }
}