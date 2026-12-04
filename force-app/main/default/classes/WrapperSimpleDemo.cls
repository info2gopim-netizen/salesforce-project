public class WrapperSimpleDemo
{
    public List<TableRow> listTableRow {set;get;}
    
    public WrapperSimpleDemo()
    {
        listTableRow = new List<TableRow>();
        TableRow tr ;
        for(Contact c:[Select Name,Phone,Email,Account.Name  from Contact limit 5])
        {
            tr = new TableRow();
            tr.Name = c.Name;
            tr.Phone = c.phone;
            tr.Email = c.Email;
            tr.accountName = c.Account.Name;
            listTableRow.add(tr);
        }
        
    }

    public class TableRow
    {
        public String Name {set;get;}
        public String Phone {set;get;}
        public String Email {set;get;}
        public String accountName {set;get;}

    }
   
}