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


with org.allbinary.logic.StdUtil_Package; use org.allbinary.logic.StdUtil_Package;
with org.allbinary.logic.java.bool.BooleanFactory_Package; use org.allbinary.logic.java.bool.BooleanFactory_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.BasicArrayListUtil_Package; use org.allbinary.util.BasicArrayListUtil_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.logic.StdUtil_Package; pragma Elaborate (org.allbinary.logic.StdUtil_Package);
with org.allbinary.logic.java.bool.BooleanFactory_Package; pragma Elaborate (org.allbinary.logic.java.bool.BooleanFactory_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.util.BasicArrayListUtil_Package; pragma Elaborate (org.allbinary.util.BasicArrayListUtil_Package);

package body org.allbinary.logic.control.validate.ValidatorBase_Package is

   package StdUtil_Package renames Standard.org.allbinary.logic.StdUtil_Package;
   package BooleanFactory_Package renames Standard.org.allbinary.logic.java.bool.BooleanFactory_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package BasicArrayListUtil_Package renames Standard.org.allbinary.util.BasicArrayListUtil_Package;
   procedure Initialize_Fields (This : in out ValidatorBase'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return ValidatorBase_Access is
   begin
        return ValidatorBase_Package.instance;
   end getInstance;

   procedure Initialize (This : in out ValidatorBase'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return ValidatorBase_Access is
      This : constant ValidatorBase_Access := new ValidatorBase;
   begin
      ValidatorBase_Package.Initialize (This.all);
      return This;
   end Create;

   function isValid (This : in out ValidatorBase) return Boolean is
   begin
        return BooleanFactory_Package.getInstance.TRUE;
   end isValid;

   function validationInfo (This : in out ValidatorBase) return Unbounded_String is
   begin
        return StringUtil_Package.getInstance.EMPTY_STRING;
   end validationInfo;

   function toHashtable (This : in out ValidatorBase) return ABHashtable_Access is
   begin
        return ABHashtable_Access (StdUtil_Package.getInstance.NULL_TABLE);
   end toHashtable;

   function toList (This : in out ValidatorBase) return BasicArrayList_Access is
   begin
        return BasicArrayListUtil_Package.getInstance.getImmutableInstance;
   end toList;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.control.validate.ValidatorBase_Package");
   instance := ValidatorBase_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.control.validate.ValidatorBase_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.control.validate.ValidatorBase_Package;


