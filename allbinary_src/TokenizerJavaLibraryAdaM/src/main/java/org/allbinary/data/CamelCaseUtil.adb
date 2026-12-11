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


with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringMaker_Package_References;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.logic.string_Id.StringValidationUtil_Package; use org.allbinary.logic.string_Id.StringValidationUtil_Package;
with org.allbinary.logic.string_Id.tokens.Tokenizer_Package; use org.allbinary.logic.string_Id.tokens.Tokenizer_Package;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.string_Id.CommonSeps_Package_References;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.BasicArrayListD_Package; use org.allbinary.util.BasicArrayListD_Package;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.util.BasicArrayListS_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.string_Id.StringValidationUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringValidationUtil_Package);
with org.allbinary.logic.string_Id.tokens.Tokenizer_Package; pragma Elaborate (org.allbinary.logic.string_Id.tokens.Tokenizer_Package);
with org.allbinary.string_Id.CommonSeps_Package; pragma Elaborate (org.allbinary.string_Id.CommonSeps_Package);
with org.allbinary.util.BasicArrayListD_Package; pragma Elaborate (org.allbinary.util.BasicArrayListD_Package);

package body org.allbinary.data.CamelCaseUtil_Package is

   package StringValidationUtil_Package renames Standard.org.allbinary.logic.string_Id.StringValidationUtil_Package;
   package Tokenizer_Package renames Standard.org.allbinary.logic.string_Id.tokens.Tokenizer_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package BasicArrayListD_Package renames Standard.org.allbinary.util.BasicArrayListD_Package;
   subtype StringMaker_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access;
   function "=" (Left, Right : StringMaker_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array;
   function "=" (Left, Right : StringMaker_Access_Array) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access;
   function "=" (Left, Right : StringMaker_Access_Array_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access_Array is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access_Array;
   function "=" (Left, Right : StringMaker_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access_Array_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access_Array_Access;
   function "=" (Left, Right : StringMaker_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype CommonSeps_Access is org.allbinary.string_Id.CommonSeps_Package_References.CommonSeps_Access;
   function "=" (Left, Right : CommonSeps_Access) return Boolean renames org.allbinary.string_Id.CommonSeps_Package_References."=";
   subtype CommonSeps_Access_Array is org.allbinary.string_Id.CommonSeps_Package_References.CommonSeps_Access_Array;
   function "=" (Left, Right : CommonSeps_Access_Array) return Boolean renames org.allbinary.string_Id.CommonSeps_Package_References."=";
   subtype CommonSeps_Access_Array_Access is org.allbinary.string_Id.CommonSeps_Package_References.CommonSeps_Access_Array_Access;
   function "=" (Left, Right : CommonSeps_Access_Array_Access) return Boolean renames org.allbinary.string_Id.CommonSeps_Package_References."=";
   subtype CommonSeps_Access_Array_Access_Array is org.allbinary.string_Id.CommonSeps_Package_References.CommonSeps_Access_Array_Access_Array;
   function "=" (Left, Right : CommonSeps_Access_Array_Access_Array) return Boolean renames org.allbinary.string_Id.CommonSeps_Package_References."=";
   subtype CommonSeps_Access_Array_Access_Array_Access is org.allbinary.string_Id.CommonSeps_Package_References.CommonSeps_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CommonSeps_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.string_Id.CommonSeps_Package_References."=";
   procedure Initialize_Fields (This : in out CamelCaseUtil'Class) is
   begin
      null;
      This.commonSeps := CommonSeps_Package.getInstance;
   end Initialize_Fields;

   procedure Initialize (This : in out CamelCaseUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return CamelCaseUtil_Access is
      This : constant CamelCaseUtil_Access := new CamelCaseUtil;
   begin
      CamelCaseUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return CamelCaseUtil_Access is
   begin
        return CamelCaseUtil_Package.instance;
   end getInstance;

   --  throws Exception
   function getAsCamelCase (This : in out CamelCaseUtil; string_Id : Unbounded_String; stringBuilder_Param : access StringMaker_Package.StringMaker'Class) return Unbounded_String is
      stringBuilder : constant StringMaker_Access := StringMaker_Access (stringBuilder_Param);
      stringValidationUtil : StringValidationUtil_Access;
      list : BasicArrayList_Access;
      tokenizer : Tokenizer_Access;
      size : Integer;
      word : Unbounded_String;
      i : Integer;
   begin
        stringValidationUtil := StringValidationUtil_Package.getInstance;
        stringBuilder.delete (0, stringBuilder.length);
        list := BasicArrayList_Access (BasicArrayListD_Package.Create);
        tokenizer := Tokenizer_Package.Create (This.commonSeps.UNDERSCORE);
        tokenizer.getTokensFromString (string_Id, list);
        size := list.size;
        word := Null_Unbounded_String;
        for i in 0 .. (size) - 1 loop
            word := Java_Unbox (list.get (i));
            word := (if stringValidationUtil.isEmpty (word) then word else StringMaker_Package.Create.appendchar (Ada.Characters.Handling.To_Upper (Element (word, (0) + 1))).append (Translate (Unbounded_Slice (word, (1) + 1, Ada.Strings.Unbounded.Length (word)), Ada.Strings.Maps.Constants.Lower_Case_Map)).toString);
            stringBuilder.append (word);
        end loop;
        return stringBuilder.toString;
   end getAsCamelCase;

   procedure getAsCamelCase (This : in out CamelCaseUtil; string_Id : Unbounded_String; stringBuilder_Param : access StringMaker_Package.StringMaker'Class) is
      Java_Result : constant Unbounded_String := CamelCaseUtil'Class (This).getAsCamelCase (string_Id => string_Id, stringBuilder_Param => stringBuilder_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getAsCamelCase;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.data.CamelCaseUtil_Package");
   instance := CamelCaseUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.data.CamelCaseUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.data.CamelCaseUtil_Package;


