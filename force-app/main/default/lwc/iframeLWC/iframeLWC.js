import { LightningElement } from 'lwc';

export default class IframeLWC extends LightningElement {
    height = '900px';
    referrerPolicy = 'no-referrer';
    sandbox = '';
    url = 'https://www.google.com/';
    width = '100%'
}