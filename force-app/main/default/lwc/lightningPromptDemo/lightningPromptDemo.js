import { LightningElement } from 'lwc';
import LightningPrompt from 'lightning/prompt';
export default class LightningPromptDemo extends LightningElement {
    emailvalue = "username@example.com";
    mobilevalue = "000-000-0000";

    handleEmailChange(event) {
        this.emailvalue = event.target.value;
    }

    handleMobileChange(event) {
        this.mobilevalue = event.target.value;
    }

    handleNext() {

    }

    async handleCancel() {

        const result = await LightningPrompt.open({
            message: 'What is your gender?',
            theme: 'warning',
            label: 'Please Answer!',
            variant: 'header',
            defaultValue: '',
        });
        if (result == 'male') {
            //add logic for male 
        }
        else if (result == 'female') {
            // add logic for female 
        }
        else {
            //logic for remaining 
        }
    }
}