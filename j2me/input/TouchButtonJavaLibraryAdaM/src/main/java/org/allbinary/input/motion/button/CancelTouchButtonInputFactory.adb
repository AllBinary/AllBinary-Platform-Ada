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


with org.allbinary.game.input.InputFactory_Package; use org.allbinary.game.input.InputFactory_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.input.motion.button.TouchButtonInput_Package; use org.allbinary.input.motion.button.TouchButtonInput_Package;
with org.allbinary.input.motion.button.TouchButtonInput_Package_References;
with org.allbinary.input.motion.button.BasicTouchInputFactory_Package; use org.allbinary.input.motion.button.BasicTouchInputFactory_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.input.motion.button.BasicTouchInputFactory_Package;
with javax.microedition.lcdui.Canvas_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.input.GameKey_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.input.motion.button.TouchButtonInput_Package;
with org.allbinary.game.input.InputFactory_Package; pragma Elaborate (org.allbinary.game.input.InputFactory_Package);
with org.allbinary.input.motion.button.BasicTouchInputFactory_Package; pragma Elaborate (org.allbinary.input.motion.button.BasicTouchInputFactory_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);

package body org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package is

   package InputFactory_Package renames Standard.org.allbinary.game.input.InputFactory_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   subtype TouchButtonInput_Access is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access;
   function "=" (Left, Right : TouchButtonInput_Access) return Boolean renames org.allbinary.input.motion.button.TouchButtonInput_Package_References."=";
   subtype TouchButtonInput_Access_Array is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access_Array;
   function "=" (Left, Right : TouchButtonInput_Access_Array) return Boolean renames org.allbinary.input.motion.button.TouchButtonInput_Package_References."=";
   subtype TouchButtonInput_Access_Array_Access is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access_Array_Access;
   function "=" (Left, Right : TouchButtonInput_Access_Array_Access) return Boolean renames org.allbinary.input.motion.button.TouchButtonInput_Package_References."=";
   subtype TouchButtonInput_Access_Array_Access_Array is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access_Array_Access_Array;
   function "=" (Left, Right : TouchButtonInput_Access_Array_Access_Array) return Boolean renames org.allbinary.input.motion.button.TouchButtonInput_Package_References."=";
   subtype TouchButtonInput_Access_Array_Access_Array_Access is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TouchButtonInput_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.input.motion.button.TouchButtonInput_Package_References."=";
   procedure Initialize_Fields (This : in out CancelTouchButtonInputFactory'Class) is
   begin
      null;
      This.cancelInputArray := new TouchButtonInput_Access_Array'(0 .. (InputFactory_Package.getInstance.MAX) - 1 => null);
   end Initialize_Fields;


   function getInstance return CancelTouchButtonInputFactory_Access is
   begin
        if (Java_Object_Access (CancelTouchButtonInputFactory_Package.instance)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            CancelTouchButtonInputFactory_Package.instance := Java_Object_Access (CancelTouchButtonInputFactory_Package.Create);
        end if;
        return CancelTouchButtonInputFactory_Access (CancelTouchButtonInputFactory_Package.instance);
   end getInstance;

   procedure Initialize (This : in out CancelTouchButtonInputFactory'Class) is
      basicTouchInputFactory : BasicTouchInputFactory_Access;
      index : Integer;
   begin
      Initialize_Fields (This);
        basicTouchInputFactory := BasicTouchInputFactory_Package.getInstance;
        for index in reverse 0 .. (This.cancelInputArray'Length) - (1) loop
            This.cancelInputArray (index) := TouchButtonInput_Access (basicTouchInputFactory.NONE);
        end loop;
        This.cancelInputArray (basicTouchInputFactory.UP.getSourceId) := TouchButtonInput_Access (basicTouchInputFactory.DOWN);
        This.cancelInputArray (basicTouchInputFactory.DOWN.getSourceId) := TouchButtonInput_Access (basicTouchInputFactory.UP);
        This.cancelInputArray (basicTouchInputFactory.LEFT.getSourceId) := TouchButtonInput_Access (basicTouchInputFactory.RIGHT);
        This.cancelInputArray (basicTouchInputFactory.RIGHT.getSourceId) := TouchButtonInput_Access (basicTouchInputFactory.LEFT);
   end Initialize;

   function Create return CancelTouchButtonInputFactory_Access is
      This : constant CancelTouchButtonInputFactory_Access := new CancelTouchButtonInputFactory;
   begin
      CancelTouchButtonInputFactory_Package.Initialize (This.all);
      return This;
   end Create;

   function getCancel (This : in out CancelTouchButtonInputFactory; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) return TouchButtonInput_Access is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
   begin
        return This.cancelInputArray (touchButtonInput.getSourceId);
   end getCancel;

   procedure getCancel (This : in out CancelTouchButtonInputFactory; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      Java_Result : constant TouchButtonInput_Access := CancelTouchButtonInputFactory'Class (This).getCancel (touchButtonInput_Param => touchButtonInput_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getCancel;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package");
   instance := NullUtil_Package.getInstance.NULL_OBJECT;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package;


