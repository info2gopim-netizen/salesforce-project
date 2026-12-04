import { LightningElement } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
export default class SessionAndLocalStorageDemo extends NavigationMixin(LightningElement) {

    brandValue;
    storageValue = "Welcome to Session";
    connectedCallback() {
        // localStorage.setItem('id', 1);
        // sessioStorage.setItem('id', 1);
    }
    handleInputChange(event) {
        this.storageValue = event.target.value;
    }
    setSessionStorage() {
        console.log('storageValue : ', this.storageValue);
        sessionStorage.setItem("Brand", this.storageValue);
        alert(sessionStorage.getItem('Brand')); // after refresh: 1
    }
    getSessionStorageValue() {
        alert(sessionStorage.getItem('Brand')); // after refresh: 1
    }
    removeSessionStorage() {
        sessionStorage.removeItem("Brand");
    }
    clearSessionStorage() {
        clearSessionStorage.clear();
    }
    setLocalStorage() {
        let userDetails = { firstname: "Gopi", lastname: "marri" };
        localStorage.setItem("UserDetails", JSON.stringify(userDetails));
        alert(localStorage.getItem('UserDetails'));
    }
    removeLocalStorage() {
        localStorage.removeItem('UserDetails');
    }
    clearLocalStorage() {
        localStorage.clear(); s
    }
    getLocalStorageValue() {
        alert(localStorage.getItem('UserDetails'));
        let covertToObject = JSON.parse(localStorage.getItem('UserDetails'));
        alert(covertToObject);
    }
}