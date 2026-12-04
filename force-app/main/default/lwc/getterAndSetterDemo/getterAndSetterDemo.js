import { LightningElement } from 'lwc';

export default class GetterAndSetterDemo extends LightningElement {
    
    message = 'Reactive Property';
    message1 = 'Getter and Setter Demo';
    upperCaseItem = "Initial Text Value";


   get itemName(){
    alert("I am from get itemName");   
    return this.upperCaseItem;
   }

   set itemName(value){
       alert("I am from set itemName");  
       this.upperCaseItem = value.toUpperCase();
   }

   handleClick(){
       this.itemName = "After Click from setter and getter"; //calling setter itemName here and setting value
   }

    handleChange(event){
        this.message1 = event.target.value;
        console.log(' Updated Message is ', this.message1);
    }
 // Below method is only to return name
    get name(){
        return "Gopi Return";
    }
 // Below method is only to change the message name
    get changedMessage(){
        return this.message1 + " Added exra value from getter";
    }
}