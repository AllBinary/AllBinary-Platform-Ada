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
limited with org.allbinary.graphics.form.HorizontalItemIndexDx_Package;
package org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References is
   type HorizontalItemIndexDx_Access is access all org.allbinary.graphics.form.HorizontalItemIndexDx_Package.HorizontalItemIndexDx'Class;
   type HorizontalItemIndexDx_Access_Array is array (Natural range <>) of HorizontalItemIndexDx_Access;
   type HorizontalItemIndexDx_Access_Array_Access is access all HorizontalItemIndexDx_Access_Array;
   type HorizontalItemIndexDx_Access_Array_Access_Array is array (Natural range <>) of HorizontalItemIndexDx_Access_Array_Access;
   type HorizontalItemIndexDx_Access_Array_Access_Array_Access is access all HorizontalItemIndexDx_Access_Array_Access_Array;
   type HorizontalItemIndexDx_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : HorizontalItemIndexDx_Access_Array_Access;
   end record;
   function Java_Box (Value : HorizontalItemIndexDx_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new HorizontalItemIndexDx_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_HorizontalItemIndexDx_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return HorizontalItemIndexDx_Access_Array_Access is (if Value /= null and then Value.all in HorizontalItemIndexDx_Access_Array_Object'Class then HorizontalItemIndexDx_Access_Array_Object'Class (Value.all).Value else null);
   type HorizontalItemIndexDx_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : HorizontalItemIndexDx_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : HorizontalItemIndexDx_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new HorizontalItemIndexDx_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_HorizontalItemIndexDx_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return HorizontalItemIndexDx_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in HorizontalItemIndexDx_Access_Array_Access_Array_Object'Class then HorizontalItemIndexDx_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References;

with org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.graphics.form.item.ABCustomItem_Package; use org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.graphics.form.ItemIndexDx_Package; use org.allbinary.graphics.form.ItemIndexDx_Package;
limited with org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package;
with org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References;

package org.allbinary.graphics.form.HorizontalItemIndexDx_Package is

   package ABCustomItem_Package renames Standard.org.allbinary.graphics.form.item.ABCustomItem_Package;
   package Reference_Types is
   subtype ScrollCurrentSelectionForm_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access;
   use type ScrollCurrentSelectionForm_Access;
   subtype ScrollCurrentSelectionForm_Access_Array is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array;
   use type ScrollCurrentSelectionForm_Access_Array;
   subtype ScrollCurrentSelectionForm_Access_Array_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access;
   use type ScrollCurrentSelectionForm_Access_Array_Access;
   subtype ScrollCurrentSelectionForm_Access_Array_Access_Array is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access_Array;
   use type ScrollCurrentSelectionForm_Access_Array_Access_Array;
   subtype ScrollCurrentSelectionForm_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access_Array_Access;
   use type ScrollCurrentSelectionForm_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype HorizontalItemIndexDx_Access is org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.HorizontalItemIndexDx_Access;
   function "=" (Left, Right : HorizontalItemIndexDx_Access) return Boolean renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References."=";
   subtype HorizontalItemIndexDx_Access_Array is org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.HorizontalItemIndexDx_Access_Array;
   function "=" (Left, Right : HorizontalItemIndexDx_Access_Array) return Boolean renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References."=";
   subtype HorizontalItemIndexDx_Access_Array_Access is org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.HorizontalItemIndexDx_Access_Array_Access;
   function "=" (Left, Right : HorizontalItemIndexDx_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References."=";
   function Java_Box (Value : HorizontalItemIndexDx_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.Java_Box;
   function Java_Unbox_HorizontalItemIndexDx_Access_Array (Value : access Java_Object'Class) return HorizontalItemIndexDx_Access_Array_Access renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.Java_Unbox_HorizontalItemIndexDx_Access_Array;
   subtype HorizontalItemIndexDx_Access_Array_Access_Array is org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.HorizontalItemIndexDx_Access_Array_Access_Array;
   function "=" (Left, Right : HorizontalItemIndexDx_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References."=";
   subtype HorizontalItemIndexDx_Access_Array_Access_Array_Access is org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.HorizontalItemIndexDx_Access_Array_Access_Array_Access;
   function "=" (Left, Right : HorizontalItemIndexDx_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References."=";
   function Java_Box (Value : HorizontalItemIndexDx_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.Java_Box;
   function Java_Unbox_HorizontalItemIndexDx_Access_Array_Access_Array (Value : access Java_Object'Class) return HorizontalItemIndexDx_Access_Array_Access_Array_Access renames org.allbinary.graphics.form.HorizontalItemIndexDx_Package_References.Java_Unbox_HorizontalItemIndexDx_Access_Array_Access_Array;

   type HorizontalItemIndexDx is new ItemIndexDx with record
      scrollCurrentSelectionForm : ScrollCurrentSelectionForm_Access;
   end record;

   procedure Initialize (This : in out HorizontalItemIndexDx'Class; scrollCurrentSelectionForm_Param : access ScrollCurrentSelectionForm_Package.ScrollCurrentSelectionForm'Class);
   function Create (scrollCurrentSelectionForm_Param : access ScrollCurrentSelectionForm_Package.ScrollCurrentSelectionForm'Class) return HorizontalItemIndexDx_Access;
   function getDx (This : in out HorizontalItemIndexDx; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure getDx (This : in out HorizontalItemIndexDx; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getInstance return ItemIndexDx_Access renames ItemIndexDx_Package.getInstance;

end org.allbinary.graphics.form.HorizontalItemIndexDx_Package;


