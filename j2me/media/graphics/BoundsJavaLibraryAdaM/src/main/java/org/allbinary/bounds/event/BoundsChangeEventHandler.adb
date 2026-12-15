--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
with org.allbinary.bounds.event.BoundsChangeEventListener_Package; use org.allbinary.bounds.event.BoundsChangeEventListener_Package;
with org.allbinary.bounds.event.BoundsChangeEvent_Package; use org.allbinary.bounds.event.BoundsChangeEvent_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.bounds.event.BoundsChangeEvent_Package;
with org.allbinary.bounds.event.BoundsChangeEventListener_Package;
with org.allbinary.graphics.Rectangle_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package; pragma Elaborate (org.allbinary.logic.util.event.handler.BasicEventHandler_Package);

package body org.allbinary.bounds.event.BoundsChangeEventHandler_Package is

   procedure Initialize_Fields (This : in out BoundsChangeEventHandler'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out BoundsChangeEventHandler'Class) is
   begin
      BasicEventHandler_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return BoundsChangeEventHandler_Access is
      This : constant BoundsChangeEventHandler_Access := new BoundsChangeEventHandler;
   begin
      BoundsChangeEventHandler_Package.Initialize (This.all);
      return This;
   end Create;

   function getInstance return BasicEventHandler_Access is
   begin
        return BoundsChangeEventHandler_Package.SINGLETON;
   end getInstance;

   --  throws Exception
   procedure process (This : in out BoundsChangeEventHandler; eventObject_Param : access AllBinaryEventObject_Package.AllBinaryEventObject'Class; eventListenerInterface_Param : access EventListenerInterface_Package.EventListenerInterface'Class) is
      eventObject : constant AllBinaryEventObject_Access := AllBinaryEventObject_Access (eventObject_Param);
      eventListenerInterface : constant EventListenerInterface_Access := EventListenerInterface_Access (eventListenerInterface_Param);
      boundsChangeEventListener : BoundsChangeEventListener_Access;
   begin
        boundsChangeEventListener := BoundsChangeEventListener_Access (eventListenerInterface);
        boundsChangeEventListener.onBoundsChangeEvent (BoundsChangeEvent_Access (eventObject));
   end process;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.bounds.event.BoundsChangeEventHandler_Package");
   SINGLETON := BasicEventHandler_Access (BoundsChangeEventHandler_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.bounds.event.BoundsChangeEventHandler_Package", Java_Static_Initializer_Error);

end org.allbinary.bounds.event.BoundsChangeEventHandler_Package;


