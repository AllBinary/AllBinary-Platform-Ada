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
limited with org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package;
package org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References is
   type MultipleScrollSelectionFormVerticalPaintable_Access is access all org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package.MultipleScrollSelectionFormVerticalPaintable'Class;
   type MultipleScrollSelectionFormVerticalPaintable_Access_Array is array (Natural range <>) of MultipleScrollSelectionFormVerticalPaintable_Access;
   type MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access is access all MultipleScrollSelectionFormVerticalPaintable_Access_Array;
   type MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array is array (Natural range <>) of MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access;
   type MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access is access all MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array;
   type MultipleScrollSelectionFormVerticalPaintable_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access;
   end record;
   function Java_Box (Value : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new MultipleScrollSelectionFormVerticalPaintable_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_MultipleScrollSelectionFormVerticalPaintable_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access is (if Value /= null and then Value.all in MultipleScrollSelectionFormVerticalPaintable_Access_Array_Object'Class then MultipleScrollSelectionFormVerticalPaintable_Access_Array_Object'Class (Value.all).Value else null);
   type MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Object'Class then MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References;

with org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References;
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
limited with org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package;
with org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References;

package org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package ABCustomItem_Package renames Standard.org.allbinary.graphics.form.item.ABCustomItem_Package;
   package Reference_Types is
   subtype MultipleScrollSelectionHorizontalForm_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access;
   use type MultipleScrollSelectionHorizontalForm_Access;
   subtype MultipleScrollSelectionHorizontalForm_Access_Array is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array;
   use type MultipleScrollSelectionHorizontalForm_Access_Array;
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access;
   use type MultipleScrollSelectionHorizontalForm_Access_Array_Access;
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array;
   use type MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array;
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access;
   use type MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype MultipleScrollSelectionFormVerticalPaintable_Access is org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.MultipleScrollSelectionFormVerticalPaintable_Access;
   function "=" (Left, Right : MultipleScrollSelectionFormVerticalPaintable_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References."=";
   subtype MultipleScrollSelectionFormVerticalPaintable_Access_Array is org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.MultipleScrollSelectionFormVerticalPaintable_Access_Array;
   function "=" (Left, Right : MultipleScrollSelectionFormVerticalPaintable_Access_Array) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References."=";
   subtype MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access is org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access;
   function "=" (Left, Right : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References."=";
   function Java_Box (Value : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.Java_Box;
   function Java_Unbox_MultipleScrollSelectionFormVerticalPaintable_Access_Array (Value : access Java_Object'Class) return MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.Java_Unbox_MultipleScrollSelectionFormVerticalPaintable_Access_Array;
   subtype MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array is org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array;
   function "=" (Left, Right : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References."=";
   subtype MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access is org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References."=";
   function Java_Box (Value : MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.Java_Box;
   function Java_Unbox_MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array (Value : access Java_Object'Class) return MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array_Access renames org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package_References.Java_Unbox_MultipleScrollSelectionFormVerticalPaintable_Access_Array_Access_Array;

   type MultipleScrollSelectionFormVerticalPaintable is new ItemIndexPaintable with record
      multipleScrollSelectionForm : MultipleScrollSelectionHorizontalForm_Access;
   end record;

   procedure Initialize (This : in out MultipleScrollSelectionFormVerticalPaintable'Class; multipleScrollSelectionForm_Param : access MultipleScrollSelectionHorizontalForm_Package.MultipleScrollSelectionHorizontalForm'Class);
   function Create (multipleScrollSelectionForm_Param : access MultipleScrollSelectionHorizontalForm_Package.MultipleScrollSelectionHorizontalForm'Class) return MultipleScrollSelectionFormVerticalPaintable_Access;
   function paint (This : in out MultipleScrollSelectionFormVerticalPaintable; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure paint (This : in out MultipleScrollSelectionFormVerticalPaintable; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getInstance return ItemIndexPaintable_Access renames ItemIndexPaintable_Package.getInstance;

end org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable_Package;


