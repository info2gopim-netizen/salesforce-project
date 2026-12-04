import { api, LightningElement } from 'lwc';
import { si } from 'c/utility';
export default class IntrestCalculator extends LightningElement {

    p;
    r;
    t;
    fromDate;
    intrestAmount;
    toDate;
    totalIntrestAndAmount; y
    numberOfDays;
    numberOfMonths;
    numberOfMonthsWithDivision;
    constructor() {
        super();
        const s = si(10000, 1, 10);
        console.log(' Simple Interest is ', s);
    }
    handleFromDate(event) {
        this.fromDate = new Date(event.target.value);
        console.log(this.fromDate);
    }
    handleToDate(event) {
        this.toDate = new Date(event.target.value);
        console.log(this.toDate);
        this.daysCalculation();
        this.numberOfMonthsCalc()
    }
    handleClickPrice(event) {
        this.p = Number(event.target.value);
    }
    handleClickTerm(event) {
        this.t = Number(event.target.value);
    }
    handleClickROI(event) {
        this.r = Number(event.target.value);
    }

    calculateSi() {
        const s = si(this.p, this.t, this.r);
        this.totalIntrestAndAmount = this.p + s;
        this.intrestAmount = s;
        console.log(' Simple Interest is ', s);
    }

    daysCalculation() {
        const date2 = new Date(this.toDate);
        const date1 = new Date(this.fromDate);
        var timeDiffrence = Math.abs(date2.getTime() - date1.getTime());
        var differDays = Math.ceil(timeDiffrence / (1000 * 3600 * 24));
        this.numberOfDays = differDays;
        this.numberOfMonthsWithDivision = differDays / 31;
        console.log("Number of days ", differDays);
       // alert(differDays);
    }
    numberOfMonthsCalc() {
        let months = 0;
        const d2 = new Date(this.toDate);
        const d1 = new Date(this.fromDate);
        months = (d2.getFullYear() - d1.getFullYear()) * 12;
        months -= d1.getMonth();
        months += d2.getMonth();
        this.numberOfMonths = months <= 0 ? 0 : months;
      //  alert(months);
    }
}