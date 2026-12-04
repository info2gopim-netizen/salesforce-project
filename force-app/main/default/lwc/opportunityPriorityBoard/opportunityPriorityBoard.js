import { LightningElement } from 'lwc';
import getTopOpportunities from '@salesforce/apex/OpportunityPriorityBoardController.getTopOpportunities';
import { reduceErrors } from 'c/ldsUtils';

function buildColumns(useRecordCurrency) {
    const amountColumn = {
        label: 'Amount',
        fieldName: 'amount',
        type: 'currency'
    };
    if (useRecordCurrency) {
        amountColumn.typeAttributes = {
            currencyCode: { fieldName: 'currencyCode' }
        };
    }

    return [
        {
            label: 'Opportunity Name',
            fieldName: 'recordUrl',
            type: 'url',
            typeAttributes: {
                label: { fieldName: 'name' },
                target: '_self'
            }
        },
        { label: 'Stage', fieldName: 'stage', type: 'text' },
        {
            label: 'Priority Score',
            fieldName: 'priorityScore',
            type: 'number',
            typeAttributes: {
                minimumFractionDigits: 0,
                maximumFractionDigits: 2
            }
        },
        amountColumn,
        {
            label: 'Close Date',
            fieldName: 'closeDate',
            type: 'date-local',
            typeAttributes: {
                year: 'numeric',
                month: 'short',
                day: '2-digit'
            }
        }
    ];
}

export default class OpportunityPriorityBoard extends LightningElement {
    columns = buildColumns(false);
    opportunities = [];
    errorMessage;
    isLoading = true;

    connectedCallback() {
        this.loadOpportunities();
    }

    get hasOpportunities() {
        return this.opportunities.length > 0;
    }

    get showEmpty() {
        return !this.isLoading && !this.errorMessage && this.opportunities.length === 0;
    }

    handleRefresh() {
        this.loadOpportunities();
    }

    async loadOpportunities() {
        this.isLoading = true;
        this.errorMessage = undefined;
        try {
            const records = await getTopOpportunities();
            const rows = (records || []).map((record) => ({
                id: record.Id,
                name: record.Name,
                recordUrl: `/${record.Id}`,
                stage: record.StageName,
                priorityScore: record.Priority_Score__c,
                amount: record.Amount,
                currencyCode: record.CurrencyIsoCode,
                closeDate: record.CloseDate
            }));
            this.columns = buildColumns(rows.some((row) => row.currencyCode));
            this.opportunities = rows;
        } catch (error) {
            const messages = reduceErrors(error);
            this.errorMessage =
                messages.length > 0
                    ? messages.join(' ')
                    : 'Unable to load opportunities. Refresh to try again.';
        } finally {
            this.isLoading = false;
        }
    }
}