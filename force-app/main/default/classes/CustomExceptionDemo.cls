public class CustomExceptionDemo {
    public static void throwCustomException() {
        try {
            throw new MyCustomException('This is Custom Exception Message');
        }
        catch(Exception ex) {
            System.debug('Custom Exception Message ===> '+ex.getMessage());
        }
    }
   /* // custom exception class
    public class MyCustomException extends Exception {} */
}

/*
 * Run below code from the anonymous window.
CustomExceptionDemo.throwCustomException();*/