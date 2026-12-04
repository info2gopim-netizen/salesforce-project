import { LightningElement, wire, track } from 'lwc';
import fetchMapData from '@salesforce/apex/apexMapController.fetchMapData';
 
export default class LWCMap extends LightningElement {
    @track mapData= [];
    @track error;
 
    @wire(fetchMapData)
    wireMapData({error, data}) {
        if (data) {
            console.log(data);
            var conts = data;
            for(var key in conts){
                this.mapData.push({value:conts[key], key:key});
            }
        } else if (error) {
            this.error = error;
        }
    }
}