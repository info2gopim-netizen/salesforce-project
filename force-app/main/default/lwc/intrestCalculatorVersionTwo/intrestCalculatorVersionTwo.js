import { LightningElement } from 'lwc';
import { si } from 'c/utility'; // si(p, tYears, rPercent)

export default class IntrestCalculatorVersionTwo extends LightningElement {
    p = 0;
    r = 0;
    fromDate = null;
    toDate = null;

    numberOfDays = 0;
    numberOfMonths = 0;
    numberOfMonthsWithDivision = 0;
    totalMonthlyIntrest = 0;

    monthlyInterestAmount = 0;
    interestAmount = 0;
    totalInterestAndAmount = 0;

    // 1–10% dropdown options
    get rateOptions() {
        return Array.from({ length: 10 }, (_, i) => {
            const v = i + 1;
            return { label: `${v}%`, value: String(v) };
        });
    }

    handleFromDate(e) {
        const val = e.target.value;
        this.fromDate = val ? new Date(val) : null;
        this.recalcDates();
        this.autoCalculate();
    }
    handleToDate(e) {
        const val = e.target.value;
        this.toDate = val ? new Date(val) : null;
        this.recalcDates();
        this.autoCalculate();
    }
    handleClickPrice(e) {
        this.p = Number(e.target.value || 0);
        this.autoCalculate();
    }
    handleClickROI(e) {
        this.r = Number(e.detail?.value || e.target?.value || 0);
        this.autoCalculate();
    }

    autoCalculate() {
        if (this.p > 0 && this.r > 0 && this.numberOfMonths > 0) {
            this.calculateSi();
        }
    }

    // ✅ Updated with your original logic (si(p, tYears, r))
  // ✅ Treat r as MONTHLY %
// Monthly Interest = P * (r/100)
// Total Interest   = Monthly Interest * Total Months (whole months by default)
calculateSi() {
    if (this.p <= 0 || this.r <= 0) {
        this.monthlyInterestAmount = 0;
        this.interestAmount = 0;
        this.totalInterestAndAmount = this.p || 0;
        return;
    }

    // Use whole months; flip to false to use fractional months
    const USE_WHOLE_MONTHS = true;
    const months = Math.max(
        0,
        USE_WHOLE_MONTHS ? (this.numberOfMonths || 0) : Number(this.numberOfMonthsWithDivision || 0)
    );

    // ---- core monthly logic (no /12 anywhere) ----
    const monthly = this.p * (this.r / 100);           // MONTHLY %
    const totalInterest = monthly * months;

    this.monthlyInterestAmount = this.round2(monthly);
    this.interestAmount = this.round2(totalInterest);
    this.totalInterestAndAmount = this.round2(this.p + totalInterest);
}


    // === Date helpers ===
    recalcDates() {
        if (!this.fromDate || !this.toDate || isNaN(this.fromDate) || isNaN(this.toDate)) {
            this.numberOfDays = 0;
            this.numberOfMonths = 0;
            this.numberOfMonthsWithDivision = 0;
            return;
        }
        if (this.toDate < this.fromDate) {
            const t = this.fromDate;
            this.fromDate = this.toDate;
            this.toDate = t;
        }
        this.calcDays();
        this.calcMonths();
    }

    calcDays() {
        const d1 = this.fromDate, d2 = this.toDate;
        const utc1 = Date.UTC(d1.getFullYear(), d1.getMonth(), d1.getDate());
        const utc2 = Date.UTC(d2.getFullYear(), d2.getMonth(), d2.getDate());
        const msPerDay = 24 * 60 * 60 * 1000;
        const differDays = Math.round((utc2 - utc1) / msPerDay);
        this.numberOfDays = differDays;
        this.numberOfMonthsWithDivision = this.round2(differDays / 30.4375);
    }

    calcMonths() {
        const d1 = this.fromDate, d2 = this.toDate;
        let m = (d2.getFullYear() - d1.getFullYear()) * 12 + (d2.getMonth() - d1.getMonth());
        if (d2.getDate() < d1.getDate()) m -= 1;
        this.numberOfMonths = Math.max(0, m);
    }

    resetForm() {
        this.p = 0;
        this.r = 0;
        this.fromDate = null;
        this.toDate = null;
        this.numberOfDays = 0;
        this.numberOfMonths = 0;
        this.numberOfMonthsWithDivision = 0;
        this.monthlyInterestAmount = 0;
        this.interestAmount = 0;
        this.totalInterestAndAmount = 0;
    }

    round2(n) {
        return Number(Math.round((n + Number.EPSILON) * 100) / 100);
    }
}