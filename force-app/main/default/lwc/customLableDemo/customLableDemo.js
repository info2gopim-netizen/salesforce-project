import { LightningElement } from 'lwc';
import WEL_LABEL from '@salesforce/label/c.WelcomeMessage';
import agentIcon from '@salesforce/resourceUrl/Agent_Note_Icon';

// Example :- import TRAILHEAD_LOGO from '@salesforce/resourceUrl/trailhead_logo';
export default class CustomLableDemo extends LightningElement {
    
    CustomLabelDmeo = WEL_LABEL;
    AgentIcon = agentIcon;
}