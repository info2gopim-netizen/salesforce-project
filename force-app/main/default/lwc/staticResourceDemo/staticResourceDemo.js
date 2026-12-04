import { LightningElement } from 'lwc';
import agentIcon from '@salesforce/resourceUrl/Agent_Note_Icon';
import callflowicons from '@salesforce/resourceUrl/TelesalesCallFlowIcons';
/*import moment from '@salesforce/resourceUrl/moment';
import css_file from '@salesforce/resourceUrl/CSS';
import { loadScript, loadStyle } from 'lightning/platformResourceLoader'; */
export default class StaticResourceDemo extends LightningElement {
    AgentIcon = agentIcon;
    ChampionIcond = callflowicons+ '/TelesalesCallFlow/CallFlowChampion.png';

 /*   connectedCallback(){
        Promise.all(
            loadScript(this, moment),
            loadStyle(this, css_file)
        )
        .then(() => {

        })
        .catch(error => {

        });

    }
*/
}