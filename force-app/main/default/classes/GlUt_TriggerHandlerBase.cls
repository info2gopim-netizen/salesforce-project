/**********************************************************************************************
@author         Capgemini : Amit Kumar
@date           15-Dec-2021
@description:   This TriggerHandlerBase Class needs to be implemented by handler class           
@revisions:  
**********************************************************************************************/
public virtual class GlUt_TriggerHandlerBase{
    
    public class NotImplementedException extends Exception{}
    
    /**********************************************************************************************
    @author         Capgemini: Amit Kumar
    @date           15-Dec-2021
    @param          GlUt_TriggerHandlerObj inputParam
    @return         void
    @description    This method is the code that fires initially for a trigger
    **********************************************************************************************/

    public virtual void MainEntry(GlUt_TriggerHandlerObj inputParam){        
        throw new NotImplementedException('Error Not Implemented');
    }
            
    /**********************************************************************************************

    @param          GlUt_TriggerHandlerObj inputParam
    @return         void
    @description    This method will fire if a trigger is already running. It has a default
                    implementation that will just run the handler of the respective object
                    if it is not overwitten
    **********************************************************************************************/
    public virtual void InProgressEntry(GlUt_TriggerHandlerObj inputParam){
            
        //By default just call the main entry of the invoking classes controller object 
        String TypeName = GlUt_Constants.PREFIX + inputParam.TriggerObject + GlUt_Constants.HANDLERSUFFIX;
        Type t = Type.forName('',TypeName);
        
        GlUt_TriggerHandlerBase activeFunction = (GlUt_TriggerHandlerBase)t.newInstance();            
        
        //Update the dispatcher active function so that it references the new object
        GlUt_CentralDispatcher.activeFunction = activeFunction;
    
        activeFunction.MainEntry(inputParam);
            
        //Reset the active function so that it points to the current class
        GlUt_CentralDispatcher.activeFunction = this;
    }
}