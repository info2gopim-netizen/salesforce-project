public class Apex5_ClassAndPropertiesStatConstr {
    
    String bykemodelnumber;  //Variable is not visible: when you create object and access through object.Solution for this is you have to create a setter and getter
    String bykeColor;
    String bykeManfactYear;
    Integer avlvleBykeunits = 56;
    public static final String bykeCompanyName = 'Honda';//If you want to freez this count then you can make it final
    
    public Apex5_ClassAndPropertiesStatConstr()
    {
        System.debug('Default constructor.');
        System.debug('Default constructor variables initialization.'+bykeColor+'  bykemodelnumber'+bykemodelnumber);
        //bykeCompanyName = 'test';  //Final members can only be assigned in their declaration, init blocks, or constructors: bykeCompanyName
        
    }
    
    public Apex5_ClassAndPropertiesStatConstr(String bykeManfactYear,Integer avlvleBykeunits)
    {
        avlvleBykeunits = 100;
        bykeManfactYear = '2019';
    }
    
    //Method with return type
    public Integer getBykeStockDetails(Integer reqNumberUnits)
    {
        this.avlvleBykeunits =  avlvleBykeunits - reqNumberUnits;
        return avlvleBykeunits;
    }
    //Setter method
    public void setBykeColor(String bykeColor)
    {
        this.bykeColor = bykeColor;
    }
    //getter method
    public string getBykeColor()
    {
        return bykeColor;
    }
}

/**
Apex5_ClassAndProperties obj = new Apex5_ClassAndProperties();
System.debug('Model Number'+ obj.getBykeStockDetails(2));  */