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
with org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package; use org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package;
with org.allbinary.game.input.mapping.event.InputMappingEvent_Package; use org.allbinary.game.input.mapping.event.InputMappingEvent_Package;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.util.BasicArrayList_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.input.GameKey_Package;
with org.allbinary.game.input.GameKeyFactory_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.event.InputMappingEvent_Package;
with org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package;
with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package; pragma Elaborate (org.allbinary.logic.util.event.handler.BasicEventHandler_Package);

package body org.allbinary.game.input.mapping.event.InputMappingEventHandler_Package is

   procedure Initialize_Fields (This : in out InputMappingEventHandler'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out InputMappingEventHandler'Class) is
   begin
      BasicEventHandler_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return InputMappingEventHandler_Access is
      This : constant InputMappingEventHandler_Access := new InputMappingEventHandler;
   begin
      InputMappingEventHandler_Package.Initialize (This.all);
      return This;
   end Create;

   function getInstance return InputMappingEventHandler_Access is
   begin
        return InputMappingEventHandler_Package.gameKeyEventHandler;
   end getInstance;

   --  throws Exception
   procedure process (This : in out InputMappingEventHandler; eventObject_Param : access AllBinaryEventObject_Package.AllBinaryEventObject'Class; eventListenerInterface_Param : access EventListenerInterface_Package.EventListenerInterface'Class) is
      eventObject : constant AllBinaryEventObject_Access := AllBinaryEventObject_Access (eventObject_Param);
      eventListenerInterface : constant EventListenerInterface_Access := EventListenerInterface_Access (eventListenerInterface_Param);
      inputMappingEventListenerInterface : InputMappingEventListenerInterface_Access;
   begin
        inputMappingEventListenerInterface := InputMappingEventListenerInterface_Access (eventListenerInterface);
        inputMappingEventListenerInterface.onInputMappingEvent (InputMappingEvent_Access (eventObject));
   end process;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.input.mapping.event.InputMappingEventHandler_Package");
   gameKeyEventHandler := InputMappingEventHandler_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.input.mapping.event.InputMappingEventHandler_Package", Java_Static_Initializer_Error);

end org.allbinary.game.input.mapping.event.InputMappingEventHandler_Package;


