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
limited with org.allbinary.game.layer.SWTBlackPaintable_Package;
package org.allbinary.game.layer.SWTBlackPaintable_Package_References is
   type SWTBlackPaintable_Access is access all org.allbinary.game.layer.SWTBlackPaintable_Package.SWTBlackPaintable'Class;
   type SWTBlackPaintable_Access_Array is array (Natural range <>) of SWTBlackPaintable_Access;
   type SWTBlackPaintable_Access_Array_Access is access all SWTBlackPaintable_Access_Array;
   type SWTBlackPaintable_Access_Array_Access_Array is array (Natural range <>) of SWTBlackPaintable_Access_Array_Access;
   type SWTBlackPaintable_Access_Array_Access_Array_Access is access all SWTBlackPaintable_Access_Array_Access_Array;
   type SWTBlackPaintable_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SWTBlackPaintable_Access_Array_Access;
   end record;
   function Java_Box (Value : SWTBlackPaintable_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SWTBlackPaintable_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SWTBlackPaintable_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SWTBlackPaintable_Access_Array_Access is (if Value /= null and then Value.all in SWTBlackPaintable_Access_Array_Object'Class then SWTBlackPaintable_Access_Array_Object'Class (Value.all).Value else null);
   type SWTBlackPaintable_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SWTBlackPaintable_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : SWTBlackPaintable_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SWTBlackPaintable_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SWTBlackPaintable_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SWTBlackPaintable_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in SWTBlackPaintable_Access_Array_Access_Array_Object'Class then SWTBlackPaintable_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.layer.SWTBlackPaintable_Package_References;

with org.allbinary.game.layer.SWTBlackPaintable_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
limited with org.allbinary.graphics.color.BasicColorSetUtil_Package;
with org.allbinary.graphics.color.BasicColorSetUtil_Package_References;
with org.allbinary.graphics.paint.Paintable_Package; use org.allbinary.graphics.paint.Paintable_Package;

package org.allbinary.game.layer.SWTBlackPaintable_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package BasicColor_Package renames Standard.org.allbinary.graphics.color.BasicColor_Package;
   package BasicColorSetUtil_Package renames Standard.org.allbinary.graphics.color.BasicColorSetUtil_Package;
   package Paintable_Package renames Standard.org.allbinary.graphics.paint.Paintable_Package;
   package Reference_Types is
   subtype BasicColorSetUtil_Access is org.allbinary.graphics.color.BasicColorSetUtil_Package_References.BasicColorSetUtil_Access;
   use type BasicColorSetUtil_Access;
   subtype BasicColorSetUtil_Access_Array is org.allbinary.graphics.color.BasicColorSetUtil_Package_References.BasicColorSetUtil_Access_Array;
   use type BasicColorSetUtil_Access_Array;
   subtype BasicColorSetUtil_Access_Array_Access is org.allbinary.graphics.color.BasicColorSetUtil_Package_References.BasicColorSetUtil_Access_Array_Access;
   use type BasicColorSetUtil_Access_Array_Access;
   subtype BasicColorSetUtil_Access_Array_Access_Array is org.allbinary.graphics.color.BasicColorSetUtil_Package_References.BasicColorSetUtil_Access_Array_Access_Array;
   use type BasicColorSetUtil_Access_Array_Access_Array;
   subtype BasicColorSetUtil_Access_Array_Access_Array_Access is org.allbinary.graphics.color.BasicColorSetUtil_Package_References.BasicColorSetUtil_Access_Array_Access_Array_Access;
   use type BasicColorSetUtil_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype SWTBlackPaintable_Access is org.allbinary.game.layer.SWTBlackPaintable_Package_References.SWTBlackPaintable_Access;
   function "=" (Left, Right : SWTBlackPaintable_Access) return Boolean renames org.allbinary.game.layer.SWTBlackPaintable_Package_References."=";
   subtype SWTBlackPaintable_Access_Array is org.allbinary.game.layer.SWTBlackPaintable_Package_References.SWTBlackPaintable_Access_Array;
   function "=" (Left, Right : SWTBlackPaintable_Access_Array) return Boolean renames org.allbinary.game.layer.SWTBlackPaintable_Package_References."=";
   subtype SWTBlackPaintable_Access_Array_Access is org.allbinary.game.layer.SWTBlackPaintable_Package_References.SWTBlackPaintable_Access_Array_Access;
   function "=" (Left, Right : SWTBlackPaintable_Access_Array_Access) return Boolean renames org.allbinary.game.layer.SWTBlackPaintable_Package_References."=";
   function Java_Box (Value : SWTBlackPaintable_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.layer.SWTBlackPaintable_Package_References.Java_Box;
   function Java_Unbox_SWTBlackPaintable_Access_Array (Value : access Java_Object'Class) return SWTBlackPaintable_Access_Array_Access renames org.allbinary.game.layer.SWTBlackPaintable_Package_References.Java_Unbox_SWTBlackPaintable_Access_Array;
   subtype SWTBlackPaintable_Access_Array_Access_Array is org.allbinary.game.layer.SWTBlackPaintable_Package_References.SWTBlackPaintable_Access_Array_Access_Array;
   function "=" (Left, Right : SWTBlackPaintable_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.SWTBlackPaintable_Package_References."=";
   subtype SWTBlackPaintable_Access_Array_Access_Array_Access is org.allbinary.game.layer.SWTBlackPaintable_Package_References.SWTBlackPaintable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SWTBlackPaintable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.SWTBlackPaintable_Package_References."=";
   function Java_Box (Value : SWTBlackPaintable_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.layer.SWTBlackPaintable_Package_References.Java_Box;
   function Java_Unbox_SWTBlackPaintable_Access_Array_Access_Array (Value : access Java_Object'Class) return SWTBlackPaintable_Access_Array_Access_Array_Access renames org.allbinary.game.layer.SWTBlackPaintable_Package_References.Java_Unbox_SWTBlackPaintable_Access_Array_Access_Array;

   type SWTBlackPaintable is new Paintable with record
      basicSetColorUtil : BasicColorSetUtil_Access;
      BLACK : BasicColor_Access;
   end record;

   procedure Initialize (This : in out SWTBlackPaintable'Class);
   function Create return SWTBlackPaintable_Access;
   procedure paint (This : in out SWTBlackPaintable; graphics_Param : access Graphics_Package.Graphics'Class);

end org.allbinary.game.layer.SWTBlackPaintable_Package;


