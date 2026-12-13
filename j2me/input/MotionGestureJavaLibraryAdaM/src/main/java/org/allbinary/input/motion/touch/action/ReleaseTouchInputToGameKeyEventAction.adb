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


with org.allbinary.game.input.GameKey_Package; use org.allbinary.game.input.GameKey_Package;
with org.allbinary.game.input.GameKeyFactory_Package; use org.allbinary.game.input.GameKeyFactory_Package;
with org.allbinary.game.input.PlatformInputMappingFactory_Package; use org.allbinary.game.input.PlatformInputMappingFactory_Package;
with org.allbinary.game.input.event.GameKeyEventFactory_Package; use org.allbinary.game.input.event.GameKeyEventFactory_Package;
with org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent_Package; use org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent_Package;
with org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package; use org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.game.input.CompleteMotionGestureInputEvent_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.input.GameKeyEventSourceInterface_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package;
with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.input.motion.gesture.MotionGestureInput_Package;
with org.allbinary.game.input.mapping.PersistentInputMapping_Package;
with org.allbinary.game.input.GameKeyFactory_Package; pragma Elaborate (org.allbinary.game.input.GameKeyFactory_Package);
with org.allbinary.game.input.PlatformInputMappingFactory_Package; pragma Elaborate (org.allbinary.game.input.PlatformInputMappingFactory_Package);
with org.allbinary.game.input.event.GameKeyEventFactory_Package; pragma Elaborate (org.allbinary.game.input.event.GameKeyEventFactory_Package);
with org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent_Package; pragma Elaborate (org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent_Package);
with org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package; pragma Elaborate (org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction_Package is

   package GameKeyFactory_Package renames Standard.org.allbinary.game.input.GameKeyFactory_Package;
   package PlatformInputMappingFactory_Package renames Standard.org.allbinary.game.input.PlatformInputMappingFactory_Package;
   package GameKeyEventFactory_Package renames Standard.org.allbinary.game.input.event.GameKeyEventFactory_Package;
   package TouchMotionGestureFactory_Package renames Standard.org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   procedure Initialize_Fields (This : in out ReleaseTouchInputToGameKeyEventAction'Class) is
   begin
      null;
      This.NONE := GameKey_Access (GameKeyFactory_Package.getInstance.NONE);
   end Initialize_Fields;


   function getInstance return GameKeyCompleteMotionGestureInputEvent_Access is
   begin
        if (Java_Object_Access (ReleaseTouchInputToGameKeyEventAction_Package.instance)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            ReleaseTouchInputToGameKeyEventAction_Package.instance := Java_Object_Access (ReleaseTouchInputToGameKeyEventAction_Package.Create);
        end if;
        return GameKeyCompleteMotionGestureInputEvent_Access (ReleaseTouchInputToGameKeyEventAction_Package.instance);
   end getInstance;

   procedure Initialize (This : in out ReleaseTouchInputToGameKeyEventAction'Class) is
      commonStrings : CommonStrings_Access;
   begin
        GameKeyCompleteMotionGestureInputEvent_Package.Initialize (This, To_Unbounded_String ("Release Action"), TouchMotionGestureFactory_Package.getInstance.RELEASED, PlatformInputMappingFactory_Package.getInstance.getPersistentInputMappingInstance.getInputMapping);
        Initialize_Fields (This);
        begin
            ReleaseTouchInputToGameKeyEventAction'Class (This).setGameKey (This.NONE);
            ReleaseTouchInputToGameKeyEventAction'Class (This).setGameKeyEvent (GameKeyEventFactory_Package.getInstance.getInstanceForInput (ReleaseTouchInputToGameKeyEventAction_Access'(This'Unchecked_Access), This.NONE));
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            This.logUtil.put (commonStrings.EXCEPTION_Id, ReleaseTouchInputToGameKeyEventAction_Access'(This'Unchecked_Access), commonStrings.CONSTRUCTOR, e);
                end;
        end;
   end Initialize;

   function Create return ReleaseTouchInputToGameKeyEventAction_Access is
      This : constant ReleaseTouchInputToGameKeyEventAction_Access := new ReleaseTouchInputToGameKeyEventAction;
   begin
      ReleaseTouchInputToGameKeyEventAction_Package.Initialize (This.all);
      return This;
   end Create;

   procedure update (This : in out ReleaseTouchInputToGameKeyEventAction) is
   begin
        null;
   end update;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction_Package");
   instance := NullUtil_Package.getInstance.NULL_OBJECT;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.touch.action.ReleaseTouchInputToGameKeyEventAction_Package;


