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


with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.util.BasicArrayListD_Package; use org.allbinary.util.BasicArrayListD_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.BasicArrayListS_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.game.input.event.DownGameKeyEventListenerInterface_Package;
with org.allbinary.logic.util.event.EventListenerInterface_Package;
with org.allbinary.game.input.GameInput_Package;
with org.allbinary.game.input.GameInputStrings_Package;
with org.allbinary.game.input.event.GameKeyEventListenerInterface_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.game.input.event.PressGameKeyEventListenerInterface_Package;
with org.allbinary.game.input.event.UpGameKeyEventListenerInterface_Package;
with org.allbinary.game.input.PlayerGameInput_Package; pragma Elaborate (org.allbinary.game.input.PlayerGameInput_Package);
with org.allbinary.util.BasicArrayListD_Package; pragma Elaborate (org.allbinary.util.BasicArrayListD_Package);

package body org.allbinary.game.input.NoPlayerGameInput_Package is

   package BasicArrayListD_Package renames Standard.org.allbinary.util.BasicArrayListD_Package;
   procedure Initialize_Fields (This : in out NoPlayerGameInput'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return NoPlayerGameInput_Access is
   begin
        return NoPlayerGameInput_Package.SINGLETON;
   end getInstance;

   procedure Initialize (This : in out NoPlayerGameInput'Class) is
   begin
        PlayerGameInput_Package.Initialize (This, BasicArrayListD_Package.Create, BasicArrayListD_Package.Create, -(1));
   end Initialize;

   function Create return NoPlayerGameInput_Access is
      This : constant NoPlayerGameInput_Access := new NoPlayerGameInput;
   begin
      NoPlayerGameInput_Package.Initialize (This.all);
      return This;
   end Create;

   procedure onDownGameKeyEvent (This : in out NoPlayerGameInput; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class) is
      gameKeyEvent : constant GameKeyEvent_Access := GameKeyEvent_Access (gameKeyEvent_Param);
   begin
        null;
   end onDownGameKeyEvent;

   procedure onUpGameKeyEvent (This : in out NoPlayerGameInput; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class) is
      gameKeyEvent : constant GameKeyEvent_Access := GameKeyEvent_Access (gameKeyEvent_Param);
   begin
        null;
   end onUpGameKeyEvent;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.input.NoPlayerGameInput_Package");
   SINGLETON := NoPlayerGameInput_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.input.NoPlayerGameInput_Package", Java_Static_Initializer_Error);

end org.allbinary.game.input.NoPlayerGameInput_Package;


