import { LightningElement } from 'lwc';

import firstTemplate from './dynamicComponent.html';
import templateOne from './templateOne.html';
import templateTwo from './templateTwo.html';

export default class DynamicComponent extends LightningElement {

    templateOne = false;
    templateTwo = false;
    render() {
        if (!this.templateOne && !this.templateTwo) {
            return firstTemplate; //Load Same Component
        } else if (this.templateOne && !this.templateTwo) {
            return templateOne;
        } else if (this.templateTwo && !this.templateOne) {
            return templateTwo;
        }
        /*
            templateOne  => false = firstTemplate
            templateOne => true  = templateOne
        */
    }

    handleClick(){
        this.templateOne = this.templateOne === true ? false : true;
    }
    //This is from templateOne.html click button method
    handleClickTempOne(){
        this.templateOne = false;
        this.templateTwo = true;
    }

    //This is from templateTwo.html click button method
    switchToTemplateOne(){
        this.templateOne = false;
        this.templateTwo = false;
    }

}