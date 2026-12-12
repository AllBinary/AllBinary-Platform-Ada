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
limited with org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package;
package org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References is
   type ScrollSelectionFormTempHorizontalPaintable_Access is access all org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package.ScrollSelectionFormTempHorizontalPaintable'Class;
   type ScrollSelectionFormTempHorizontalPaintable_Access_Array is array (Natural range <>) of ScrollSelectionFormTempHorizontalPaintable_Access;
   type ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access is access all ScrollSelectionFormTempHorizontalPaintable_Access_Array;
   type ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array is array (Natural range <>) of ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access;
   type ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access is access all ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array;
   type ScrollSelectionFormTempHorizontalPaintable_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access;
   end record;
   function Java_Box (Value : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ScrollSelectionFormTempHorizontalPaintable_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ScrollSelectionFormTempHorizontalPaintable_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access is (if Value /= null and then Value.all in ScrollSelectionFormTempHorizontalPaintable_Access_Array_Object'Class then ScrollSelectionFormTempHorizontalPaintable_Access_Array_Object'Class (Value.all).Value else null);
   type ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Object'Class then ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References;

with org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.graphics.form.item.ABCustomItem_Package; use org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.graphics.form.ItemIndexPaintable_Package; use org.allbinary.graphics.form.ItemIndexPaintable_Package;
limited with org.allbinary.graphics.form.ScrollSelectionForm_Package;
with org.allbinary.graphics.form.ScrollSelectionForm_Package_References;

package org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package ABCustomItem_Package renames Standard.org.allbinary.graphics.form.item.ABCustomItem_Package;
   package Reference_Types is
   subtype ScrollSelectionForm_Access is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access;
   use type ScrollSelectionForm_Access;
   subtype ScrollSelectionForm_Access_Array is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access_Array;
   use type ScrollSelectionForm_Access_Array;
   subtype ScrollSelectionForm_Access_Array_Access is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access_Array_Access;
   use type ScrollSelectionForm_Access_Array_Access;
   subtype ScrollSelectionForm_Access_Array_Access_Array is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access_Array_Access_Array;
   use type ScrollSelectionForm_Access_Array_Access_Array;
   subtype ScrollSelectionForm_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access_Array_Access_Array_Access;
   use type ScrollSelectionForm_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype ScrollSelectionFormTempHorizontalPaintable_Access is org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.ScrollSelectionFormTempHorizontalPaintable_Access;
   function "=" (Left, Right : ScrollSelectionFormTempHorizontalPaintable_Access) return Boolean renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References."=";
   subtype ScrollSelectionFormTempHorizontalPaintable_Access_Array is org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.ScrollSelectionFormTempHorizontalPaintable_Access_Array;
   function "=" (Left, Right : ScrollSelectionFormTempHorizontalPaintable_Access_Array) return Boolean renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References."=";
   subtype ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access is org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access;
   function "=" (Left, Right : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References."=";
   function Java_Box (Value : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.Java_Box;
   function Java_Unbox_ScrollSelectionFormTempHorizontalPaintable_Access_Array (Value : access Java_Object'Class) return ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.Java_Unbox_ScrollSelectionFormTempHorizontalPaintable_Access_Array;
   subtype ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array is org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array;
   function "=" (Left, Right : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References."=";
   subtype ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References."=";
   function Java_Box (Value : ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.Java_Box;
   function Java_Unbox_ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array (Value : access Java_Object'Class) return ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array_Access renames org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package_References.Java_Unbox_ScrollSelectionFormTempHorizontalPaintable_Access_Array_Access_Array;

   type ScrollSelectionFormTempHorizontalPaintable is new ItemIndexPaintable with record
      scrollSelectionForm : ScrollSelectionForm_Access;
   end record;

   procedure Initialize (This : in out ScrollSelectionFormTempHorizontalPaintable'Class; scrollSelectionForm_Param : access ScrollSelectionForm_Package.ScrollSelectionForm'Class);
   function Create (scrollSelectionForm_Param : access ScrollSelectionForm_Package.ScrollSelectionForm'Class) return ScrollSelectionFormTempHorizontalPaintable_Access;
   function paint (This : in out ScrollSelectionFormTempHorizontalPaintable; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure paint (This : in out ScrollSelectionFormTempHorizontalPaintable; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getInstance return ItemIndexPaintable_Access renames ItemIndexPaintable_Package.getInstance;

end org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable_Package;


