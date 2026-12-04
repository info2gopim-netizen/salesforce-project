import { LightningElement } from 'lwc';
import LightningConfirm from 'lightning/confirm';
import LightningPrompt from 'lightning/prompt';
import LightningAlert from 'lightning/alert'; //this module needs to import.
export default class RecordCardQuickFiles extends LightningElement {
    async handleAlert() {
        await LightningAlert.open({
            message: "Sample Alert Message",
            theme: "error",
            label: "Alert Header"
        }).then(() => {
            console.log("###Alert Closed");
        });
    }
    async handleConfirm() {
        const result = await LightningConfirm.open({
            message: "Sample Confirm Message",
            theme: "success",
            label: "Confirm Header"
        });
        console.log("🚀 ~ result", result);
    }
    handlePrompt() {
        LightningPrompt.open({
            message: "Sample Prompt Message",
            theme: "error",
            label: "Prompt Header",
            defaultValue: "Test"
        }).then((result) => {
            console.log("🚀 ~ result", result);
        });
    }
}