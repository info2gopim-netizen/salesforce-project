import { LightningElement } from 'lwc';
import hasViewSetup from '@salesforce/userPermission/ViewSetup';
import hasEmailSingle from '@salesforce/userPermission/EmailSingle';
import hasViewAllData from '@salesforce/userPermission/ViewAllData';
import hasModifyAllData from '@salesforce/userPermission/ModifyAllData';
import hasAuthorApex from '@salesforce/userPermission/AuthorApex';
//import hasSend_Message from '@salesforce/customPermission/Send_Message';
import customPermissions from './customPermissions.html';
export default class CustomPermissions extends LightningElement {

    get disaleViewSetup(){
        return hasViewSetup;
    }

    get disaleEmailButton(){
        return hasEmailSingle;
    
    }
    get viewAll(){
        return hasViewAllData;
    }
    get ModifyAll(){
        return hasModifyAllData;
    }
    get hasSendMessage(){
        //return hasSend_Message;
    }

    get canDevelopApex(){
        return hasAuthorApex;
    }

}