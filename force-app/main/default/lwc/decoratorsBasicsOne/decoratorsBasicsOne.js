import { LightningElement, track } from 'lwc';

export default class DecoratorsBasicsOne extends LightningElement {

    @track firstName = "GM";
    @track lastName = "raju";
    @track uppercasedFullName = "Welcome to reactive properties";
    handleChange(event){
     const val = event.target.name;
     if( val === "firstName"){
         this.firstName = event.target.value;
     } else if( val === "lastName"){
         this.lastName = event.target.value;
     }
    this.uppercasedFullName = this.firstName.toUpperCase() +' '+ this.lastName.toUpperCase();
    }
}