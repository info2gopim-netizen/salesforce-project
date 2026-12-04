import { LightningElement, api, track,wire } from 'lwc';
import { getRecord } from 'lightning/uiRecordApi';
import getAllInteractionOnCase from '@salesforce/apex/ResolveInteractionsOnCase_Cntrlr.getAllInteractionOnCase';
import updateInteractnToResolved from '@salesforce/apex/ResolveInteractionsOnCase_Cntrlr.updateInteractnToResolved';
import { NavigationMixin } from 'lightning/navigation';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
const FIELDS = ['Case.Status', 'Case.Reason'];

export default class PopupOnCaseStatusDemo extends LightningElement {
    @api recordId;
    case;
    isShowModal = false;
    @api isCloseCheck = false;
    @api headerLabel;
    @api allInterctnResolved;
    @track intrctnList = [];
    @track intrctnIdArr = [];
    @track intrctnIdObj = {};
    @track caseIntrctntoUpdate;
    @track resolutionReasonValues;
    @track resolutionReasonOptions = [];
    resolutionReason;
    titleStr = 'Success';
    successMessageStr = 'Success! Interactions has been resolved.';
    varientStr = 'success';
    /************************************************************************** 
* Author: 		 xyz
* Description: All logic to be performed when any change haapen on the page
* Origin Story: xx-371
***************************************************************************/
    @wire(getRecord, { recordId: '$recordId', fields: FIELDS })
    wiredRecord({ error, data }) {
        if (data) {
            if (data.recordTypeInfo.name == 'Enquiry Process' && (data.fields.Status.value == 'Closed' || data.fields.Status.value == 'Cancelled')) {
                console.log('inside if');
                this.resolutionReason = data.fields.Reason.value;
                console.log('inside if' + this.resolutionReason);
                this.getAllIntrctnRltdToCs();
            }
        }
    }

    /************************************************************************** 
    * Author: 		xyz
    * Description: All logic to be performed when to get Interaction on Page load
    * Origin Story: xx
    ***************************************************************************/
    getAllIntrctnRltdToCs() {
        getAllInteractionOnCase({
            caseId: this.recordId
        }).then(result => {
            console.log('result?' + JSON.stringify(result));
            this.intrctnList = result.caseIntrctnlstofMap;
            console.log('isPopupDisplayed?' + result.isPopupDisplayed);

            if (result.isPopupDisplayed) {
                this.isShowModal = true;
                console.log('isShowModal?' + this.isShowModal);
            }
        }).catch(error => {
            this.error = error;
        })

    }


    hideModalBox() {
        this.isShowModal = false;
    }
    handleYesClick(event) {
        for (let i = 0; i < this.intrctnList.length; i++) {
            console.log(this.intrctnList[i].id);
            this.intrctnIdArr = [...this.intrctnIdArr, this.intrctnList[i].id];
        }
        this.intrctnIdObj = this.intrctnIdArr;
        console.log('obj?' + JSON.stringify(this.intrctnIdObj));
        //update Interaction
        updateInteractnToResolved(
            { intrctnToResolve: JSON.stringify(this.intrctnIdObj) }
        ).then(result => {
            this.handleAllToast(this.titleStr, this.varientStr, this.successMessageStr)
            console.log('there?' + JSON.stringify(result))
            this.isShowModal = false;
        }
        );
    }
    handleNoClick() {
        this.isShowModal = false;
    }

    handleAllToast(title, varient, message) {
        const evt = new ShowToastEvent({
            title: title,
            message: message,
            variant: varient
        });
        this.dispatchEvent(evt);
    }

}