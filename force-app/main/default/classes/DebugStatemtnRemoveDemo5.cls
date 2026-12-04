/************************************************************************************ 
 * Class Name        :   AutoRemoveSystemDebugStatFromApexCode 
 * Author            :   Gopi Marri 
 * Last Modified By  :    
 * Version           :   1.0 
 * Methods           :   removeDebuStatementsByClassName() 
  
 *************************************************************************************/ 
 public class DebugStatemtnRemoveDemo5 { 
     public static void methodsWithDebug() {  
         System.debug('Test1&&&');
         System.debug('Test1&&&');
         System.debug('Test1&&&');
     }  
     public static void methodsWithoutDebug() {  
         Integer z = 0; //I am gopi Marri. 
         System.debug('Test1&&&');
         System.debug('Test1&&&');
     }      
      
 }