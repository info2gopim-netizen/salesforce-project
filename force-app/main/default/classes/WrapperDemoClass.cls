public class WrapperDemoClass
{
    public List<WrappAcc> wrapAccList{set;get;}
    public List<WrappAcc> getListAccouts()
    {
        List<Account> accs = [Select Id,Name,Industry,Phone from Account limit 10];
        wrapAccList = new List<WrappAcc>();
        for(Account acc : accs)
        {
            wrapAccList.add(new WrappAcc(acc,false));
        }
        return wrapAccList;
    }
    
    
    public class WrappAcc
    {
        public Account acc{set;get;}
        public Boolean isChecked{set;get;}
        public WrappAcc(Account accrec,Boolean isSelected)
        {
            acc = accrec;
            isChecked = isSelected;
        }
    }
    
}