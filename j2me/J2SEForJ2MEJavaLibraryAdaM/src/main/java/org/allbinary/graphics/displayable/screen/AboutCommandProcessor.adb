--
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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


with javax.microedition.lcdui.Canvas_Package; use javax.microedition.lcdui.Canvas_Package;
with javax.microedition.lcdui.Canvas_Package_References;
with javax.microedition.lcdui.Command_Package; use javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.Command_Package_References;
with javax.microedition.lcdui.CommandListener_Package; use javax.microedition.lcdui.CommandListener_Package;
with javax.microedition.lcdui.CommandListener_Package_References;
with javax.microedition.lcdui.Displayable_Package;

package body org.allbinary.graphics.displayable.screen.AboutCommandProcessor_Package is

   subtype Canvas_Access is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access;
   function "=" (Left, Right : Canvas_Access) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
   subtype Canvas_Access_Array is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access_Array;
   function "=" (Left, Right : Canvas_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
   subtype Canvas_Access_Array_Access is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access_Array_Access;
   function "=" (Left, Right : Canvas_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
   subtype Canvas_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access_Array_Access_Array;
   function "=" (Left, Right : Canvas_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
   subtype Canvas_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Canvas_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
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
   procedure Initialize_Fields (This : in out AboutCommandProcessor'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out AboutCommandProcessor'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return AboutCommandProcessor_Access is
      This : constant AboutCommandProcessor_Access := new AboutCommandProcessor;
   begin
      AboutCommandProcessor_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return AboutCommandProcessor_Access is
   begin
        return AboutCommandProcessor_Package.instance;
   end getInstance;

   procedure process (This : in out AboutCommandProcessor; midletCommandListener_Param : access CommandListener_Package.CommandListener'Class; command_Param : access Command_Package.Command'Class; canvas_Param : access Canvas_Package.Canvas'Class) is
      midletCommandListener : constant CommandListener_Access := CommandListener_Access (midletCommandListener_Param);
      command : constant Command_Access := Command_Access (command_Param);
      canvas : constant Canvas_Access := Canvas_Access (canvas_Param);
   begin
        midletCommandListener.commandAction (command, canvas);
   end process;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.displayable.screen.AboutCommandProcessor_Package");
   instance := AboutCommandProcessor_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.displayable.screen.AboutCommandProcessor_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.displayable.screen.AboutCommandProcessor_Package;


