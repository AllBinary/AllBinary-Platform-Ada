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
limited with org.allbinary.game.paint.help.InputMappingHelpPaintable_Package;
package org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References is
   type InputMappingHelpPaintable_Access is access all org.allbinary.game.paint.help.InputMappingHelpPaintable_Package.InputMappingHelpPaintable'Class;
   type InputMappingHelpPaintable_Access_Array is array (Natural range <>) of InputMappingHelpPaintable_Access;
   type InputMappingHelpPaintable_Access_Array_Access is access all InputMappingHelpPaintable_Access_Array;
   type InputMappingHelpPaintable_Access_Array_Access_Array is array (Natural range <>) of InputMappingHelpPaintable_Access_Array_Access;
   type InputMappingHelpPaintable_Access_Array_Access_Array_Access is access all InputMappingHelpPaintable_Access_Array_Access_Array;
   type InputMappingHelpPaintable_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : InputMappingHelpPaintable_Access_Array_Access;
   end record;
   function Java_Box (Value : InputMappingHelpPaintable_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new InputMappingHelpPaintable_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_InputMappingHelpPaintable_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return InputMappingHelpPaintable_Access_Array_Access is (if Value /= null and then Value.all in InputMappingHelpPaintable_Access_Array_Object'Class then InputMappingHelpPaintable_Access_Array_Object'Class (Value.all).Value else null);
   type InputMappingHelpPaintable_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : InputMappingHelpPaintable_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : InputMappingHelpPaintable_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new InputMappingHelpPaintable_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_InputMappingHelpPaintable_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return InputMappingHelpPaintable_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in InputMappingHelpPaintable_Access_Array_Access_Array_Object'Class then InputMappingHelpPaintable_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References;

with org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
limited with org.allbinary.game.input.GameKey_Package;
with org.allbinary.game.input.GameKey_Package_References;
limited with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.Input_Package_References;
limited with org.allbinary.game.input.mapping.GameInputMapping_Package;
with org.allbinary.game.input.mapping.GameInputMapping_Package_References;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
limited with org.allbinary.graphics.color.BasicColorFactory_Package;
with org.allbinary.graphics.color.BasicColorFactory_Package_References;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
limited with org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package_References;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.paint.help.HelpPaintable_Package; use org.allbinary.game.paint.help.HelpPaintable_Package;
limited with org.allbinary.game.paint.help.UpdateMyFontProperties_Package;
with org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References;

package org.allbinary.game.paint.help.InputMappingHelpPaintable_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GameKey_Package renames Standard.org.allbinary.game.input.GameKey_Package;
   package Input_Package renames Standard.org.allbinary.game.input.Input_Package;
   package GameInputMapping_Package renames Standard.org.allbinary.game.input.mapping.GameInputMapping_Package;
   package BasicColor_Package renames Standard.org.allbinary.graphics.color.BasicColor_Package;
   package BasicColorFactory_Package renames Standard.org.allbinary.graphics.color.BasicColorFactory_Package;
   package LogUtil_Package renames Standard.org.allbinary.logic.communication.log.LogUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package CommonSeps_Package renames Standard.org.allbinary.string_Id.CommonSeps_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype GameKey_Access is org.allbinary.game.input.GameKey_Package_References.GameKey_Access;
   use type GameKey_Access;
   subtype GameKey_Access_Array is org.allbinary.game.input.GameKey_Package_References.GameKey_Access_Array;
   use type GameKey_Access_Array;
   subtype GameKey_Access_Array_Access is org.allbinary.game.input.GameKey_Package_References.GameKey_Access_Array_Access;
   use type GameKey_Access_Array_Access;
   subtype GameKey_Access_Array_Access_Array is org.allbinary.game.input.GameKey_Package_References.GameKey_Access_Array_Access_Array;
   use type GameKey_Access_Array_Access_Array;
   subtype GameKey_Access_Array_Access_Array_Access is org.allbinary.game.input.GameKey_Package_References.GameKey_Access_Array_Access_Array_Access;
   use type GameKey_Access_Array_Access_Array_Access;
   subtype Input_Access is org.allbinary.game.input.Input_Package_References.Input_Access;
   use type Input_Access;
   subtype Input_Access_Array is org.allbinary.game.input.Input_Package_References.Input_Access_Array;
   use type Input_Access_Array;
   subtype Input_Access_Array_Access is org.allbinary.game.input.Input_Package_References.Input_Access_Array_Access;
   use type Input_Access_Array_Access;
   subtype Input_Access_Array_Access_Array is org.allbinary.game.input.Input_Package_References.Input_Access_Array_Access_Array;
   use type Input_Access_Array_Access_Array;
   subtype Input_Access_Array_Access_Array_Access is org.allbinary.game.input.Input_Package_References.Input_Access_Array_Access_Array_Access;
   use type Input_Access_Array_Access_Array_Access;
   subtype GameInputMapping_Access is org.allbinary.game.input.mapping.GameInputMapping_Package_References.GameInputMapping_Access;
   use type GameInputMapping_Access;
   subtype GameInputMapping_Access_Array is org.allbinary.game.input.mapping.GameInputMapping_Package_References.GameInputMapping_Access_Array;
   use type GameInputMapping_Access_Array;
   subtype GameInputMapping_Access_Array_Access is org.allbinary.game.input.mapping.GameInputMapping_Package_References.GameInputMapping_Access_Array_Access;
   use type GameInputMapping_Access_Array_Access;
   subtype GameInputMapping_Access_Array_Access_Array is org.allbinary.game.input.mapping.GameInputMapping_Package_References.GameInputMapping_Access_Array_Access_Array;
   use type GameInputMapping_Access_Array_Access_Array;
   subtype GameInputMapping_Access_Array_Access_Array_Access is org.allbinary.game.input.mapping.GameInputMapping_Package_References.GameInputMapping_Access_Array_Access_Array_Access;
   use type GameInputMapping_Access_Array_Access_Array_Access;
   subtype BasicColorFactory_Access is org.allbinary.graphics.color.BasicColorFactory_Package_References.BasicColorFactory_Access;
   use type BasicColorFactory_Access;
   subtype BasicColorFactory_Access_Array is org.allbinary.graphics.color.BasicColorFactory_Package_References.BasicColorFactory_Access_Array;
   use type BasicColorFactory_Access_Array;
   subtype BasicColorFactory_Access_Array_Access is org.allbinary.graphics.color.BasicColorFactory_Package_References.BasicColorFactory_Access_Array_Access;
   use type BasicColorFactory_Access_Array_Access;
   subtype BasicColorFactory_Access_Array_Access_Array is org.allbinary.graphics.color.BasicColorFactory_Package_References.BasicColorFactory_Access_Array_Access_Array;
   use type BasicColorFactory_Access_Array_Access_Array;
   subtype BasicColorFactory_Access_Array_Access_Array_Access is org.allbinary.graphics.color.BasicColorFactory_Package_References.BasicColorFactory_Access_Array_Access_Array_Access;
   use type BasicColorFactory_Access_Array_Access_Array_Access;
   subtype StringUtil_Access is org.allbinary.logic.string_Id.StringUtil_Package_References.StringUtil_Access;
   use type StringUtil_Access;
   subtype StringUtil_Access_Array is org.allbinary.logic.string_Id.StringUtil_Package_References.StringUtil_Access_Array;
   use type StringUtil_Access_Array;
   subtype StringUtil_Access_Array_Access is org.allbinary.logic.string_Id.StringUtil_Package_References.StringUtil_Access_Array_Access;
   use type StringUtil_Access_Array_Access;
   subtype StringUtil_Access_Array_Access_Array is org.allbinary.logic.string_Id.StringUtil_Package_References.StringUtil_Access_Array_Access_Array;
   use type StringUtil_Access_Array_Access_Array;
   subtype StringUtil_Access_Array_Access_Array_Access is org.allbinary.logic.string_Id.StringUtil_Package_References.StringUtil_Access_Array_Access_Array_Access;
   use type StringUtil_Access_Array_Access_Array_Access;
   subtype UpdateMyFontProperties_Access is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access;
   use type UpdateMyFontProperties_Access;
   subtype UpdateMyFontProperties_Access_Array is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access_Array;
   use type UpdateMyFontProperties_Access_Array;
   subtype UpdateMyFontProperties_Access_Array_Access is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access_Array_Access;
   use type UpdateMyFontProperties_Access_Array_Access;
   subtype UpdateMyFontProperties_Access_Array_Access_Array is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access_Array_Access_Array;
   use type UpdateMyFontProperties_Access_Array_Access_Array;
   subtype UpdateMyFontProperties_Access_Array_Access_Array_Access is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access_Array_Access_Array_Access;
   use type UpdateMyFontProperties_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype InputMappingHelpPaintable_Access is org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.InputMappingHelpPaintable_Access;
   function "=" (Left, Right : InputMappingHelpPaintable_Access) return Boolean renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References."=";
   subtype InputMappingHelpPaintable_Access_Array is org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.InputMappingHelpPaintable_Access_Array;
   function "=" (Left, Right : InputMappingHelpPaintable_Access_Array) return Boolean renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References."=";
   subtype InputMappingHelpPaintable_Access_Array_Access is org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.InputMappingHelpPaintable_Access_Array_Access;
   function "=" (Left, Right : InputMappingHelpPaintable_Access_Array_Access) return Boolean renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References."=";
   function Java_Box (Value : InputMappingHelpPaintable_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.Java_Box;
   function Java_Unbox_InputMappingHelpPaintable_Access_Array (Value : access Java_Object'Class) return InputMappingHelpPaintable_Access_Array_Access renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.Java_Unbox_InputMappingHelpPaintable_Access_Array;
   subtype InputMappingHelpPaintable_Access_Array_Access_Array is org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.InputMappingHelpPaintable_Access_Array_Access_Array;
   function "=" (Left, Right : InputMappingHelpPaintable_Access_Array_Access_Array) return Boolean renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References."=";
   subtype InputMappingHelpPaintable_Access_Array_Access_Array_Access is org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.InputMappingHelpPaintable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : InputMappingHelpPaintable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References."=";
   function Java_Box (Value : InputMappingHelpPaintable_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.Java_Box;
   function Java_Unbox_InputMappingHelpPaintable_Access_Array_Access_Array (Value : access Java_Object'Class) return InputMappingHelpPaintable_Access_Array_Access_Array_Access renames org.allbinary.game.paint.help.InputMappingHelpPaintable_Package_References.Java_Unbox_InputMappingHelpPaintable_Access_Array_Access_Array;

   type InputMappingHelpPaintable is new HelpPaintable with record
      logUtil : LogUtil_Access;
      commonStrings : CommonStrings_Access;
      commonSeps : CommonSeps_Access;
      stringUtil : StringUtil_Access;
      basicColorFactory : BasicColorFactory_Access;
      NONE : GameKey_Access;
      EMPTY_STRING : Unbounded_String;
      gameInputMappingArray : GameInputMapping_Access_Array_Access;
      keyMappingArray : BasicArrayList_Access_Array_Access;
      actionBasicColor : BasicColor_Access_Array_Access;
      inputBasicColorArray : BasicColor_Access_Array_Access_Array_Access;
      selectedBasicColor : BasicColor_Access;
      updateMyFontProperties : UpdateMyFontProperties_Access;
   end record;
   AND_Id : Unbounded_String;
   SEP : Unbounded_String;
   MORE_THAN_TWO_IN_LIST_AND : Unbounded_String;

   procedure Initialize (This : in out InputMappingHelpPaintable'Class; gameInputMappingArray : GameInputMapping_Access_Array_Access; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; basicColor_Param : access BasicColor_Package.BasicColor'Class);
   function Create (gameInputMappingArray : GameInputMapping_Access_Array_Access; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; basicColor_Param : access BasicColor_Package.BasicColor'Class) return InputMappingHelpPaintable_Access;
   procedure updateMeasurement (This : in out InputMappingHelpPaintable; graphics_Param : access Graphics_Package.Graphics'Class);
   procedure update (This : in out InputMappingHelpPaintable; selectedGameKey_Param : access GameKey_Package.GameKey'Class; selectedInput_Param : access Input_Package.Input'Class);
   function get (This : in out InputMappingHelpPaintable; keyList_Param : access BasicArrayList_Package.BasicArrayList'Class) return Unbounded_String;
   procedure get (This : in out InputMappingHelpPaintable; keyList_Param : access BasicArrayList_Package.BasicArrayList'Class);
   procedure paint (This : in out InputMappingHelpPaintable; graphics_Param : access Graphics_Package.Graphics'Class);

end org.allbinary.game.paint.help.InputMappingHelpPaintable_Package;


