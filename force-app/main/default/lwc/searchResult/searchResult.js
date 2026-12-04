import { LightningElement,track, api } from 'lwc';
import getProviderSearchResult from '@salesforce/apex/DSC_ProviderSearchResult_Cntrlr.getProviderSearchResult';
import IMAGES from "@salesforce/resourceUrl/DSC_ContactCenter_Images";
//import { OmniscriptBaseMixin,omniscriptUtils } from 'omnistudio/omniscriptBaseMixin';

// columns for network datatable
const columns = [ 
    { label: 'Network ID', fieldName: 'networkId' ,  type: 'text' },     
    { label: 'Effective Date', fieldName: 'effectiveDate', type: 'text' },
    { label: 'Termination Date', fieldName: 'terminationDate', type: 'text' },
    { label: 'Agreement Id', fieldName: 'medAgreeId', type: 'text'  },
    { label: 'Product Prefix', fieldName: 'prodPrefix',type: 'text'  },
    { label: 'Min Age', fieldName: 'minAge', type: 'text' },
    { label: 'Max Age', fieldName: 'maxAge', type: 'text' },
    { label: 'Gender Accepted', fieldName: 'genderAccepted', type: 'text' },
    { label: 'Panel Closed', fieldName: 'panelClosed', type: 'text' }
];

export default class SearchResult extends LightningElement {
    //Images from static resources
    providerIcon = IMAGES + '/DSC_ProviderSearch_Icons/providerorpractitioner.jpg';
    facilityGrpIcon = IMAGES + '/DSC_ProviderSearch_Icons/grouporfacility.jpg';
    inNetworkIcon = IMAGES + '/DSC_ProviderSearch_Icons/in-network.jpg';
    outOfNetworkIcon = IMAGES + '/DSC_ProviderSearch_Icons/outNetworkIcon.jpg';
    notAcceptingNewPatient = IMAGES + '/DSC_ProviderSearch_Icons/notacceptingnewpatients.jpg';
    acceptingNewPatient = IMAGES + '/DSC_ProviderSearch_Icons/acceptsnewpatients.jpg';
    pcpIndicatorY = IMAGES + '/DSC_ProviderSearch_Icons/pcpindicator-yes.jpg';
    pcpIndicatorN = IMAGES + '/DSC_ProviderSearch_Icons/pcpindicator-no.jpg';
    practiceAddrss = IMAGES + '/DSC_ProviderSearch_Icons/practice-address.jpg';
    mailingAddrss = IMAGES + '/DSC_ProviderSearch_Icons/mailing-address.jpg';
    accordionCollsp = IMAGES + '/DSC_ProviderSearch_Icons/accordion-collapsed.jpg';
    accordionExpand = IMAGES + '/DSC_ProviderSearch_Icons/accordion-expanded.jpg';
    accordionIcon = true;
    @api providerSearchResultJson;
    @api isSearchByPractioner;
    @api isSuccess;

    @track datatoshow = [];
    columns = columns;   
    totalProvider;
    @track providerResultData =[];
    providerResultDataTemp =[];   
    @track prvdrPhysicalAdd = [];
    @track selectedLocation1;
    @track selectedLocation2;
    @track pageSize = 2;
    @api  hasRendered;

    
    /*******************************************************
    * Author: 		 Poonam D (PwC)
    * Description: All logic to be performed to get current user interaction.
    * Origin Story: CCT2-14
    ********************************************************/
    toggleSection(event) {
        let buttonid = event.currentTarget.dataset.buttonid;
        let currentsection = this.template.querySelector('[data-id="' + buttonid + '"]');
        if (currentsection.className.search('slds-is-open') == -1) {
            currentsection.className = 'slds-section slds-is-open';
        } else {
            currentsection.className = 'slds-section slds-is-close';
        }
    }

    
    /*******************************************************
    * Author: 		 Poonam D (PwC)
    * Description: All logic to be performed to get current user interaction.
    * Origin Story: CCT2-14
    ********************************************************/
   
   connectedCallback(){

        // console.log('providerSearchResultJson??'+JSON.stringify(this.providerSearchResultJson));
        // console.log('isSearchByPractioner??'+this.isSearchByPractioner);
        console.log('isSuccess??'+this.isSuccess);
        console.log('hasRendered iff??'+this.hasRendered);
        console.log('hasRendered type??'+typeof(this.hasRendered));
        console.log('hasRendered type??'+typeof(this.isSuccess));
        console.log('stringfy type??'+JSON.stringify(this.isSuccess));
        console.log('stringfy type??'+JSON.stringify(this.hasRendered));
        // if(this.isSuccess =='true' && this.hasRendered == 'false') {
            // this.hasRendered = 'true';           
            console.log('providerSearchResultJson2??'+JSON.stringify(this.providerSearchResultJson));
            console.log('isSearchByPractioner2??'+this.isSearchByPractioner);
            console.log('inside iff??'+this.isSuccess);
            console.log('hasRendered iff??'+this.hasRendered);     

            getProviderSearchResult({providerRespns : this.providerSearchResultJson})
            .then(result => {
                console.log('result???'+JSON.stringify(result));
                this.providerResultData = result.providerSearchData;
                this.totalProvider =this.providerResultData.length;
                this.providerResultDataTemp = result.providerSearchData;            
                let dummyResult = result.providerSearchData.map(item => {
                    let eachPrvder = {};
                    eachPrvder = item;
                    eachPrvder.selectedAddress1 = item.physicalAddress['street1']+' '+item.physicalAddress['street2']
                    eachPrvder.selectedAddress2 = item.physicalAddress['city'] +', '+ item.physicalAddress['state'] +', '+item.physicalAddress['zipcode'];
                    return eachPrvder;
                });
                this.providerResultData = dummyResult;
                this.providerResultData= this.providerResultDataTemp.slice(0,this.pageSize);          
            })
        // }
    }

    /*******************************************************
    * Author: 		 Poonam D (PwC)
    * Description: All logic to be performed to get current user interaction.
    * Origin Story: CCT2-324
    ********************************************************/
    handleLocationChange(event){
        const street1 = event.target.value;
        this.prvdrPhysicalAdd = street1.split(',');
        let eachprovider = this.providerResultData.filter(
            member =>   member.comboxId == event.currentTarget.dataset.id       

        );  

        let ProviderIndex = this.providerResultData.findIndex(
            m =>  m.comboxId == event.currentTarget.dataset.id  
        );

        if(ProviderIndex > -1 ){         
            let updateProivedr= eachprovider[0];
            updateProivedr.selectedAddress1 = this.prvdrPhysicalAdd[0];
            updateProivedr.selectedAddress2 = this.prvdrPhysicalAdd[1]+' '+this.prvdrPhysicalAdd[2]+' '+this.prvdrPhysicalAdd[3];
            this.providerResultData[ProviderIndex] = updateProivedr ;

        }
     }

    
    /***********************************************************************
    * Author: 		 Poonam D (PwC)
    * Description: All logic to be performed to show cases on each page
    * Origin Story: CCT2-324
    ************************************************************************/
    handlePagination(event){
        const start = (event.detail-1)*this.pageSize;
        const end = this.pageSize*event.detail;
        this.providerResultData= this.providerResultDataTemp.slice(start,end);
       
    }
}