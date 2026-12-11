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


with javax.microedition.lcdui.TextField_Package; use javax.microedition.lcdui.TextField_Package;
with javax.microedition.lcdui.TextField_Package_References;
with org.allbinary.logic.StdUtil_Package; use org.allbinary.logic.StdUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.util.ABHashtable_Package_References;
with javax.microedition.lcdui.Item_Package;
with javax.microedition.lcdui.StringComponent_Package;
with org.allbinary.logic.StdUtil_Package; pragma Elaborate (org.allbinary.logic.StdUtil_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.game.configuration.GameConfigurationTextInput_Package is

   package StdUtil_Package renames Standard.org.allbinary.logic.StdUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype TextField_Access is Standard.javax.microedition.lcdui.TextField_Package_References.TextField_Access;
   function "=" (Left, Right : TextField_Access) return Boolean renames Standard.javax.microedition.lcdui.TextField_Package_References."=";
   subtype TextField_Access_Array is Standard.javax.microedition.lcdui.TextField_Package_References.TextField_Access_Array;
   function "=" (Left, Right : TextField_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.TextField_Package_References."=";
   subtype TextField_Access_Array_Access is Standard.javax.microedition.lcdui.TextField_Package_References.TextField_Access_Array_Access;
   function "=" (Left, Right : TextField_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.TextField_Package_References."=";
   subtype TextField_Access_Array_Access_Array is Standard.javax.microedition.lcdui.TextField_Package_References.TextField_Access_Array_Access_Array;
   function "=" (Left, Right : TextField_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.TextField_Package_References."=";
   subtype TextField_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.TextField_Package_References.TextField_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TextField_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.TextField_Package_References."=";
   subtype ABHashtable_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access;
   function "=" (Left, Right : ABHashtable_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array;
   function "=" (Left, Right : ABHashtable_Access_Array) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access;
   function "=" (Left, Right : ABHashtable_Access_Array_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access_Array is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access_Array;
   function "=" (Left, Right : ABHashtable_Access_Array_Access_Array) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access_Array_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ABHashtable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   procedure Initialize_Fields (This : in out GameConfigurationTextInput'Class) is
   begin
      null;
      This.label := StringUtil_Package.getInstance.EMPTY_STRING;
      This.text := StringUtil_Package.getInstance.EMPTY_STRING;
   end Initialize_Fields;


   procedure Initialize (This : in out GameConfigurationTextInput'Class; label : Unbounded_String; text : Unbounded_String) is
   begin
      Initialize_Fields (This);
        GameConfigurationTextInput'Class (This).setText (text);
        GameConfigurationTextInput'Class (This).setLabel (label);
        GameConfigurationTextInput_Package.hashtable.put (Java_Box (GameConfigurationTextInput'Class (This).getLabel), GameConfigurationTextInput_Access'(This'Unchecked_Access));
   end Initialize;

   function Create (label : Unbounded_String; text : Unbounded_String) return GameConfigurationTextInput_Access is
      This : constant GameConfigurationTextInput_Access := new GameConfigurationTextInput;
   begin
      GameConfigurationTextInput_Package.Initialize (This.all, label, text);
      return This;
   end Create;

   procedure update (textField_Param : access TextField_Package.TextField'Class) is
      textField : constant TextField_Access := TextField_Access (textField_Param);
      anyType : Java_Object_Access;
      gameConfigurationTextInput_Var : GameConfigurationTextInput_Access;
   begin
        anyType := Java_Box (textField.getLabel);
        gameConfigurationTextInput_Var := GameConfigurationTextInput_Access (GameConfigurationTextInput_Package.hashtable.get (anyType));
        gameConfigurationTextInput_Var.setText (textField.getString);
   end update;

   procedure setText (This : in out GameConfigurationTextInput; text : Unbounded_String) is
   begin
        This.text := text;
   end setText;

   function getText (This : in out GameConfigurationTextInput) return Unbounded_String is
   begin
        return This.text;
   end getText;

   procedure setLabel (This : in out GameConfigurationTextInput; label : Unbounded_String) is
   begin
        This.label := label;
   end setLabel;

   function getLabel (This : in out GameConfigurationTextInput) return Unbounded_String is
   begin
        return This.label;
   end getLabel;

   function getHashtable return ABHashtable_Access is
   begin
        return GameConfigurationTextInput_Package.hashtable;
   end getHashtable;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.configuration.GameConfigurationTextInput_Package");
   hashtable := StdUtil_Package.getInstance.createHashtable;
   SIMULATOR_IP := GameConfigurationTextInput_Package.Create (To_Unbounded_String ("IP: "), To_Unbounded_String ("192.168.1.3"));
   SIMULATOR_PORT := GameConfigurationTextInput_Package.Create (To_Unbounded_String ("Port: "), To_Unbounded_String ("8010"));
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.configuration.GameConfigurationTextInput_Package", Java_Static_Initializer_Error);

end org.allbinary.game.configuration.GameConfigurationTextInput_Package;


