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


with org.allbinary.game.GameAdState_Package; use org.allbinary.game.GameAdState_Package;
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package; use org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
with org.allbinary.business.advertisement.GameAdStateFactory_Package; use org.allbinary.business.advertisement.GameAdStateFactory_Package;
with org.allbinary.business.advertisement.AdConfiguration_Package;
with org.allbinary.business.advertisement.Advertisements_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.business.advertisement.GameAdStateBase_Package;
with org.allbinary.business.advertisement.GameAdStateFactory_Package;
with org.allbinary.business.advertisement.GameAdStateFactoryInterface_Package;
with org.allbinary.logic.system.SoftwareInformation_Package;
with org.allbinary.input.event.VirtualKeyboardEvent_Package;
with org.allbinary.input.event.VirtualKeyboardEventListenerInterface_Package;
with org.allbinary.business.advertisement.GameAdStateFactory_Package; pragma Elaborate (org.allbinary.business.advertisement.GameAdStateFactory_Package);
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package; pragma Elaborate (org.allbinary.graphics.displayable.DisplayInfoSingleton_Package);

package body org.allbinary.business.advertisement.BottomLimiter_Package is

   package GameAdState_Package renames Standard.org.allbinary.game.GameAdState_Package;
   package DisplayInfoSingleton_Package renames Standard.org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
   procedure Initialize_Fields (This : in out BottomLimiter'Class) is
   begin
      null;
      This.bottom := 0;
      This.deltaY := 0;
      This.lower := 0;
      This.higher := 0;
   end Initialize_Fields;


   function getInstance return BottomLimiter_Access is
   begin
        return BottomLimiter_Package.instance;
   end getInstance;

   procedure Initialize (This : in out BottomLimiter'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return BottomLimiter_Access is
      This : constant BottomLimiter_Access := new BottomLimiter;
   begin
      BottomLimiter_Package.Initialize (This.all);
      return This;
   end Create;

   procedure init (This : in out BottomLimiter; lower : Integer; higher : Integer) is
   begin
        This.lower := lower;
        This.higher := higher;
   end init;

   procedure update (This : in out BottomLimiter) is
      displayInfo : DisplayInfoSingleton_Access;
      gameAdState : GameAdState_Access;
   begin
        displayInfo := DisplayInfoSingleton_Package.getInstance;
        gameAdState := GameAdStateFactory_Package.getInstance.getCurrentInstance;
        if gameAdState.isShowingAt then
            This.deltaY := This.higher;
        else
            This.deltaY := This.lower;
        end if;
        This.bottom := (displayInfo.getLastHeight) - (This.deltaY);
   end update;

   function getDeltaY (This : in out BottomLimiter) return Integer is
   begin
        return This.deltaY;
   end getDeltaY;

   function getBottom (This : in out BottomLimiter) return Integer is
   begin
        return This.bottom;
   end getBottom;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.business.advertisement.BottomLimiter_Package");
   instance := BottomLimiter_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.business.advertisement.BottomLimiter_Package", Java_Static_Initializer_Error);

end org.allbinary.business.advertisement.BottomLimiter_Package;


