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

with AllBinary_Java;
limited with org.allbinary.animation.image.ModifierBaseProcessor_Package;
package org.allbinary.animation.image.ModifierBaseProcessor_Package_References is
   type ModifierBaseProcessor_Access is access all org.allbinary.animation.image.ModifierBaseProcessor_Package.ModifierBaseProcessor'Class;
   type ModifierBaseProcessor_Access_Array is array (Natural range <>) of ModifierBaseProcessor_Access;
   type ModifierBaseProcessor_Access_Array_Access is access all ModifierBaseProcessor_Access_Array;
   type ModifierBaseProcessor_Access_Array_Access_Array is array (Natural range <>) of ModifierBaseProcessor_Access_Array_Access;
   type ModifierBaseProcessor_Access_Array_Access_Array_Access is access all ModifierBaseProcessor_Access_Array_Access_Array;
   type ModifierBaseProcessor_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ModifierBaseProcessor_Access_Array_Access;
   end record;
   function Java_Box (Value : ModifierBaseProcessor_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ModifierBaseProcessor_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ModifierBaseProcessor_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ModifierBaseProcessor_Access_Array_Access is (if Value /= null and then Value.all in ModifierBaseProcessor_Access_Array_Object'Class then ModifierBaseProcessor_Access_Array_Object'Class (Value.all).Value else null);
   type ModifierBaseProcessor_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ModifierBaseProcessor_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : ModifierBaseProcessor_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ModifierBaseProcessor_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ModifierBaseProcessor_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ModifierBaseProcessor_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in ModifierBaseProcessor_Access_Array_Access_Array_Object'Class then ModifierBaseProcessor_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.animation.image.ModifierBaseProcessor_Package_References;

with org.allbinary.animation.image.ModifierBaseProcessor_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
limited with javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
limited with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColor_Package_References;
limited with org.allbinary.media.image.ImageModifierUtil_Package;
with org.allbinary.media.image.ImageModifierUtil_Package_References;

package org.allbinary.animation.image.ModifierBaseProcessor_Package is

   package Image_Package renames Standard.javax.microedition.lcdui.Image_Package;
   package BasicColor_Package renames Standard.org.allbinary.graphics.color.BasicColor_Package;
   package ImageModifierUtil_Package renames Standard.org.allbinary.media.image.ImageModifierUtil_Package;
   package Reference_Types is
   subtype Image_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access;
   use type Image_Access;
   subtype Image_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array;
   use type Image_Access_Array;
   subtype Image_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access;
   use type Image_Access_Array_Access;
   subtype Image_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array;
   use type Image_Access_Array_Access_Array;
   subtype Image_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array_Access;
   use type Image_Access_Array_Access_Array_Access;
   subtype BasicColor_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access;
   use type BasicColor_Access;
   subtype BasicColor_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array;
   use type BasicColor_Access_Array;
   subtype BasicColor_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access;
   use type BasicColor_Access_Array_Access;
   subtype BasicColor_Access_Array_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array;
   use type BasicColor_Access_Array_Access_Array;
   subtype BasicColor_Access_Array_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array_Access;
   use type BasicColor_Access_Array_Access_Array_Access;
   subtype ImageModifierUtil_Access is org.allbinary.media.image.ImageModifierUtil_Package_References.ImageModifierUtil_Access;
   use type ImageModifierUtil_Access;
   subtype ImageModifierUtil_Access_Array is org.allbinary.media.image.ImageModifierUtil_Package_References.ImageModifierUtil_Access_Array;
   use type ImageModifierUtil_Access_Array;
   subtype ImageModifierUtil_Access_Array_Access is org.allbinary.media.image.ImageModifierUtil_Package_References.ImageModifierUtil_Access_Array_Access;
   use type ImageModifierUtil_Access_Array_Access;
   subtype ImageModifierUtil_Access_Array_Access_Array is org.allbinary.media.image.ImageModifierUtil_Package_References.ImageModifierUtil_Access_Array_Access_Array;
   use type ImageModifierUtil_Access_Array_Access_Array;
   subtype ImageModifierUtil_Access_Array_Access_Array_Access is org.allbinary.media.image.ImageModifierUtil_Package_References.ImageModifierUtil_Access_Array_Access_Array_Access;
   use type ImageModifierUtil_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype ModifierBaseProcessor_Access is org.allbinary.animation.image.ModifierBaseProcessor_Package_References.ModifierBaseProcessor_Access;
   function "=" (Left, Right : ModifierBaseProcessor_Access) return Boolean renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References."=";
   subtype ModifierBaseProcessor_Access_Array is org.allbinary.animation.image.ModifierBaseProcessor_Package_References.ModifierBaseProcessor_Access_Array;
   function "=" (Left, Right : ModifierBaseProcessor_Access_Array) return Boolean renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References."=";
   subtype ModifierBaseProcessor_Access_Array_Access is org.allbinary.animation.image.ModifierBaseProcessor_Package_References.ModifierBaseProcessor_Access_Array_Access;
   function "=" (Left, Right : ModifierBaseProcessor_Access_Array_Access) return Boolean renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References."=";
   function Java_Box (Value : ModifierBaseProcessor_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References.Java_Box;
   function Java_Unbox_ModifierBaseProcessor_Access_Array (Value : access Java_Object'Class) return ModifierBaseProcessor_Access_Array_Access renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References.Java_Unbox_ModifierBaseProcessor_Access_Array;
   subtype ModifierBaseProcessor_Access_Array_Access_Array is org.allbinary.animation.image.ModifierBaseProcessor_Package_References.ModifierBaseProcessor_Access_Array_Access_Array;
   function "=" (Left, Right : ModifierBaseProcessor_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References."=";
   subtype ModifierBaseProcessor_Access_Array_Access_Array_Access is org.allbinary.animation.image.ModifierBaseProcessor_Package_References.ModifierBaseProcessor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ModifierBaseProcessor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References."=";
   function Java_Box (Value : ModifierBaseProcessor_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References.Java_Box;
   function Java_Unbox_ModifierBaseProcessor_Access_Array_Access_Array (Value : access Java_Object'Class) return ModifierBaseProcessor_Access_Array_Access_Array_Access renames org.allbinary.animation.image.ModifierBaseProcessor_Package_References.Java_Unbox_ModifierBaseProcessor_Access_Array_Access_Array;

   type ModifierBaseProcessor is new Java_Object with null record;
   instance : ModifierBaseProcessor_Access;

   procedure Initialize (This : in out ModifierBaseProcessor'Class);
   function Create return ModifierBaseProcessor_Access;
   function getInstance return ModifierBaseProcessor_Access;
   procedure updateColor (This : in out ModifierBaseProcessor; imageModifierUtil_Param : access ImageModifierUtil_Package.ImageModifierUtil'Class; originalImage_Param : access Image_Package.Image'Class; imageToShow_Param : access Image_Package.Image'Class; index : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class);
   procedure updateAlpha (This : in out ModifierBaseProcessor; imageModifierUtil_Param : access ImageModifierUtil_Package.ImageModifierUtil'Class; originalImage_Param : access Image_Package.Image'Class; imageToShow_Param : access Image_Package.Image'Class; index : Integer; alpha : Integer);

end org.allbinary.animation.image.ModifierBaseProcessor_Package;


