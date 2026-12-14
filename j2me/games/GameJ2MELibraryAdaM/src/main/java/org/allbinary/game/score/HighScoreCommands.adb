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
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with javax.microedition.lcdui.Command_Package; pragma Elaborate (javax.microedition.lcdui.Command_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.game.score.HighScoreCommands_Package is

   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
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
   procedure Initialize_Fields (This : in out HighScoreCommands'Class) is
   begin
      null;
      This.DISPLAY := Command_Package.Create (To_Unbounded_String ("Scores"), StringUtil_Package.getInstance.EMPTY_STRING, Command_Package.SCREEN, 1);
      This.PERSONAL := Command_Package.Create (To_Unbounded_String ("Personal"), StringUtil_Package.getInstance.EMPTY_STRING, Command_Package.SCREEN, 1);
      This.WORLD := Command_Package.Create (To_Unbounded_String ("World"), StringUtil_Package.getInstance.EMPTY_STRING, Command_Package.SCREEN, 1);
   end Initialize_Fields;

   procedure Initialize (This : in out HighScoreCommands'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return HighScoreCommands_Access is
      This : constant HighScoreCommands_Access := new HighScoreCommands;
   begin
      HighScoreCommands_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return HighScoreCommands_Access is
   begin
        return HighScoreCommands_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.score.HighScoreCommands_Package");
   instance := HighScoreCommands_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.score.HighScoreCommands_Package", Java_Static_Initializer_Error);

end org.allbinary.game.score.HighScoreCommands_Package;


