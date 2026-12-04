import { LightningElement, wire } from 'lwc';
import searchBeer from '@salesforce/apex/BeerController.searchBeer';
import cartIco from '@salesforce/resourceUrl/cart';
import getCartId from '@salesforce/apex/BeerController.getCartId';
import createCartItems from '@salesforce/apex/BeerController.createCartItems';
export default class BeerList extends LightningElement {

    beerRecords;
    errros;
    cart = cartIco;
    cartId;
    itemsinCart = 0;

    connectedCallback() {
        this.defaultCartId();
    }

    defaultCartId() {
        getCartId()
            .then(data => {
                console.log('Cart Id', data)
                const wrapper = JSON.parse(data);
                if (wrapper) {
                    this.itemsinCart = wrapper.Count;
                    this.cartId = wrapper.CartId;
                }
            })
            .catch(error => {
                this.cartId = undefined;
                console.log(error);
            });
    }

    addToCart(event) {
        const selectBeerId = event.detail;
        console.log(' selectBeerId Id ', selectBeerId);
        this.itemsinCart = this.itemsinCart + 1;
        const selectBeerRecord = this.beerRecords.find(
            record => record.Id === selectBeerId
        );
        /*
            for(Beer__c beer : beerRecords ){
                if(beer.Id == selectBeerId ){
                    return beer;
                }
            }
        */
        /*  createCartItems({
              CartId : this.cartId,
              BeerId : selectBeerId,
              Amount : selectBeerRecord.Price__c
          })
          .then(data => {
              console.log(' Cart Item Id ', data);
              this.itemsinCart = this.itemsinCart + 1;
          })
          .catch(error => {
              console.log(error);
          }); */

    }


    @wire(searchBeer)
    wiredRecords({ error, data }) {

        if (data) {
            this.beerRecords = data;
            this.errors = undefined;
        }
        if (error) {
            this.beerRecords = undefined;
            this.errors = error;
        }
    }

    handleEvent(event) {
        const eventVal = event.detail;

        searchBeer({
            searchParam: eventVal
        })
            .then(result => {

                this.beerRecords = result;
                this.errros = undefined;
            })
            .catch(error => {

                this.errors = error;
                this.beerRecords = undefined;
            })
    }
}