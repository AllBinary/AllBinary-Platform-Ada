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


with javax.microedition.lcdui.CommandListener_Package; use javax.microedition.lcdui.CommandListener_Package;
with javax.microedition.lcdui.CommandListener_Package_References;

package body org.allbinary.logic.system.security.licensing.LicenseUtil_Package is

   subtype CommandListener_Access is Standard.javax.microedition.lcdui.CommandListener_Package_References.CommandListener_Access;
   function "=" (Left, Right : CommandListener_Access) return Boolean renames Standard.javax.microedition.lcdui.CommandListener_Package_References."=";
   subtype CommandListener_Access_Array is Standard.javax.microedition.lcdui.CommandListener_Package_References.CommandListener_Access_Array;
   function "=" (Left, Right : CommandListener_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.CommandListener_Package_References."=";
   subtype CommandListener_Access_Array_Access is Standard.javax.microedition.lcdui.CommandListener_Package_References.CommandListener_Access_Array_Access;
   function "=" (Left, Right : CommandListener_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.CommandListener_Package_References."=";
   subtype CommandListener_Access_Array_Access_Array is Standard.javax.microedition.lcdui.CommandListener_Package_References.CommandListener_Access_Array_Access_Array;
   function "=" (Left, Right : CommandListener_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.CommandListener_Package_References."=";
   subtype CommandListener_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.CommandListener_Package_References.CommandListener_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CommandListener_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.CommandListener_Package_References."=";
   procedure Initialize_Fields (This : in out LicenseUtil'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out LicenseUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return LicenseUtil_Access is
      This : constant LicenseUtil_Access := new LicenseUtil;
   begin
      LicenseUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return LicenseUtil_Access is
   begin
        return LicenseUtil_Package.instance;
   end getInstance;

   procedure init (This : in out LicenseUtil) is
   begin
        null;
   end init;

   function isRunning (This : in out LicenseUtil) return Boolean is
   begin
        return False;
   end isRunning;

   procedure setRunning (This : in out LicenseUtil; running : Boolean) is
   begin
        null;
   end setRunning;

   function shouldWait (This : in out LicenseUtil; commandListener_Param : access CommandListener_Package.CommandListener'Class) return Boolean is
      commandListener : constant CommandListener_Access := CommandListener_Access (commandListener_Param);
   begin
        return LicenseUtil'Class (This).isRunning;
   end shouldWait;

   procedure shouldWait (This : in out LicenseUtil; commandListener_Param : access CommandListener_Package.CommandListener'Class) is
      Java_Result : constant Boolean := LicenseUtil'Class (This).shouldWait (commandListener_Param => commandListener_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end shouldWait;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.system.security.licensing.LicenseUtil_Package");
   instance := LicenseUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.system.security.licensing.LicenseUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.system.security.licensing.LicenseUtil_Package;


