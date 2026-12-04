import { api, LightningElement } from 'lwc';
import CURRENTUSERID from '@salesforce/user/Id';
import Username from '@salesforce/schema/User.Username';
export default class CurrentPageDetails extends LightningElement {

    @api recordId; /* to get the record Id */
    @api objectApiName; /* Account, Opportunity */
    userId = CURRENTUSERID;
    Username = Username;
    constructor(){
        super();
        console.log("Current record Id", this.recordId);
        console.log("Current Objecct Name ", this.objectApiName);
    }
}