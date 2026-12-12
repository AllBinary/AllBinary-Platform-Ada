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


with org.allbinary.graphics.GPoint_Package; use org.allbinary.graphics.GPoint_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.input.motion.button.TouchButtonInput_Package; use org.allbinary.input.motion.button.TouchButtonInput_Package;
with org.allbinary.input.motion.button.TouchButtonInput_Package_References;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.input.motion.button.TouchButtonInput_Package;
with org.allbinary.graphics.GPoint_Package; pragma Elaborate (org.allbinary.graphics.GPoint_Package);
with org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton_Package; pragma Elaborate (org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.string_Id.CommonSeps_Package; pragma Elaborate (org.allbinary.string_Id.CommonSeps_Package);

package body org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug_Package is

   package GPoint_Package renames Standard.org.allbinary.graphics.GPoint_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package CommonSeps_Package renames Standard.org.allbinary.string_Id.CommonSeps_Package;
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
   procedure Initialize_Fields (This : in out CurrentlyPressedTouchButtonSingletonDebug'Class) is
   begin
      null;
      This.string_Id := StringUtil_Package.getInstance.EMPTY_STRING;
      This.listString := StringUtil_Package.getInstance.EMPTY_STRING;
      This.appendText := StringUtil_Package.getInstance.EMPTY_STRING;
      This.PRESSED_AND_FIRED := To_Unbounded_String ("pressed & fired");
      This.PRESSED_AND_NOT_FIRED := To_Unbounded_String ("pressed in button but not fired");
      This.ASSOCIATED_RELEASED_AND_FIRED := To_Unbounded_String ("assoc. rel & fired");
      This.RELEASED_AND_FIRED := To_Unbounded_String ("rel & fired 1");
      This.RELEASED_AND_FIRED_2 := To_Unbounded_String ("rel & fired 2");
      This.RELEASED_AND_NOT_FIRED := To_Unbounded_String ("rel & not fired");
   end Initialize_Fields;

   procedure Initialize (This : in out CurrentlyPressedTouchButtonSingletonDebug'Class) is
   begin
      CurrentlyPressedTouchButtonSingleton_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return CurrentlyPressedTouchButtonSingletonDebug_Access is
      This : constant CurrentlyPressedTouchButtonSingletonDebug_Access := new CurrentlyPressedTouchButtonSingletonDebug;
   begin
      CurrentlyPressedTouchButtonSingletonDebug_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return CurrentlyPressedTouchButtonSingleton_Access is
   begin
        return CurrentlyPressedTouchButtonSingleton_Access (CurrentlyPressedTouchButtonSingletonDebug_Package.instanceC);
   end getInstance;

   procedure appendTouchButtonInput (This : in out CurrentlyPressedTouchButtonSingletonDebug; append : Unbounded_String; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
      stringBuffer : StringMaker_Access;
   begin
        stringBuffer := StringMaker_Package.Create;
        stringBuffer.append (touchButtonInput.toString);
        stringBuffer.append (CommonSeps_Package.getInstance.SPACE);
        stringBuffer.append (append);
        This.appendText := stringBuffer.toString;
        This.string_Id := StringMaker_Package.Create.append (This.listString).append (This.appendText).toString;
   end appendTouchButtonInput;

   procedure append (This : in out CurrentlyPressedTouchButtonSingletonDebug; append : Unbounded_String) is
   begin
        This.appendText := StringMaker_Package.Create.append (This.appendText).append (append).toString;
        This.string_Id := StringMaker_Package.Create.append (This.listString).append (This.appendText).toString;
   end append;

   procedure clearLog (This : in out CurrentlyPressedTouchButtonSingletonDebug; x : Integer; y : Integer) is
   begin
        This.appendText := StringMaker_Package.Create.append (GPoint_Package.toStringStatic (x, y, 0)).append (CommonSeps_Package.getInstance.SPACE).toString;
        This.string_Id := StringMaker_Package.Create.append (This.listString).append (This.appendText).toString;
   end clearLog;

   procedure releaseAndNotFired (This : in out CurrentlyPressedTouchButtonSingletonDebug) is
   begin
        CurrentlyPressedTouchButtonSingletonDebug'Class (This).append (This.RELEASED_AND_NOT_FIRED);
   end releaseAndNotFired;

   procedure releaseAndFired (This : in out CurrentlyPressedTouchButtonSingletonDebug; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
   begin
        CurrentlyPressedTouchButtonSingletonDebug'Class (This).appendTouchButtonInput (This.RELEASED_AND_FIRED, touchButtonInput);
   end releaseAndFired;

   procedure releaseAndFired2 (This : in out CurrentlyPressedTouchButtonSingletonDebug; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
   begin
        CurrentlyPressedTouchButtonSingletonDebug'Class (This).appendTouchButtonInput (This.RELEASED_AND_FIRED_2, touchButtonInput);
   end releaseAndFired2;

   procedure releaseAndFiredAssociated (This : in out CurrentlyPressedTouchButtonSingletonDebug; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
   begin
        CurrentlyPressedTouchButtonSingletonDebug'Class (This).appendTouchButtonInput (This.ASSOCIATED_RELEASED_AND_FIRED, touchButtonInput);
   end releaseAndFiredAssociated;

   procedure pressedAndFired (This : in out CurrentlyPressedTouchButtonSingletonDebug; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
   begin
        CurrentlyPressedTouchButtonSingletonDebug'Class (This).appendTouchButtonInput (This.PRESSED_AND_FIRED, touchButtonInput);
   end pressedAndFired;

   procedure pressedAndNotFired (This : in out CurrentlyPressedTouchButtonSingletonDebug; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
   begin
        CurrentlyPressedTouchButtonSingletonDebug'Class (This).appendTouchButtonInput (This.PRESSED_AND_NOT_FIRED, touchButtonInput);
   end pressedAndNotFired;

   function removeAt (This : in out CurrentlyPressedTouchButtonSingletonDebug; index : Integer) return TouchButtonInput_Access is
      touchButtonInput : TouchButtonInput_Access;
   begin
        touchButtonInput := CurrentlyPressedTouchButtonSingleton_Package.CurrentlyPressedTouchButtonSingleton (This).removeAt (index);
        This.listString := This.list.toString;
        This.string_Id := StringMaker_Package.Create.append (This.listString).append (This.appendText).toString;
        return touchButtonInput;
   end removeAt;

   function remove (This : in out CurrentlyPressedTouchButtonSingletonDebug; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) return Boolean is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
      isRemoved : Boolean;
   begin
        isRemoved := CurrentlyPressedTouchButtonSingleton_Package.CurrentlyPressedTouchButtonSingleton (This).remove (touchButtonInput);
        This.listString := This.list.toString;
        This.string_Id := StringMaker_Package.Create.append (This.listString).append (This.appendText).toString;
        return isRemoved;
   end remove;

   procedure add (This : in out CurrentlyPressedTouchButtonSingletonDebug; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      touchButtonInput : constant TouchButtonInput_Access := TouchButtonInput_Access (touchButtonInput_Param);
   begin
        CurrentlyPressedTouchButtonSingleton_Package.CurrentlyPressedTouchButtonSingleton (This).add (touchButtonInput);
        This.listString := This.list.toString;
        This.string_Id := StringMaker_Package.Create.append (This.listString).append (This.appendText).toString;
   end add;

   function toString (This : in out CurrentlyPressedTouchButtonSingletonDebug) return Unbounded_String is
   begin
        return This.string_Id;
   end toString;

   procedure removeAt (This : in out CurrentlyPressedTouchButtonSingletonDebug; index : Integer) is
      Java_Result : constant TouchButtonInput_Access := CurrentlyPressedTouchButtonSingletonDebug'Class (This).removeAt (index => index);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end removeAt;

   procedure remove (This : in out CurrentlyPressedTouchButtonSingletonDebug; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class) is
      Java_Result : constant Boolean := CurrentlyPressedTouchButtonSingletonDebug'Class (This).remove (touchButtonInput_Param => touchButtonInput_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end remove;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug_Package");
   instanceC := CurrentlyPressedTouchButtonSingletonDebug_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug_Package;


