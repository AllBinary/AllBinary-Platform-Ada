-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
--  Generated Code Do Not Modify


with org.allbinary.logic.util.event.AllBinaryEventObject_Package; use org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.logic.util.event.EventListenerInterface_Package; use org.allbinary.logic.util.event.EventListenerInterface_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package; use org.allbinary.logic.util.event.handler.BasicEventHandler_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEventListener_Package; use org.allbinary.graphics.displayable.event.DisplayChangeEventListener_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEvent_Package; use org.allbinary.graphics.displayable.event.DisplayChangeEvent_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEvent_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEventListener_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package; pragma Elaborate (org.allbinary.logic.util.event.handler.BasicEventHandler_Package);

package body org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler_Package is

   procedure Initialize_Fields (This : in out LastDisplayChangeEventHandler'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return LastDisplayChangeEventHandler_Access is
   begin
        return LastDisplayChangeEventHandler_Package.SINGLETON;
   end getInstance;

   procedure Initialize (This : in out LastDisplayChangeEventHandler'Class) is
   begin
      BasicEventHandler_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return LastDisplayChangeEventHandler_Access is
      This : constant LastDisplayChangeEventHandler_Access := new LastDisplayChangeEventHandler;
   begin
      LastDisplayChangeEventHandler_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure process (This : in out LastDisplayChangeEventHandler; eventObject_Param : access AllBinaryEventObject_Package.AllBinaryEventObject'Class; eventListenerInterface_Param : access EventListenerInterface_Package.EventListenerInterface'Class) is
      eventObject : constant AllBinaryEventObject_Access := AllBinaryEventObject_Access (eventObject_Param);
      eventListenerInterface : constant EventListenerInterface_Access := EventListenerInterface_Access (eventListenerInterface_Param);
      displayChangeEventListener : DisplayChangeEventListener_Access;
   begin
        displayChangeEventListener := (DisplayChangeEventListener_Access (eventListenerInterface));
        displayChangeEventListener.onDisplayChangeEvent (DisplayChangeEvent_Access (eventObject));
   end process;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler_Package");
   SINGLETON := LastDisplayChangeEventHandler_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler_Package;


