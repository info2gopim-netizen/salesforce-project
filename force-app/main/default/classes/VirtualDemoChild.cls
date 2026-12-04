/** A class extends another class using the extends keyword in the class definition. A class can only extend one other class, but it can
implement more than one interface*/
public class VirtualDemoChild extends VirtualDemoParent {
    
    
    public override void write(){
        System.debug('I am from Virtual child class.');
    }
    
    // Method only in this class
    public Double computePrice() {
        return 1.5;
    }
    
    public override void displayName(String firstname){
        System.debug('This method is declared with virtual keyword with different variable name'+ firstname);
    }    
    
}

/**
 * VirtualDemoChild child = new VirtualDemoChild();
child.displayName('Raju');
child.write();*/