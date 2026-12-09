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


with jsinterop.annotations.JsType_Package; use jsinterop.annotations.JsType_Package;
with jsinterop.annotations.JsMethod_Package; use jsinterop.annotations.JsMethod_Package;
with jsinterop.annotations.JsConstructor_Package; use jsinterop.annotations.JsConstructor_Package;
with jsinterop.annotations.JsProperty_Package; use jsinterop.annotations.JsProperty_Package;

package body org.allbinary.logic.string_Id.StringUtil_Package is

   package JsType_Package renames Standard.jsinterop.annotations.JsType_Package;
   package JsMethod_Package renames Standard.jsinterop.annotations.JsMethod_Package;
   package JsConstructor_Package renames Standard.jsinterop.annotations.JsConstructor_Package;
   package JsProperty_Package renames Standard.jsinterop.annotations.JsProperty_Package;
   procedure Initialize_Fields (This : in out StringUtil'Class) is
   begin
      null;
      This.INIT_STRING := Java_New_String (To_Unbounded_String (""));
      This.NULL_STRING := To_Unbounded_String ("null");
      This.EMPTY_STRING := To_Unbounded_String ("");
      This.ONE_EMPTY_STRING_ARRAY := new Unbounded_String_Array'(0 => This.EMPTY_STRING);
      This.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS := new Unbounded_String_Array_Access_Array'(0 .. (0) - 1 => new Unbounded_String_Array'(0 .. (0) - 1 => Null_Unbounded_String));
      This.stringArray := new Unbounded_String_Array'(0 .. (0) - 1 => Null_Unbounded_String);
   end Initialize_Fields;


   function getInstance return StringUtil_Access is
   begin
        return StringUtil_Package.instance;
   end getInstance;

   procedure Initialize (This : in out StringUtil'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return StringUtil_Access is
      This : constant StringUtil_Access := new StringUtil;
   begin
      StringUtil_Package.Initialize (This.all);
      return This;
   end Create;

   function getNonNull (This : in out StringUtil; string_Id : Unbounded_String) return Unbounded_String is
   begin
        return string_Id;
   end getNonNull;

   function getArrayInstance (This : in out StringUtil) return Unbounded_String_Array_Access is
   begin
        return This.stringArray;
   end getArrayInstance;

   function count (This : in out StringUtil; string_Id : Unbounded_String; aChar : Character) return Integer is
      count : Integer;
      size : Integer;
      index : Integer;
   begin
        count := 0;
        size := Ada.Strings.Unbounded.Length (string_Id);
        for index in 0 .. (size) - 1 loop
            if (Integer (Character'Pos (Element (string_Id, (index) + 1)))) = (Integer (Character'Pos (aChar))) then
                count := count + 1;
            end if;
        end loop;
        return count;
   end count;

   function toString (This : in out StringUtil; anyType_Param : access Java_Object'Class) return Unbounded_String is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        if (anyType) /= (null) then
            return anyType.toString;
        else
            return This.NULL_STRING;
        end if;
   end toString;

   procedure getNonNull (This : in out StringUtil; string_Id : Unbounded_String) is
      Java_Result : constant Unbounded_String := StringUtil'Class (This).getNonNull (string_Id => string_Id);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getNonNull;

   procedure count (This : in out StringUtil; string_Id : Unbounded_String; aChar : Character) is
      Java_Result : constant Integer := StringUtil'Class (This).count (string_Id => string_Id, aChar => aChar);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end count;

   procedure toString (This : in out StringUtil; anyType_Param : access Java_Object'Class) is
      Java_Result : constant Unbounded_String := StringUtil'Class (This).toString (anyType_Param => anyType_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end toString;

   function toString (This : in out StringUtil; Value : Unbounded_String) return Unbounded_String is
   begin
      return StringUtil'Class (This).toString (Java_Box (Value));
   end toString;

   procedure toString (This : in out StringUtil; Value : Unbounded_String) is
      Java_Result : constant Unbounded_String := StringUtil'Class (This).toString (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end toString;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.string_Id.StringUtil_Package");
   instance := StringUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.string_Id.StringUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.string_Id.StringUtil_Package;


