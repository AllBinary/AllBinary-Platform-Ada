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
limited with org.allbinary.game.paint.help.UpdateMyFontProperties_Package;
package org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References is
   type UpdateMyFontProperties_Access is access all org.allbinary.game.paint.help.UpdateMyFontProperties_Package.UpdateMyFontProperties'Class;
   type UpdateMyFontProperties_Access_Array is array (Natural range <>) of UpdateMyFontProperties_Access;
   type UpdateMyFontProperties_Access_Array_Access is access all UpdateMyFontProperties_Access_Array;
   type UpdateMyFontProperties_Access_Array_Access_Array is array (Natural range <>) of UpdateMyFontProperties_Access_Array_Access;
   type UpdateMyFontProperties_Access_Array_Access_Array_Access is access all UpdateMyFontProperties_Access_Array_Access_Array;
   type UpdateMyFontProperties_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : UpdateMyFontProperties_Access_Array_Access;
   end record;
   function Java_Box (Value : UpdateMyFontProperties_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new UpdateMyFontProperties_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_UpdateMyFontProperties_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return UpdateMyFontProperties_Access_Array_Access is (if Value /= null and then Value.all in UpdateMyFontProperties_Access_Array_Object'Class then UpdateMyFontProperties_Access_Array_Object'Class (Value.all).Value else null);
   type UpdateMyFontProperties_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : UpdateMyFontProperties_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : UpdateMyFontProperties_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new UpdateMyFontProperties_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_UpdateMyFontProperties_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return UpdateMyFontProperties_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in UpdateMyFontProperties_Access_Array_Access_Array_Object'Class then UpdateMyFontProperties_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References;

with org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;

package org.allbinary.game.paint.help.UpdateMyFontProperties_Package is

   package Reference_Types is
   end Reference_Types;
   use Reference_Types;


   subtype UpdateMyFontProperties_Access is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access;
   function "=" (Left, Right : UpdateMyFontProperties_Access) return Boolean renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References."=";
   subtype UpdateMyFontProperties_Access_Array is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access_Array;
   function "=" (Left, Right : UpdateMyFontProperties_Access_Array) return Boolean renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References."=";
   subtype UpdateMyFontProperties_Access_Array_Access is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access_Array_Access;
   function "=" (Left, Right : UpdateMyFontProperties_Access_Array_Access) return Boolean renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References."=";
   function Java_Box (Value : UpdateMyFontProperties_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.Java_Box;
   function Java_Unbox_UpdateMyFontProperties_Access_Array (Value : access Java_Object'Class) return UpdateMyFontProperties_Access_Array_Access renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.Java_Unbox_UpdateMyFontProperties_Access_Array;
   subtype UpdateMyFontProperties_Access_Array_Access_Array is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access_Array_Access_Array;
   function "=" (Left, Right : UpdateMyFontProperties_Access_Array_Access_Array) return Boolean renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References."=";
   subtype UpdateMyFontProperties_Access_Array_Access_Array_Access is org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.UpdateMyFontProperties_Access_Array_Access_Array_Access;
   function "=" (Left, Right : UpdateMyFontProperties_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References."=";
   function Java_Box (Value : UpdateMyFontProperties_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.Java_Box;
   function Java_Unbox_UpdateMyFontProperties_Access_Array_Access_Array (Value : access Java_Object'Class) return UpdateMyFontProperties_Access_Array_Access_Array_Access renames org.allbinary.game.paint.help.UpdateMyFontProperties_Package_References.Java_Unbox_UpdateMyFontProperties_Access_Array_Access_Array;

   type UpdateMyFontProperties is new Java_Object with record
      actionStringArray : Unbounded_String_Array_Access;
      keymappingBeginWidthArray : Integer_Array_Access;
      actionStringDeltaXArray : Integer_Array_Access;
      inputDeltaXArray : Integer_Array_Access_Array_Access;
      sepArray : Unbounded_String_Array_Access_Array_Access;
      sepWidthArray : Integer_Array_Access_Array_Access;
      charHeight : Integer;
   end record;

   procedure Initialize (This : in out UpdateMyFontProperties'Class);
   function Create return UpdateMyFontProperties_Access;

end org.allbinary.game.paint.help.UpdateMyFontProperties_Package;


