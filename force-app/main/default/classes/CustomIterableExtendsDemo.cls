//Implementing Iterable class
global class CustomIterableExtendsDemo  implements Iterable<Opportunity>{
    
    global Iterator<Opportunity> Iterator(){
        return new CustomIteratorDemo();  //we are calling CustomIteratorDemo class
    }
    

}