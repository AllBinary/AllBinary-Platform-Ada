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


with org.allbinary.game.input.PlatformInputMappingFactory_Package; use org.allbinary.game.input.PlatformInputMappingFactory_Package;
with org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent_Package; use org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent_Package;
with org.allbinary.input.gyro.OrientationMotionGestureFactory_Package; use org.allbinary.input.gyro.OrientationMotionGestureFactory_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.game.input.CompleteMotionGestureInputEvent_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.input.GameKey_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package;
with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with org.allbinary.input.motion.gesture.MotionGestureInput_Package;
with org.allbinary.game.input.mapping.PersistentInputMapping_Package;
with org.allbinary.game.input.PlatformInputMappingFactory_Package; pragma Elaborate (org.allbinary.game.input.PlatformInputMappingFactory_Package);
with org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent_Package; pragma Elaborate (org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent_Package);
with org.allbinary.input.gyro.OrientationMotionGestureFactory_Package; pragma Elaborate (org.allbinary.input.gyro.OrientationMotionGestureFactory_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);

package body org.allbinary.input.motion.gyro.action.RollRightOrientationInputToGameKeyEventAction_Package is

   package PlatformInputMappingFactory_Package renames Standard.org.allbinary.game.input.PlatformInputMappingFactory_Package;
   package OrientationMotionGestureFactory_Package renames Standard.org.allbinary.input.gyro.OrientationMotionGestureFactory_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   procedure Initialize_Fields (This : in out RollRightOrientationInputToGameKeyEventAction'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return GameKeyCompleteMotionGestureInputEvent_Access is
   begin
        if (Java_Object_Access (RollRightOrientationInputToGameKeyEventAction_Package.instance)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            RollRightOrientationInputToGameKeyEventAction_Package.instance := Java_Object_Access (RollRightOrientationInputToGameKeyEventAction_Package.Create);
        end if;
        return GameKeyCompleteMotionGestureInputEvent_Access (RollRightOrientationInputToGameKeyEventAction_Package.instance);
   end getInstance;

   procedure Initialize (This : in out RollRightOrientationInputToGameKeyEventAction'Class) is
   begin
        GameKeyCompleteMotionGestureInputEvent_Package.Initialize (This, To_Unbounded_String ("Roll Right Action"), OrientationMotionGestureFactory_Package.getInstance.ROLL_RIGHT, PlatformInputMappingFactory_Package.getInstance.getPersistentInputMappingInstance.getInputMapping);
   end Initialize;

   function Create return RollRightOrientationInputToGameKeyEventAction_Access is
      This : constant RollRightOrientationInputToGameKeyEventAction_Access := new RollRightOrientationInputToGameKeyEventAction;
   begin
      RollRightOrientationInputToGameKeyEventAction_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.gyro.action.RollRightOrientationInputToGameKeyEventAction_Package");
   instance := NullUtil_Package.getInstance.NULL_OBJECT;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.gyro.action.RollRightOrientationInputToGameKeyEventAction_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.gyro.action.RollRightOrientationInputToGameKeyEventAction_Package;


