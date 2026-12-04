import { LightningElement, api, track } from 'lwc';
import getFieldsAndRecords from '@salesforce/apex/FieldSetHelper.getFieldsAndRecords';

export default class LwcFieldSetComponent extends LightningElement {
    
    @api recordId;  
    @api objectapiname; //kind of related list object API Name
    @api fieldsetname; 
    @api criteriafieldapiname; 
    @api firstcolumnasrecordhyperlink; //if the first column can be displayed as hyperlink
    @api pageSize = 5; //default value we are assignings

    @track columns;   //columns for List of fields datatable
    @track tableData;   //data for list of fields datatable    
    @track error;
    //@track data;

    sortedBy;
    defaultSortDirection = 'asc';
    sortDirection = 'asc';    

    @track page = 1;
    @track startingRecord = 1; //start record position per page
    @track endingRecord = 0; //end record position per page    
    @track totalRecountCount = 0; //total record count received from all retrieved records
    @track totalPage = 0;
    wholeData;
    
    recordCount; //this displays record count inside the ()
    lblobjectName; //this displays the Object Name whose records are getting displayed

    columnMinWidthSet = false;

    renderedCallback() { 
        if(!this.columnMinWidthSet){
            const someDataTable = this.template.querySelector('.dataTableClassName');
            if(someDataTable ){            
                someDataTable.minColumnWidth = someDataTable.minColumnWidth <= 50 ? 100 : someDataTable.minColumnWidth;
                this.columnMinWidthSet = true;
            }
        }
        console.log('likki');

    }

    connectedCallback(){
        let firstTimeEntry = false;
        let firstFieldAPI;

        //make an implicit call to fetch records from database
        getFieldsAndRecords({ strObjectApiName: this.objectapiname,
                                strfieldSetName: this.fieldsetname,
                                criteriaField: this.criteriafieldapiname,
                                criteriaFieldValue: this.recordId})
        .then(data=>{        
            //get the entire map
            console.log('Result of the fynamic query '+ data);
            let objStr = JSON.parse(data);   
            
            /* retrieve listOfFields from the map,
             here order is reverse of the way it has been inserted in the map */
            let listOfFields= JSON.parse(Object.values(objStr)[1]);
            
            //retrieve listOfRecords from the map
            let listOfRecords = JSON.parse(Object.values(objStr)[0]);

            let items = []; //local array to prepare columns

            /*if user wants to display first column has hyperlink and clicking on the link it will
                naviagte to record detail page. Below code prepare the first column with type = url
            */
            listOfFields.map(element=>{
                //it will enter this if-block just once
                if(this.firstcolumnasrecordhyperlink !=null && this.firstcolumnasrecordhyperlink=='Yes'
                                                        && firstTimeEntry==false){
                    firstFieldAPI  = element.fieldPath; 
                    //perpare first column as hyperlink                                     
                    items = [...items ,
                                    {
                                        label: element.label, 
                                        fieldName: 'URLField',
                                        fixedWidth: 150,
                                        type: 'url', 
                                        typeAttributes: { 
                                            label: {
                                                fieldName: element.fieldPath
                                            },
                                            target: '_blank'
                                        },
                                        sortable: true 
                                    }
                    ];
                    firstTimeEntry = true;
                } else {
                    items = [...items ,{label: element.label, 
                        fieldName: element.fieldPath,
                        sortable: "true"}];
                }   
            });
            //finally assigns item array to columns
            this.columns = items; 
            this.wholeData = listOfRecords;
            if(this.firstcolumnasrecordhyperlink !=null && this.firstcolumnasrecordhyperlink=='Yes'){
                let URLField;
                //retrieve Id, create URL with Id and push it into the array
                this.wholeData = listOfRecords.map(item=>{
                    URLField = '/lightning/r/' + this.objectapiname + '/' + item.Id + '/view';
                    return {...item,URLField};                     
                });
                
                //now create final array excluding firstFieldAPI
                this.wholeData = this.wholeData.filter(item => item.fieldPath  != firstFieldAPI);
            }
           
           let tmplistOfRecords;

            this.totalRecountCount = listOfRecords.length; 
            this.recordCount = listOfRecords.length;
            this.totalPage = Math.ceil(this.totalRecountCount / this.pageSize); //here it is 5
            this.tableData = this.wholeData.slice(0,this.pageSize); 
           // tmplistOfRecords = this.tableData;
            this.endingRecord = this.pageSize;
          //  this.columns = columns;           

            //assign values to display Object Name and Record Count on the screen
            this.lblobjectName = this.objectapiname;
            
            this.error = undefined;   
        })
        .catch(error =>{
            this.error = error;
            console.log('error',error);
            this.tableData = undefined;
            this.lblobjectName = this.objectapiname;
        })        
    }

    
    
    
    previousHandler() {
        if (this.page > 1) {
            this.page = this.page - 1; //decrease page by 1
            this.displayRecordPerPage(this.page);
        }
    }

    //clicking on next button this method will be called
    nextHandler() {
        if((this.page<this.totalPage) && this.page !== this.totalPage){
            this.page = this.page + 1; //increase page by 1
            this.displayRecordPerPage(this.page);            
        }             
    }

    //this method displays records page by page
    displayRecordPerPage(page){

        /*let's say for 2nd page, it will be => "Displaying 6 to 10 of 23 records. Page 2 of 5"
        page = 2; pageSize = 5; startingRecord = 5, endingRecord = 10
        so, slice(5,10) will give 5th to 9th records.
        */
        this.startingRecord = ((page -1) * this.pageSize) ;
        this.endingRecord = (this.pageSize * page);
        this.endingRecord = (this.endingRecord > this.totalRecountCount) 
                            ? this.totalRecountCount : this.endingRecord; 

        this.tableData = this.wholeData.slice(this.startingRecord, this.endingRecord);

        //increment by 1 to display the startingRecord count, 
        //so for 2nd page, it will show "Displaying 6 to 10 of 23 records. Page 2 of 5"
        this.startingRecord = this.startingRecord + 1;
    }   

    sortBy(field, reverse, primer) {
        const key = primer
            ? function(x) {
                  return primer(x[field]);
              }
            : function(x) {
                  return x[field];
              };
 
        return function(a, b) {
            a = key(a);
            b = key(b);
            return reverse * ((a > b) - (b > a));
        };
    }
    onHandleSort(event) {
        const { fieldName: sortedBy, sortDirection } = event.detail;
        const cloneData = [...this.wholeData];
        cloneData.sort(this.sortBy(sortedBy, sortDirection === 'asc' ? 1 : -1));
        this.wholeData = cloneData;
        this.sortDirection = sortDirection;
        this.sortedBy = sortedBy;
        this.displayRecordPerPage(this.page);
        
    }

}