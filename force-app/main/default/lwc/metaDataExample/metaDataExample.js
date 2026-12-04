import { api, LightningElement } from 'lwc';

export default class MetaDataExample extends LightningElement {
    @api message;
    @api pageno;
    @api recordId;
}