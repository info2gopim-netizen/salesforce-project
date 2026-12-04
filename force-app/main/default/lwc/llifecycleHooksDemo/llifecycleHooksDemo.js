import { LightningElement, api } from 'lwc';
import ChildComponentOne from './childComponentOne.html';
import ChildComponentTwo from './childComponentTwo.html';
export default class LlifecycleHooksDemo extends LightningElement {
    
    @api page = 'ChildComponentOne';
    name = "Gopi";
    lifcycleList = [];

    constructor() {
        super();
        this.name = this.name +' '+ 'Constructor';
        this.lifcycleList.push("Constructor");
        console.log("I am from Constructor!!");
    }
    connectedCallback() {
        this.name = this.name +' '+ 'connectedCallback';
        this.lifcycleList.push("connectedCallback");
        console.log("I am from connectedCallBack!!")
        console.log(this.lifcycleList);
    }
    disconnectedCallback() {
        // this.name = this.name +' '+ 'disconnectedCallback';
         this.lifcycleList=[];
         console.log("I am from disconnectedCallback!!")
         console.log(this.lifcycleList);
     }
     
     changeTemp() {
        console.log("I am from changeTemp!!")
        if(this.page == 'ChildComponentOne'){
            this.page = "childComponentOne";
        } else {
            this.page = "childComponentTwo";
        }
    }
            
    
   render(){
    console.log("I am from render!!")
    if(this.page == 'ChildComponentOne'){
        return ChildComponentOne;
    } else {
       return ChildComponentTwo;
    }   
    } 

    renderedCallback(){
        console.log("renderedCallback");
        if(this.page == 'childComponentTwo')
        {
            console.log(this.page);
            var btn=this.template.querySelectorAll("lightning-button");
            btn.forEach(function(element){
                console.log(btn.name);
              if(element.name=='btn2')
              {
                  element.variant="success";
              }
            },this);
        }
    }

    errorCallback(error, stack) {
        console.log("I am from errorCallback!!", error);
    } 
}