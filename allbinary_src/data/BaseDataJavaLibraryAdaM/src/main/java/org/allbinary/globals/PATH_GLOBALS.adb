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


with org.allbinary.logic.io.path.AbPathData_Package; use org.allbinary.logic.io.path.AbPathData_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.logic.io.path.AbPathData_Package; pragma Elaborate (org.allbinary.logic.io.path.AbPathData_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.globals.PATH_GLOBALS_Package is

   package AbPathData_Package renames Standard.org.allbinary.logic.io.path.AbPathData_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   procedure Initialize_Fields (This : in out PATH_GLOBALS'Class) is
   begin
      null;
      
      
      
      
      
   end Initialize_Fields;


   function getInstance return PATH_GLOBALS_Access is
   begin
        return PATH_GLOBALS_Package.instance;
   end getInstance;

   procedure Initialize (This : in out PATH_GLOBALS'Class) is
      stringBuffer : StringMaker_Access;
      abPathData : AbPathData_Access;
   begin
      Initialize_Fields (This);
        stringBuffer := StringMaker_Package.Create;
        abPathData := AbPathData_Package.getInstance;
        stringBuffer.append (To_Unbounded_String ("data"));
        stringBuffer.append (abPathData.SEPARATOR);
        This.DATA_PATH := stringBuffer.toString;
        stringBuffer.delete (0, stringBuffer.length);
        stringBuffer.append (This.DATA_PATH);
        stringBuffer.append (CommonStrings_Package.getInstance.INIT);
        stringBuffer.append (abPathData.SEPARATOR);
        This.INIT_PATH := stringBuffer.toString;
        stringBuffer.delete (0, stringBuffer.length);
        stringBuffer.append (This.DATA_PATH);
        stringBuffer.append (To_Unbounded_String ("log"));
        stringBuffer.append (abPathData.SEPARATOR);
        This.LOG_PATH := stringBuffer.toString;
        stringBuffer.delete (0, stringBuffer.length);
        stringBuffer.append (This.DATA_PATH);
        stringBuffer.append (To_Unbounded_String ("backup"));
        stringBuffer.append (abPathData.SEPARATOR);
        This.BACKUP_PATH := stringBuffer.toString;
        stringBuffer.delete (0, stringBuffer.length);
        stringBuffer.append (This.INIT_PATH);
        stringBuffer.append (To_Unbounded_String ("views"));
        stringBuffer.append (abPathData.SEPARATOR);
        This.VIEWS_PATH := stringBuffer.toString;
   end Initialize;

   function Create return PATH_GLOBALS_Access is
      This : constant PATH_GLOBALS_Access := new PATH_GLOBALS;
   begin
      PATH_GLOBALS_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.globals.PATH_GLOBALS_Package");
   instance := PATH_GLOBALS_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.globals.PATH_GLOBALS_Package", Java_Static_Initializer_Error);

end org.allbinary.globals.PATH_GLOBALS_Package;


