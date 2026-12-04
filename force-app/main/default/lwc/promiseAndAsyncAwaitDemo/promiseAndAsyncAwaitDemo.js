import { LightningElement } from 'lwc';

export default class PromiseAndAsyncAwaitDemo extends LightningElement {
    val1;
    val2;

    val1Change(event) {
        this.val1 = event.target.value;
    }

    val2Change(event) {
        this.val2 = event.target.value;
    }

    promiseDemo(param1, param2) {
        return new Promise((resolve, reject) => {
            if (param1 == param2) resolve();
            else reject();
        });
    }

    testPromise() {
        this.promiseDemo(this.val1, this.val2)
            .then((result) => {
                alert("Resolved and Fulfilled");
            })
            .catch((result) => {
                alert("Reject and Failed");
            });
    }

    async asyncDemo() {
        await this.testPromise();
        return 'This is asyncDemo';
    }

    testAsync() {
        this.asyncDemo()
            .then((result) => {
                alert(result);
            });
    }
}