function calculateTax()
{
    var sal = document.getElementById("pg:fm1:sl").value;
    var tax = document.getElementById("pg:fm1:tx").value;
    document.getElementById("pg:fm1:total").value = sal - (sal * tax /100);
}