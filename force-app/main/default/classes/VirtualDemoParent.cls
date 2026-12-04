public virtual class VirtualDemoParent {
    
    public virtual void write(){
        System.debug('I am from Virtual Parent class.');
    }
    
    public  Double salary(){
        return 12345.22;
    }
    
    public virtual void displayName(String name){
        System.debug('This method is declared with virtual keyword'+Name);
    }
    
}