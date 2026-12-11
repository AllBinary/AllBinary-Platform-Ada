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

with AllBinary_Java;
limited with org.allbinary.game.commands.GameCommandsFactory_Package;
package org.allbinary.game.commands.GameCommandsFactory_Package_References is
   type GameCommandsFactory_Access is access all org.allbinary.game.commands.GameCommandsFactory_Package.GameCommandsFactory'Class;
   type GameCommandsFactory_Access_Array is array (Natural range <>) of GameCommandsFactory_Access;
   type GameCommandsFactory_Access_Array_Access is access all GameCommandsFactory_Access_Array;
   type GameCommandsFactory_Access_Array_Access_Array is array (Natural range <>) of GameCommandsFactory_Access_Array_Access;
   type GameCommandsFactory_Access_Array_Access_Array_Access is access all GameCommandsFactory_Access_Array_Access_Array;
   type GameCommandsFactory_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : GameCommandsFactory_Access_Array_Access;
   end record;
   function Java_Box (Value : GameCommandsFactory_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new GameCommandsFactory_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_GameCommandsFactory_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return GameCommandsFactory_Access_Array_Access is (if Value /= null and then Value.all in GameCommandsFactory_Access_Array_Object'Class then GameCommandsFactory_Access_Array_Object'Class (Value.all).Value else null);
   type GameCommandsFactory_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : GameCommandsFactory_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : GameCommandsFactory_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new GameCommandsFactory_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_GameCommandsFactory_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return GameCommandsFactory_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in GameCommandsFactory_Access_Array_Access_Array_Object'Class then GameCommandsFactory_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.commands.GameCommandsFactory_Package_References;

with org.allbinary.game.commands.GameCommandsFactory_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
limited with javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.Command_Package_References;

package org.allbinary.game.commands.GameCommandsFactory_Package is

   package Command_Package renames Standard.javax.microedition.lcdui.Command_Package;
   package Reference_Types is
   subtype Command_Access is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access;
   use type Command_Access;
   subtype Command_Access_Array is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access_Array;
   use type Command_Access_Array;
   subtype Command_Access_Array_Access is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access_Array_Access;
   use type Command_Access_Array_Access;
   subtype Command_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access_Array_Access_Array;
   use type Command_Access_Array_Access_Array;
   subtype Command_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Command_Package_References.Command_Access_Array_Access_Array_Access;
   use type Command_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype GameCommandsFactory_Access is org.allbinary.game.commands.GameCommandsFactory_Package_References.GameCommandsFactory_Access;
   function "=" (Left, Right : GameCommandsFactory_Access) return Boolean renames org.allbinary.game.commands.GameCommandsFactory_Package_References."=";
   subtype GameCommandsFactory_Access_Array is org.allbinary.game.commands.GameCommandsFactory_Package_References.GameCommandsFactory_Access_Array;
   function "=" (Left, Right : GameCommandsFactory_Access_Array) return Boolean renames org.allbinary.game.commands.GameCommandsFactory_Package_References."=";
   subtype GameCommandsFactory_Access_Array_Access is org.allbinary.game.commands.GameCommandsFactory_Package_References.GameCommandsFactory_Access_Array_Access;
   function "=" (Left, Right : GameCommandsFactory_Access_Array_Access) return Boolean renames org.allbinary.game.commands.GameCommandsFactory_Package_References."=";
   function Java_Box (Value : GameCommandsFactory_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.commands.GameCommandsFactory_Package_References.Java_Box;
   function Java_Unbox_GameCommandsFactory_Access_Array (Value : access Java_Object'Class) return GameCommandsFactory_Access_Array_Access renames org.allbinary.game.commands.GameCommandsFactory_Package_References.Java_Unbox_GameCommandsFactory_Access_Array;
   subtype GameCommandsFactory_Access_Array_Access_Array is org.allbinary.game.commands.GameCommandsFactory_Package_References.GameCommandsFactory_Access_Array_Access_Array;
   function "=" (Left, Right : GameCommandsFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.game.commands.GameCommandsFactory_Package_References."=";
   subtype GameCommandsFactory_Access_Array_Access_Array_Access is org.allbinary.game.commands.GameCommandsFactory_Package_References.GameCommandsFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GameCommandsFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.commands.GameCommandsFactory_Package_References."=";
   function Java_Box (Value : GameCommandsFactory_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.commands.GameCommandsFactory_Package_References.Java_Box;
   function Java_Unbox_GameCommandsFactory_Access_Array_Access_Array (Value : access Java_Object'Class) return GameCommandsFactory_Access_Array_Access_Array_Access renames org.allbinary.game.commands.GameCommandsFactory_Package_References.Java_Unbox_GameCommandsFactory_Access_Array_Access_Array;

   type GameCommandsFactory is new Java_Object with record
      TOGGLE_FULLSCREEN : Command_Access;
      TOGGLE_KEYBOARD : Command_Access;
      SET_MENU_DISPLAYABLE : Command_Access;
      APPLICATION_UPDATE : Command_Access;
      DISPLAY_ABOUT : Command_Access;
      OPEN_WEB_URL : Command_Access;
      CLOSE_OPTIONS : Command_Access;
      DISPLAY_OPTIONS : Command_Access;
      START_TRACE : Command_Access;
      STOP_TRACE : Command_Access;
      DEFAULT_OPTIONS : Command_Access;
      SHOW_GAME_CANVAS : Command_Access;
      CLOSE_AND_SHOW_GAME_CANVAS : Command_Access;
      QUIT_COMMAND : Command_Access;
      RESTART_COMMAND : Command_Access;
      DISPLAY_SAVE_FORM : Command_Access;
      SAVE : Command_Access;
      DISPLAY_LOAD_FORM : Command_Access;
      LOAD_FILE : Command_Access;
      DELETE_FILE : Command_Access;
      EXIT_COMMAND : Command_Access;
      EXIT_WITHOUT_PROGRESS_COMMAND : Command_Access;
      START_COMMAND : Command_Access;
      CONTINUE_COMMAND : Command_Access;
      SELECT_COMMAND : Command_Access;
      FEATURE_UPDATE : Command_Access;
      BUY_COMMAND : Command_Access;
   end record;
   instance : Java_Object_Access;

   procedure Initialize (This : in out GameCommandsFactory'Class);
   function Create return GameCommandsFactory_Access;
   function getInstance return GameCommandsFactory_Access;

end org.allbinary.game.commands.GameCommandsFactory_Package;


