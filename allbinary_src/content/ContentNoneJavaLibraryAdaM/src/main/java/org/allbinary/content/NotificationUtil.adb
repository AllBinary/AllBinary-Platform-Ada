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


with javax.microedition.lcdui.Command_Package; use javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.Command_Package_References;

package body org.allbinary.content.NotificationUtil_Package is

   subtype Command_Access is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access;
   function "=" (Left, Right : Command_Access) return Boolean renames Standard.javax.microedition.lcdui.Command_Package_References."=";
   subtype Command_Access_Array is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access_Array;
   function "=" (Left, Right : Command_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Command_Package_References."=";
   subtype Command_Access_Array_Access is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access_Array_Access;
   function "=" (Left, Right : Command_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Command_Package_References."=";
   subtype Command_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access_Array_Access_Array;
   function "=" (Left, Right : Command_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Command_Package_References."=";
   subtype Command_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Command_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Command_Package_References."=";
   procedure Initialize_Fields (This : in out NotificationUtil'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NotificationUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NotificationUtil_Access is
      This : constant NotificationUtil_Access := new NotificationUtil;
   begin
      NotificationUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return NotificationUtil_Access is
   begin
        return NotificationUtil_Package.SINGLETON;
   end getInstance;

   procedure notify (This : in out NotificationUtil; command_Param : access Command_Package.Command'Class; resource : Unbounded_String; message : Unbounded_String) is
      command : constant Command_Access := Command_Access (command_Param);
   begin
        null;
   end notify;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.content.NotificationUtil_Package");
   SINGLETON := NotificationUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.content.NotificationUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.content.NotificationUtil_Package;


