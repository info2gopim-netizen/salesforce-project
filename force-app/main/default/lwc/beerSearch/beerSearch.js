import { LightningElement, track } from 'lwc';

export default class BeerSearch extends LightningElement {
    @track searchValue;

    //Passing data fromc child to parent you have to use onseach as event name
    handleChange(event){
        const value = event.target.value;

        const searchEvent = new CustomEvent(
            'search',
            {
                detail : value
            }
        );
        this.dispatchEvent(searchEvent);
    }
}