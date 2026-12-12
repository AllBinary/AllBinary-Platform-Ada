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
with javax.microedition.lcdui.TextField_Package; use javax.microedition.lcdui.TextField_Package;
with org.allbinary.MIDPUtil_Package; use org.allbinary.MIDPUtil_Package;
with org.allbinary.MIDPUtil_Package_References;
with org.allbinary.game.commands.GameCommandsFactory_Package; use org.allbinary.game.commands.GameCommandsFactory_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.displayable.screen.CommandForm_Package; use org.allbinary.graphics.displayable.screen.CommandForm_Package;
with org.allbinary.logic.ABSystemWrapper_Package; use org.allbinary.logic.ABSystemWrapper_Package;
with javax.microedition.lcdui.Command_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.lcdui.Displayable_Package;
with javax.microedition.lcdui.Form_Package;
with javax.microedition.lcdui.Item_Package;
with javax.microedition.lcdui.ItemCommandListener_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with javax.microedition.lcdui.Screen_Package;
with javax.microedition.lcdui.StringComponent_Package;
with org.allbinary.logic.string_Id.StringUtil_Package;
with javax.microedition.lcdui.TextField_Package; pragma Elaborate (javax.microedition.lcdui.TextField_Package);
with org.allbinary.MIDPUtil_Package; pragma Elaborate (org.allbinary.MIDPUtil_Package);
with org.allbinary.game.commands.GameCommandsFactory_Package; pragma Elaborate (org.allbinary.game.commands.GameCommandsFactory_Package);
with org.allbinary.graphics.displayable.screen.CommandForm_Package; pragma Elaborate (org.allbinary.graphics.displayable.screen.CommandForm_Package);
with org.allbinary.logic.ABSystemWrapper_Package; pragma Elaborate (org.allbinary.logic.ABSystemWrapper_Package);

package body org.allbinary.game.configuration.SaveGameForm_Package is

   package TextField_Package renames Standard.javax.microedition.lcdui.TextField_Package;
   package GameCommandsFactory_Package renames Standard.org.allbinary.game.commands.GameCommandsFactory_Package;
   package ABSystemWrapper_Package renames Standard.org.allbinary.logic.ABSystemWrapper_Package;
   subtype MIDPUtil_Access is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access;
   function "=" (Left, Right : MIDPUtil_Access) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array;
   function "=" (Left, Right : MIDPUtil_Access_Array) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access_Array is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access_Array;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access_Array_Access is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   procedure Initialize_Fields (This : in out SaveGameForm'Class) is
   begin
      null;
      This.meUtil := MIDPUtil_Package.getInstance;
   end Initialize_Fields;


   --  throws Exception
   function createForm (commandListener_Param : access CommandListener_Package.CommandListener'Class; title : Unbounded_String; backgrounBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return CommandForm_Access is
      commandListener : constant CommandListener_Access := CommandListener_Access (commandListener_Param);
      backgrounBasicColor : constant BasicColor_Access := BasicColor_Access (backgrounBasicColor_Param);
      foregroundBasicColor : constant BasicColor_Access := BasicColor_Access (foregroundBasicColor_Param);
   begin
        SaveGameForm_Package.FORM := CommandForm_Access (SaveGameForm_Package.Create (commandListener, title, backgrounBasicColor, foregroundBasicColor));
        return SaveGameForm_Package.FORM;
   end createForm;

   function getInstance return CommandForm_Access is
   begin
        return SaveGameForm_Package.FORM;
   end getInstance;

   procedure Initialize (This : in out SaveGameForm'Class; commandListener_Param : access CommandListener_Package.CommandListener'Class; title : Unbounded_String; backgrounBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) is
      commandListener : constant CommandListener_Access := CommandListener_Access (commandListener_Param);
      backgrounBasicColor : constant BasicColor_Access := BasicColor_Access (backgrounBasicColor_Param);
      foregroundBasicColor : constant BasicColor_Access := BasicColor_Access (foregroundBasicColor_Param);
      timeString : Unbounded_String;
   begin
        CommandForm_Package.Initialize (This, commandListener, title, backgrounBasicColor, foregroundBasicColor);
        Initialize_Fields (This);
        This.logUtil.putF (This.commonStrings.START, SaveGameForm_Access'(This'Unchecked_Access), This.commonStrings.CONSTRUCTOR);
        timeString := To_Unbounded_String (Java_Image (Long_Long_Integer (ABSystemWrapper_Package.getInstance.currentTimeMillis)));
        This.meUtil.appendItem (SaveGameForm_Access'(This'Unchecked_Access), TextField_Package.Create (To_Unbounded_String ("Name: "), timeString, 30, TextField_Package.ANY));
        SaveGameForm'Class (This).initCommands (commandListener);
   end Initialize;

   function Create (commandListener_Param : access CommandListener_Package.CommandListener'Class; title : Unbounded_String; backgrounBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return SaveGameForm_Access is
      This : constant SaveGameForm_Access := new SaveGameForm;
   begin
      SaveGameForm_Package.Initialize (This.all, commandListener_Param, title, backgrounBasicColor_Param, foregroundBasicColor_Param);
      return This;
   end Create;

   procedure initCommands (This : in out SaveGameForm; cmdListener_Param : access CommandListener_Package.CommandListener'Class) is
      cmdListener : constant CommandListener_Access := CommandListener_Access (cmdListener_Param);
      gameCommandsFactory : GameCommandsFactory_Access;
   begin
        gameCommandsFactory := GameCommandsFactory_Package.getInstance;
        SaveGameForm'Class (This).removeAllCommands;
        SaveGameForm'Class (This).addCommand (gameCommandsFactory.SAVE);
        SaveGameForm'Class (This).addCommand (gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS);
        SaveGameForm'Class (This).setCommandListener (cmdListener);
   end initCommands;

   procedure createForm (commandListener_Param : access CommandListener_Package.CommandListener'Class; title : Unbounded_String; backgrounBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) is
      Java_Result : constant CommandForm_Access := createForm (commandListener_Param => commandListener_Param, title => title, backgrounBasicColor_Param => backgrounBasicColor_Param, foregroundBasicColor_Param => foregroundBasicColor_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createForm;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.configuration.SaveGameForm_Package");
   FORM := CommandForm_Package.getNullCommandForm;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.configuration.SaveGameForm_Package", Java_Static_Initializer_Error);

end org.allbinary.game.configuration.SaveGameForm_Package;


