import { api, LightningElement, track, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import getSObject from '@salesforce/apex/CommunityTableController.getSObject';
import getColumns from '@salesforce/apex/CommunityTableController.getColumns';
import getFilters from '@salesforce/apex/CommunityTableController.getFilters';
//import getSavedOmniscripts from '@salesforce/apex/CommunityTableController.getSavedOmniscripts';
import TIME_ZONE from '@salesforce/i18n/timeZone';

export default class CommunityDynamicTable extends NavigationMixin(LightningElement) {

    @track urlPageApiName;
    @track pageUrl;
    @track filters = '';
    @track objectName;
    @track objectList = [];
    @track recordTypes = [];
    @track displayedData;
    @track data;
    @track originalData;
    @track dataSize = 0;
    @track searchKey = '';
    @track dropDownLabel = '';
    @track dropDownOptions = [];
    @track savedOmniscriptResult;
    @track groupTypeValue;
    @track selectedFilter;
    @track groupTypeLabel;
    @track comboBoxReady = false;
    defaultSortDirection = 'asc';
    sortDirection = 'asc';
    sortedBy;
    recordIsQuote = false;
    @track fields = {};
    @track columns = [];
    @track visibleColumns = [];
    @track tableReady = false;
    @track idList = [];
    @track disablePrevious;
    @track disableNext;
    @track page = 1;
    @track totalPage = 0;
    @track startingRecord = 1;
    @track endingRecord = 0;
    @track pageSize = 10;
    @track firstRun = true;
    @track linkValues = [];
    @track filterValues = [
        { label: 'All', value: 'All' },
        { label: 'Active', value: 'Active' },
        { label: 'Inactive', value: 'Inactive' }
    ];
    @track tempFilterData;
    @track filterLabel = 'All';
    @track customer = false;
    @track pageFilterData;
    @api get defaultTab() {
        return this._defaultTab;
    }

    set defaultTab(value) {
        this._defaultTab = value;
    }
    //sets the default tabe value and get values from the url
    connectedCallback() {
        //Gets the page api Name fromm the current URL

        this.urlPageApiName = location.href.split('/s/')[1];
        //Set's dinamically the list's label accordingly to the page url name
        this.dropDownLabel = this.urlPageApiName.split('-')[1].charAt(0).toUpperCase() + this.urlPageApiName.split('-')[1].slice(1);
        this.groupTypeLabel = this.defaultTab;
        this.pageUrl = location.href.split('/s/')[0];
        console.log('urlPageApiName' + this.urlPageApiName);

        if (this.urlPageApiName == 'mg-accounts') {
            this.customer = true;
        }
    }

    //Gets the Values to Query and the values to fill the dropdown
    @wire(getFilters, { urlPageApiName: '$urlPageApiName', groupTypeLabel: '$groupTypeLabel' })
    filters(result) {
        if (result.data) {
            // let tempObjectList = [];
            let tempDropDownOptions = [];
            let tempGroupTypeValue;
            console.log('filters: ' + JSON.stringify(result.data));
            result.data.forEach(filter => {
                if (filter.IsDeleted == false) {
                    if (filter.Renown_CPQ_Condition__c != null && filter.Renown_CPQ_Condition__c != '') {
                        if (this.firstRun) {
                            if (this.defaultTab.toLowerCase() == filter.Renown_CPQ_Label__c.toLowerCase()) {
                                this.filters = filter.Renown_CPQ_Condition__c.trim().toLowerCase();
                            }
                        } else {
                            if (this.groupTypeLabel.toLowerCase() == filter.Renown_CPQ_Label__c.toLowerCase()) {
                                this.filters = filter.Renown_CPQ_Condition__c.trim().toLowerCase();
                            }
                        }
                        // filter.Renown_CPQ_RecordTypes__c.split(',').forEach(RecordType =>{
                        //     if(this.firstRun){
                        //         if(this.defaultTab.toLowerCase() == RecordType.trim().toLowerCase()){
                        //             this.filters = filter.Renown_CPQ_Condition__c.trim().toLowerCase();;
                        //         }
                        //     } else{
                        //         if(this.groupTypeLabel == RecordType.trim().toLowerCase()){
                        //             this.filters = filter.Renown_CPQ_Condition__c.trim().toLowerCase();
                        //         }
                        //     }
                        // })
                    } else {
                        this.filters = 'no';
                    }
                    if (this.firstRun) {
                        if (this.defaultTab.toLowerCase() == filter.Renown_CPQ_Label__c.toLowerCase()) {
                            this.objectName = filter.Renown_CPQ_ObjectName__c.trim().toLowerCase();
                        }
                        tempDropDownOptions[filter.Renown_CPQ_DisplayOrder__c] = ({ value: filter.Id, label: filter.Renown_CPQ_Label__c });
                        if (filter.Renown_CPQ_Label__c.toLowerCase() == this.defaultTab.trim().toLowerCase()) {
                            tempGroupTypeValue = filter.Id;
                        }
                    } else {
                        console.log('groupTypeLabel: ' + this.groupTypeLabel);
                        if (this.groupTypeLabel.toLowerCase() == filter.Renown_CPQ_Label__c.toLowerCase()) {
                            this.objectName = filter.Renown_CPQ_ObjectName__c.trim().toLowerCase();
                        }
                    }
                    // filter.Renown_CPQ_RecordTypes__c.split(',').forEach(RecordType => {
                    //     if (this.firstRun) {
                    //         if (this.defaultTab.toLowerCase() == RecordType.trim().toLowerCase()) {
                    //             this.objectName = filter.Renown_CPQ_ObjectName__c.trim().toLowerCase();
                    //         }
                    //     } else {
                    //         if (this.groupTypeLabel.toLowerCase() == RecordType.trim().toLowerCase()) {
                    //             this.objectName = filter.Renown_CPQ_ObjectName__c.trim().toLowerCase();
                    //         }
                    //     }
                    // })

                }

                // if (this.firstRun) {
                //     tempObjectList.push(filter.Renown_CPQ_ObjectName__c.trim().toLowerCase())
                //     this.recordTypes = this.recordTypes.concat(filter.Renown_CPQ_RecordTypes__c.split(',').map(f => f.trim().toLowerCase()));
                // }
                console.log(' this.filters' + JSON.stringify(this.filters));
            });
            if (this.firstRun) {
                this.comboBoxReady = true;
                this.dropDownOptions = tempDropDownOptions.filter(x => (x !== null && x.label !== "Medicare"));
                this.groupTypeValue = tempGroupTypeValue;
            }

            // if (this.firstRun) {
            //     this.objectList = tempObjectList;
            // }
        } else if (result.error) {
            console.log('Error GetFilters: ', JSON.stringify(result.error))
        }
    }

    // //Get the redord Types
    // @wire(getRecordTypes, { recordTypes: '$recordTypes', objectList: '$objectList' })
    // recordTypes(result) {
    //     if (result.data && this.firstRun && !this.isEmpty(result.data)) {
    //         for (let key in result.data) {
    //             this.dropDownOptions.push({ value: result.data[key], label: key });
    //             if (key.toLowerCase() == this.defaultTab.trim().toLowerCase()) {
    //                 this.groupTypeValue = result.data[key];
    //             }
    //         }
    //         this.comboBoxReady = true;
    //     } else if (result.error) {
    //         console.log('Error getReccordTypes: ', JSON.stringify(result.error))
    //     }
    // }

    //Gets columns from CS.
    @wire(getColumns, { urlPageApiName: '$urlPageApiName', groupTypeValue: '$groupTypeValue' })
    columns(result) {
        if (result.data) {
            let tempColumns = [];
            let tempVisibleColumns = [];
            let queryFields = [];
            this.visibleColumns = [];
            console.log('columns: ' + JSON.stringify(result.data));
            result.data.forEach(row => {
                if (row != undefined) {

                    if (row.Renown_CPQ_Active__c && row.IsDeleted == false && row.Renown_CPQ_PageAPIName__c == this.urlPageApiName && row.Renown_CPQ_Filter__c) {
                        let useColumn = false;
                        if (row.Renown_CPQ_Filter__c.toLowerCase() == this.groupTypeLabel.toLowerCase()) {
                            console.log('filter: ' + row.Renown_CPQ_Filter__c.toLowerCase());
                            console.log('groupTypeLabel: ' + this.groupTypeLabel.toLowerCase());
                            useColumn = true;
                        }
                        // row.Renown_CPQ_Filter__c.split(',').forEach(recordType => {
                        //     if (recordType.trim().toLowerCase() == this.groupTypeLabel.toLowerCase()) {
                        //         useColumn = true;
                        //     }
                        // })
                        let columnRow = {};
                        columnRow.label = row.Renown_CPQ_Label__c;

                        if (row.Renown_CPQ_FieldApiName__c) {
                            columnRow.fieldName = row.Renown_CPQ_FieldApiName__c.replace(/[^a-zA-Z ]/g, "");
                        } else {
                            columnRow.fieldName = '';
                        }

                        columnRow.Renown_CPQ_FieldApiName__c = row.Renown_CPQ_FieldApiName__c
                        columnRow.type = row.Renown_CPQ_Type__c.toLowerCase();
                        columnRow.hideDefaultActions = row.Renown_CPQ_HideDefaultActions__c;
                        columnRow.sortable = row.Renown_CPQ_Sortable__c;

                        if (columnRow.type == 'action') {
                            columnRow.typeAttributes = {
                                /*rowActions:[
                                    {label: 'Resume', Name:'Resume'},
                                    {label: 'View', Name:'View'}
                                ]*/
                                rowActions: {
                                    fieldName: "rowActions"
                                }
                            };
                        }
                        if (columnRow.type.toLowerCase() == 'url') {
                            columnRow.fieldName = 'idURLValue' + columnRow.Renown_CPQ_FieldApiName__c.replace('.', '');
                            columnRow.Renown_CPQ_URLValue__c = row.Renown_CPQ_URLValue__c;
                            columnRow.typeAttributes = {
                                label: {
                                    fieldName: 'labelURLValue' + columnRow.Renown_CPQ_FieldApiName__c.replace('.', '')
                                },
                                target: '_blank'
                            }
                        }
                        if (columnRow.type.toLowerCase() == 'date') {
                            columnRow.typeAttributes = {
                                "day": "2-digit",
                                "hour": "2-digit",
                                "hour12": true,
                                "minute": "2-digit",
                                "month": "2-digit",
                                "year": "numeric",
                                timeZone: TIME_ZONE
                            }
                        }
                        if (row.Renown_CPQ_Column_Order__c != null && useColumn) {
                            tempVisibleColumns[row.Renown_CPQ_Column_Order__c] = columnRow;
                        }

                        tempColumns.push(columnRow);
                        if (row.Renown_CPQ_FieldApiName__c != null && useColumn) {
                            if (queryFields.indexOf(row.Renown_CPQ_FieldApiName__c) === -1) {
                                queryFields.push(row.Renown_CPQ_FieldApiName__c);
                            }
                        }
                        if (row.Renown_CPQ_URLValue__c && useColumn) {
                            if (queryFields.indexOf(row.Renown_CPQ_FieldApiName__c) === -1) {
                                queryFields.push(row.Renown_CPQ_FieldApiName__c);
                            }
                            this.linkValues.push(row.Renown_CPQ_URLValue__c);
                        }
                    }
                }
            })
            let IdColumn = {
                label: 'Id',
                fieldName: 'Id',
                Renown_CPQ_FieldApiName__c: 'Id',
                type: 'text'
            };
            let GroupTypeColumn = {
                label: 'Group Type',
                fieldName: 'GroupType',
                Renown_CPQ_FieldApiName__c: 'RecordType.DeveloperName',
                type: 'text'
            };

            if (this.urlPageApiName == 'my-renewals') {
                let renewalsColumn;
                renewalsColumn = {
                    label: 'Is Renewals',
                    fieldName: 'Renown_CPQ_IsRenewals__c',
                    Renown_CPQ_FieldApiName__c: 'Renown_CPQ_IsRenewals__c',
                    type: 'checkbox'
                }
                queryFields.push('Renown_CPQ_IsRenewals__c');
                if (this.groupTypeValue == 'Renown_CPQ_Medicare') {
                    queryFields.push('Renown_CPQ_LockChanges__c');
                }
                tempColumns.push(renewalsColumn);
            }
            tempColumns.push(IdColumn);
            tempColumns.push(GroupTypeColumn);

            this.visibleColumns = tempVisibleColumns.filter(x => x !== null);


            this.columns = tempColumns;
            this.fields = queryFields;
            //this.tableReady = true;
            // console.log('objectName: ' + this.objectName);
            //  console.log('filters: ' + this.filters);
            // console.log('fields: ' + JSON.stringify(this.fields));

        } else if (result.error) {
            console.log('Error GetColumns: ', result.error)
        }
    }


    @wire(getSObject, { objectName: '$objectName', filters: '$filters', fields: '$fields' })
    quotes(result) {
        this.recordIsQuote = false;

        //if (result.data && this.tableReady) {
        if (result.data) {
            this.dataSize = result.data.length;
            let fixedData = [];
            let tempIdList = [];
            console.log('quotes: ' + JSON.stringify(result.data));
            result.data.forEach(row => {
                //added by Tim Harrington on 7/7/2022
                //we keep track if we add any quotes to the list of Renewals
                //then the Effective Date column is not necessary - would just end up being an empty unused column so we remove it
                if (row.RecordType.Name == 'Small Group Quote' || row.RecordType.Name == 'Small Group Quote - AHP') {
                    this.recordIsQuote = true;
                }
                let fixedRow = {};
                this.columns.forEach(column => {
                    if (column.Renown_CPQ_FieldApiName__c != undefined) {
                        if (column.type.toLowerCase() == 'url') {
                            fixedRow[column.typeAttributes.label.fieldName] = this.resolvePath(row, column.Renown_CPQ_FieldApiName__c);
                            fixedRow[column.fieldName] = '/' + this.resolvePath(row, column.Renown_CPQ_URLValue__c);
                        } else {
                            fixedRow[column.fieldName] = this.resolvePath(row, column.Renown_CPQ_FieldApiName__c);
                        }

                    }
                })
                fixedRow.rowActions = [{ label: 'View', Name: 'View' }];
                if (row.Renown_CPQ_IsRenewals__c && row.Status.toLowerCase() == 'draft') {
                    console.log('ROW->' + JSON.stringify(row));
                    if (row.RecordType.DeveloperName == 'Renown_CPQ_Medicare') {
                        if (row.Renown_CPQ_LockChanges__c == false) {
                            fixedRow.rowActions.push({ label: 'Launch Renewals', name: 'LaunchRenewals' });
                        }
                    } else if (row.RecordType.DeveloperName != 'Renown_CPQ_AHPContract' && row.RecordType.DeveloperName != 'Renown_CPQ_SGContract') {
                        console.log('Entro if != ' + this.groupTypeValue);
                        fixedRow.rowActions.push({ label: 'Launch Renewals', name: 'LaunchRenewals' });
                    }
                }

                tempIdList.push(fixedRow.Id);
                fixedData.push(fixedRow);
            })

            if ((this.groupTypeLabel == 'Renewal - SG Commercial' || this.groupTypeLabel == 'Renewal - SG AHP') && this.recordIsQuote == false) { //added by Tim harrington on 7/7
                let visibleColumnsTemp = [];
                for (let propt in this.visibleColumns) {
                    if (this.visibleColumns[propt].label != 'Effective Date') {
                        visibleColumnsTemp.push(this.visibleColumns[propt]);
                    }
                }
                this.visibleColumns = visibleColumnsTemp;
            }

            this.idList = tempIdList;
            this.firstRun = false;
            this.tableReady = true;
            this.data = this.originalData = fixedData;

            this.displayedData = this.originalData.slice(0, this.pageSize);
            this.tempFilterData = this.originalData;

            this.checkButtonsVisibility();
            this.filterDropdownValue();

        }
        else if (result.error) {
            console.log('Error getQuotes: ', result.error)
        }
    }

    /* @wire(getSavedOmniscripts, { idList: '$idList' })
     omniscripts(result) {
         this.savedOmniscriptResult = result;
         if (result.data) {
             console.log('omniscripts: '+JSON.stringify(result.data));
             this.tableReady = false;
             console.log('DATA:'+ JSON.stringify(this.originalData));
             this.originalData.forEach(row => {
                 if (row.Status) {
                         if (result.data[row.Id] && (row.Status.toLowerCase() == 'draft' || row.Status.toLowerCase() == 'in process')) {
                          row.omniLink = result.data[row.Id];
                          row.rowActions.push({ label: 'Resume', Name: 'Resume' })
                     }
                 }
             });
 
             this.data = this.originalData;
             this.displayedData = this.data.slice(0, this.pageSize);
             this.checkButtonsVisibility();
             this.filterDropdownValue();
             this.firstRun = false;
             this.tableReady = true;
         } else if (result.error) {
             this.savedOmniscriptResult = undefined;
             console.log('Error getQuotes: ', JSON.stringify(result.error))
         }
 
     }
 */

    get groupTypeOptions() {
        return this.dropDownOptions;
    }

    isEmpty = (obj) => {
        return Object.keys(obj).length === 0 && obj.constructor === Object;
    }

    resolvePath = (object, path, defaultValue) => path.split('.').reduce((o, p) => o ? o[p] : defaultValue, object)

    handleDropDownChange = event => {
        this.filterLabel = 'All';
        this.groupTypeLabel = event.target.options.find(opt => opt.value === event.detail.value).label;
        this.groupTypeValue = event.detail.value;
        this.tableReady = false;
        this.filterDropdownValue();
        console.log('drpdn' + JSON.stringify(this.displayedData));
    }

    //All , Active , Inactive filters//
    handleFilters = event => {
        var today = new Date();
        var dd = String(today.getDate()).padStart(2, '0');
        var mm = String(today.getMonth() + 1).padStart(2, '0'); //January is 0!
        var yyyy = today.getFullYear();
        today = yyyy + '-' + mm + '-' + dd;

        this.page = 1
        this.endingRecord = 0;

        this.filterLabel = event.detail.value;
        this.filterDataSize(this.filterLabel, this.page);


        this.tableReady = true;


    }
    filterDropdownValue = () => {
        // let filteredData = [];
        // this.originalData.forEach(row => {
        //     if (row.GroupType == this.groupTypeValue) {
        //         filteredData.push(row);
        //     }
        // })
        //if (this.groupTypeValue != null && this.groupTypeValue != 'All') {
        //     this.data = filteredData;
        // } else {
        //     this.data = this.originalData;
        // }

        this.data = this.originalData;
        this.page = 1
        this.endingRecord = 0;
        this.tableReady = true;
        this.displayRecordPerPage(this.page);
        this.checkButtonsVisibility();
    }

    handleSearch = event => {
        this.searchKey = event.target.value;

        let filteredData;
        if (this.searchKey != null && this.searchKey != '') {
            this.filterDropdownValue();
            filteredData = this.lookup(this.searchKey, this.data, this.visibleColumns);
        } else {
            this.filterDropdownValue();
            filteredData = this.data;
        }

        this.data = filteredData;
        this.page = 1
        this.endingRecord = 0;
        this.displayRecordPerPage(this.page);
        this.checkButtonsVisibility();
    }

    lookup = (Key, Array, Columns) => {
        let myArray = [];
        Array.forEach(element => {
            let match = false;
            Columns.forEach(Column => {
                if (Column.type.toLowerCase() == 'url') {
                    if (element[Column.fieldName] != undefined) {
                        if (element[Column.fieldName].toString().toLowerCase().search(Key.toLowerCase()) !== -1) {
                            match = true;
                        }
                    }
                    if (element[Column.typeAttributes.label.fieldName] != undefined) {
                        if (element[Column.typeAttributes.label.fieldName].toString().toLowerCase().search(Key.toLowerCase()) !== -1) {
                            match = true;
                        }
                    }
                }
                if (element[Column.fieldName] != undefined) {
                    if (element[Column.fieldName].toString().toLowerCase().search(Key.toLowerCase()) !== -1) {
                        match = true;
                    }
                }
            });
            if (match) {
                myArray.push(element);
            }
        });
        return myArray;
    }

    onHandleSort = event => {
        let sortedByValue;
        this.sortedBy = event.detail.fieldName;
        if (event.detail.fieldName.includes('idURLValue')) {
            sortedByValue = event.detail.fieldName.replace('idURLValue', 'labelURLValue');
        } else {
            sortedByValue = this.sortedBy;

        }
        this.sortDirection = event.detail.sortDirection;
        this.sortData(sortedByValue, this.sortDirection);
    }

    sortData = (fieldName, direction) => {
        if (this.data) {
            let parseData = JSON.parse(JSON.stringify(this.data));

            let keyValue = (a) => {
                return a[fieldName];
            };

            let isReverse = direction === 'asc' ? 1 : -1;

            parseData.sort((x, y) => {
                x = keyValue(x) ? keyValue(x) : '';
                y = keyValue(y) ? keyValue(y) : '';

                return isReverse * ((x > y) - (y > x));
            });
            this.data = parseData;
            this.page = 1;
            this.displayedData = this.data.slice(0, this.pageSize);
            this.displayRecordPerPage(this.page);
            this.checkButtonsVisibility();
        }
    }

    handleRowAction = event => {
        let action = event.detail.action;

        let row = event.detail.row;
        switch (action.label) {
            case 'View':
                this[NavigationMixin.Navigate]({
                    type: 'standard__recordPage',
                    attributes: {
                        recordId: row.Id,
                        actionName: 'view'
                    }
                });
                break;
            case 'Resume':
                this[NavigationMixin.Navigate]({
                    type: 'standard__webPage',
                    attributes: {
                        url: this.pageUrl + '/s/' + row.omniLink
                    }
                });
                break;
            case 'Launch Renewals':
                let urlRenewals = '';
                console.log('Object Name->' + this.objectName);
                console.log('Row Group Type' + row.GroupType);
                if (this.objectName == 'contract') {
                    if (row.GroupType == 'Renown_CPQ_Individual') {
                        console.log('Entro en IFP');
                        urlRenewals = this.pageUrl + '/s/individual-and-family-renewals?vlocity_ins__target=c:RenewalsIFPEnrollmentApplicationEnglish&c__layout=newport&ContractId=' + row.Id
                    } else if (row.GroupType == 'Renown_CPQ_Medicare') {
                        urlRenewals = this.pageUrl + '/s/scp-enrollment-renewals?vlocity_ins__target=c:RenewalsSCPEnrollmentApplicationEnglish&c__layout=newport&ContractId=' + row.Id
                    }
                } else if (this.objectName == 'quote') {
                    urlRenewals = this.pageUrl + '/s/small-group-renewals?vlocity_ins__target=c:SGRenewalsQuotingEnglish&c__layout=newport&QuoteId=' + row.Id
                } else if (this.objectName == 'contract,quote') { //added by Tim Harrington on 7/6/2022
                    urlRenewals = this.pageUrl + '/s/small-group-renewals?vlocity_ins__target=c:SGRenewalsQuoteAndEnrollmentEnglish&c__layout=newport&QuoteId=' + row.Id
                }
                console.log(urlRenewals);
                this[NavigationMixin.Navigate]({
                    type: 'standard__webPage',
                    attributes: {
                        url: urlRenewals
                    }
                });
                break;
        }
    }

    PaginationButtonsHandler = (event) => {
        if (event.target.value == 'Next') {
            if (this.page < this.totalPage) {
                this.page = this.page + 1;
                this.displayRecordPerPage(this.page);
            }
        } else if (event.target.value == 'Previous') {
            if (this.page > 1) {
                this.page = this.page - 1;
                this.displayRecordPerPage(this.page);
            }
        }
        this.checkButtonsVisibility();
    }

    displayRecordPerPage(page) {

        if (this.filterLabel == 'Active' || this.filterLabel == 'Inactive') {
            //  alert('pageFilterData'+ this.pageFilterData.length);
            this.displayedData = this.pageFilterData.slice(0, this.pageSize);
            this.startingRecord = ((page - 1) * this.pageSize);
            this.endingRecord = (this.endingRecord > this.pageFilterData.length) ? this.pageFilterData.length : (this.pageSize * this.page);
            this.displayedData = this.pageFilterData.slice(this.startingRecord, this.endingRecord);
            this.startingRecord = this.startingRecord + 1;
        }
        else if (this.filterLabel == 'All') {

            this.displayedData = this.displayedData.slice(0, this.pageSize);
            this.startingRecord = ((page - 1) * this.pageSize);
            this.endingRecord = (this.endingRecord > this.dataSize) ? this.dataSize : (this.pageSize * this.page);
            this.displayedData = this.data.slice(this.startingRecord, this.endingRecord);
            this.startingRecord = this.startingRecord + 1;
        }



    }

    filterDataSize(filterlabel, page) {
        var today = new Date();
        var dd = String(today.getDate()).padStart(2, '0');
        var mm = String(today.getMonth() + 1).padStart(2, '0'); //January is 0!
        var yyyy = today.getFullYear();
        today = yyyy + '-' + mm + '-' + dd;


        let usedData;
        if (filterlabel == 'Active') {
            usedData = this.tempFilterData.filter(data => data.RenownCPQContractEndDatec > today);
            console.log('ActiveDisplayed' + JSON.stringify(this.displayedData));
        }
        else if (filterlabel == 'Inactive') {
            usedData = this.tempFilterData.filter(data => data.RenownCPQContractEndDatec < today);
            console.log('INActiveDisplayed' + JSON.stringify(this.displayedData));
        }
        else {
            usedData = this.tempFilterData;
        }
        this.pageFilterData = usedData;

        this.displayRecordPerPage(page);
        this.checkButtonsVisibility();


    }

    checkButtonsVisibility = () => {
        if (this.filterLabel == 'All') {
            let dataSize = this.data.length;

            this.totalPage = Math.ceil(dataSize / this.pageSize);

            this.disablePrevious = (this.page == 1);

            this.disableNext = (this.page >= this.totalPage);


        }
        else {
            let dataSize = this.pageFilterData.length;
            //console.log('dataSize: ' + dataSize);
            this.totalPage = Math.ceil(dataSize / this.pageSize);
            // console.log('totalPage: ' + this.totalPage);
            this.disablePrevious = (this.page == 1);
            //  console.log('disablePrevious: ' + this.disablePrevious);
            this.disableNext = (this.page >= this.totalPage);
            //  console.log('disableNext: ' + this.disableNext);
        }

    }


}