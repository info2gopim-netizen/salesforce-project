import { LightningElement, api, track } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
//import { OmniscriptBaseMixin,omniscriptUtils } from 'omnistudio/omniscriptBaseMixin';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getPCPDetailsmethod  from '@salesforce/apex/EditMembersPCPController.getPCPDetails';


// columns for datatable
const columns = [  

{ label: 'Provider Name', fieldName: 'ProviderName' ,  type: 'button',wrapText:true , typeAttributes:
{
    label: { fieldName: 'ProviderName'},
    variant: 'base'
},cellAttributes: { iconName: 'utility:edit' ,iconSize:'small'}}, 

{ label: 'NPI', fieldName: 'NPI', type: 'text' },
{ label: 'Type', fieldName: 'Type', type: 'text' },
{ label: 'Start Date', fieldName: 'StartDate', type: "date-local",     
   typeAttributes:{  month: "2-digit",            day: "2-digit"
}
},
{ label: 'End Date', fieldName: 'EndDate',type: "date-local",     
typeAttributes:{  month: "2-digit",            day: "2-digit"
}
},
{ label: 'Term Reason', fieldName: 'TermReason', type: 'text' },
{ label: 'Group Name', fieldName: 'GroupName', type: 'text' },
{ label: 'Address', fieldName: 'Address', type: 'text' }

];

export default class EditMemberDemo extends NavigationMixin(LightningElement)  {    
//params for data
@track refreshData;
recordsr=[];
@track data = [];
@track datatoshow = [];
columns = columns;   
showEditModal = false;
@track selectedRow={};  

//parameters for selected row
selectedname;
selectedNPI;
selectedEnddate;
selectedtype;
sorteddata;
index;
selectedrownumber;
selectedtermreason;
selectedoverrideReason;

//parameters for next row of selected row
nexttoselectedname;
nexttoselectedNPI;
nexttoselectedRow;
selectedrownumber;
nexttoselectedtype;
nexttoselectedEnddate;
nexttoselectedstartDate;
nexttoselectedtermreason;
nexttoselectedoverridereason;

//for pagination
@track totalRecords = 0;
@track pageSize = 5;

// Termination reason
@api termreasonslist = [
    {value: "TermReason1"  , label: "TermReason1"  },
    {value: "TermReason2"  , label: "TermReason2"  },
    {value: "TermReason3"  , label: "TermReason3"  },
    {value: "TermReason4"  , label: "TermReason4"  },
    {value: "TermReason5"  , label: "TermReason5"  },
    {value: "TermReason6"  , label: "TermReason6"  }
]; 

//Override reason
@api overridereasons = [
    {value: "OVR5"  , label: "Gender Override"  },
    {value: "OVR6"  , label: "Age Override"  },
    {value: "OVR1"  , label: "Panel Closed Override"  }
];  


//PCP list Reason
    @api pcpList = [
    { label: 'Medical Primary', value: 'Medical Primary' },             
    { label: 'Medical Gynecologist', value: 'Medical Gynecologist' },
    { label: 'Dental Primary', value: 'Dental Primary' }
          
];
/************************************************************************** 
    * Author: 		 Astha Sundriyal (PwC)
    * Description:  this method will fetch the list of PCP , for now its dummy
    * Origin Story: CCT2-357
***************************************************************************/
connectedCallback(){
    //this.stateData = this.omniGetSaveState('SaveJson');    
    getPCPDetailsmethod().then((result) => {            
        this.totalRecords = result.pcpData.length;         

        // sorting of records on StartDate
        let datatoSort = result.pcpData;
            datatoSort.sort(this.compareByStartDate);            
        
        // assigning rownumber   
        datatoSort.forEach(function(row , index){
        row.rownumber = index;   
    });

    this.data = datatoSort;
    this.datatoshow = this.data.slice(0,this.pageSize);

        
    });   
}

/************************************************************************** 
    * Author: 		 Astha Sundriyal (PwC)
    * Description:  this method  sor the coming results
    * Origin Story: CCT2-357
***************************************************************************/  
 compareByStartDate(startD,endD ){
  
    if (endD.StartDate < startD.StartDate) {
        return -1;
    }
    if (endD.StartDate > startD.StartDate) {
        return 1;
    }
    return 0;
}
    
/************************************************************************** 
    * Author: 		Astha Sundriyal (PwC)
    * Description:  logic to be performed when a user selectd a row
    * Origin Story: CCT2-357
***************************************************************************/
 handlerowaction(event){
    this.showEditModal = true;     
    const rowdetail = event.detail.row; 
    this.selectedRow =  JSON.parse(JSON.stringify(rowdetail));        
    this.selectedNPI = JSON.parse(JSON.stringify(rowdetail.NPI));        
    this.selectedEnddate = this.selectedRow.EndDate;        
    this.selectedrownumber = this.selectedRow.rownumber;        
    this.selectedtermreason = this.selectedRow.TermReason;
    this.selectedrownumber = this.selectedRow.rownumber;        
    this.selectedname = JSON.parse(JSON.stringify(rowdetail.ProviderName));    
    this.selectedtype =JSON.parse(JSON.stringify(rowdetail.Type));        
    this.selectedstartdate =JSON.parse(JSON.stringify(rowdetail.StartDate));

    
    // fetch and assign row next to selected row   
    if(this.selectedrownumber +  1 < this.data.length ){   
      
        this.nexttoselectedRow =  JSON.parse(JSON.stringify(this.data[this.selectedrownumber +1]));
        this.nexttoselectedNPI = this.nexttoselectedRow.NPI;
        this.nexttoselectedname =  this.nexttoselectedRow.ProviderName;
        this.nexttoselectedEnddate = this.nexttoselectedRow.EndDate;
        this.nexttoselectedstartDate = this.nexttoselectedRow.StartDate;
        this.nexttoselectedtype = this.nexttoselectedRow.Type;
        this.nexttoselectedtermreason = this.nexttoselectedRow.TermReason;

        
    }
            // when user selects last row make previous PCP blank
    if(this.selectedrownumber +  1 >= this.data.length ){

        this.nexttoselectedNPI = '';
        this.nexttoselectedname =  '';
        this.nexttoselectedstartDate ='';
        this.nexttoselectedEnddate='';
        this.nexttoselectedtype ='';
        this.nexttoselectedtermreason ='';
    }

        
    this.showEditModal = true;
    let editPCPDetails = {

        SLCT_EditPCPType : this.nexttoselectedtype            

    }
   // this.omniApplyCallResp(editPCPDetails);      

}   

/************************************************************************** 
    * Author: 		
    * Description:  logic to be performed when a user click on next page
    * Origin Story: CCT2-
***************************************************************************/
handleChange(event) {
        this.nexttoselectedtype = event.detail.value;
        let editPCPDetails = {

            SLCT_EditPCPType : this.nexttoselectedtype

        }
      //  this.omniApplyCallResp(editPCPDetails);       
}

/************************************************************************** 
    * Author: 		
    * Description:  
    * Origin Story: CCT2-357
    ***************************************************************************/ 
handleSelectedPCPOverrideChange(event){
    this.selectedoverrideReason = event.detail.value;
    let editPCPDetails = {

        SLCT_EditSelectedPCPOverrideReason : this.selectedoverrideReason

    }
   // this.omniApplyCallResp(editPCPDetails);
   

}

 /************************************************************************** 
    * Author: 		
    * Description:  logic to be performed when a user selectd a row
    * Origin Story: CCT2-
***************************************************************************/
handleOverrideChange(event){
    this.nexttoselectedoverridereason = event.detail.value;
    let editPCPDetails = {

        SLCT_EditOverrideReason : this.nexttoselectedoverridereason

    }
    //this.omniApplyCallResp(editPCPDetails);
    

 }

/************************************************************************** 
    * Author: 		Astha Sundriyal (PwC)
    * Description:  logic to be performed when a user clicks cancel
    * Origin Story: CCT2-357
 ***************************************************************************/
handleCancelClick(){
    this.showEditModal = false;
}

/************************************************************************** 
    * Author: 		Astha Sundriyal (PwC)
    * Description:  logic to be performed when a user clicks submit
    * Origin Story: CCT2-357
 ***************************************************************************/
handleSubmitClick(){
    this.showToast();
    this.showEditModal = false;
}

/************************************************************************** 
    * Author: 		Astha Sundriyal (PwC)
    * Description:  mthod to show success message
    * Origin Story: CCT2-357
 ***************************************************************************/
showToast(){
    const event = new ShowToastEvent({
        title: 'Success',
        message: 'Your data is successfully saved',
        variant: 'success',
        mode: 'dismissable'
    });
    this.dispatchEvent(event);
    
}

/************************************************************************** 
    * Author: 		Astha Sundriyal (PwC)
    * Description:  method to handle pagination
    * Origin Story: CCT2-357
 ***************************************************************************/
handlePagination(event){
    const start = (event.detail-1)*this.pageSize;
    const end = this.pageSize*event.detail;
    this.datatoshow = this.data.slice(start, end);		
}

}