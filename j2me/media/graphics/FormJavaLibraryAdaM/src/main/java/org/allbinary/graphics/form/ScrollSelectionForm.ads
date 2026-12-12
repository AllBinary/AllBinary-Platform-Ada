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
limited with org.allbinary.graphics.form.ScrollSelectionForm_Package;
package org.allbinary.graphics.form.ScrollSelectionForm_Package_References is
   type ScrollSelectionForm_Access is access all org.allbinary.graphics.form.ScrollSelectionForm_Package.ScrollSelectionForm'Class;
   type ScrollSelectionForm_Access_Array is array (Natural range <>) of ScrollSelectionForm_Access;
   type ScrollSelectionForm_Access_Array_Access is access all ScrollSelectionForm_Access_Array;
   type ScrollSelectionForm_Access_Array_Access_Array is array (Natural range <>) of ScrollSelectionForm_Access_Array_Access;
   type ScrollSelectionForm_Access_Array_Access_Array_Access is access all ScrollSelectionForm_Access_Array_Access_Array;
   type ScrollSelectionForm_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ScrollSelectionForm_Access_Array_Access;
   end record;
   function Java_Box (Value : ScrollSelectionForm_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ScrollSelectionForm_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ScrollSelectionForm_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ScrollSelectionForm_Access_Array_Access is (if Value /= null and then Value.all in ScrollSelectionForm_Access_Array_Object'Class then ScrollSelectionForm_Access_Array_Object'Class (Value.all).Value else null);
   type ScrollSelectionForm_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ScrollSelectionForm_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : ScrollSelectionForm_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ScrollSelectionForm_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ScrollSelectionForm_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ScrollSelectionForm_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in ScrollSelectionForm_Access_Array_Access_Array_Object'Class then ScrollSelectionForm_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.graphics.form.ScrollSelectionForm_Package_References;

with org.allbinary.graphics.form.ScrollSelectionForm_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
limited with org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.GPoint_Package_References;
with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.form.item.ABCustomItem_Package; use org.allbinary.graphics.form.item.ABCustomItem_Package;
limited with org.allbinary.math.RectangleCollisionUtil_Package;
with org.allbinary.math.RectangleCollisionUtil_Package_References;
with org.allbinary.graphics.form.PaintableForm_Package; use org.allbinary.graphics.form.PaintableForm_Package;
limited with org.allbinary.graphics.form.ItemPaintableFactory_Package;
with org.allbinary.graphics.form.ItemPaintableFactory_Package_References;
limited with org.allbinary.graphics.form.ItemIndexPaintable_Package;
with org.allbinary.graphics.form.ItemIndexPaintable_Package_References;
limited with org.allbinary.graphics.form.ItemIndexDx_Package;
with org.allbinary.graphics.form.ItemIndexDx_Package_References;
limited with org.allbinary.graphics.form.ItemPaintable_Package;
with org.allbinary.graphics.form.ItemPaintable_Package_References;
limited with org.allbinary.graphics.form.FormType_Package;
with org.allbinary.graphics.form.FormType_Package_References;

package org.allbinary.graphics.form.ScrollSelectionForm_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GPoint_Package renames Standard.org.allbinary.graphics.GPoint_Package;
   package Rectangle_Package renames Standard.org.allbinary.graphics.Rectangle_Package;
   package BasicColor_Package renames Standard.org.allbinary.graphics.color.BasicColor_Package;
   package ABCustomItem_Package renames Standard.org.allbinary.graphics.form.item.ABCustomItem_Package;
   package RectangleCollisionUtil_Package renames Standard.org.allbinary.math.RectangleCollisionUtil_Package;
   package Reference_Types is
   subtype GPoint_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access;
   use type GPoint_Access;
   subtype GPoint_Access_Array is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array;
   use type GPoint_Access_Array;
   subtype GPoint_Access_Array_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access;
   use type GPoint_Access_Array_Access;
   subtype GPoint_Access_Array_Access_Array is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access_Array;
   use type GPoint_Access_Array_Access_Array;
   subtype GPoint_Access_Array_Access_Array_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access_Array_Access;
   use type GPoint_Access_Array_Access_Array_Access;
   subtype RectangleCollisionUtil_Access is org.allbinary.math.RectangleCollisionUtil_Package_References.RectangleCollisionUtil_Access;
   use type RectangleCollisionUtil_Access;
   subtype RectangleCollisionUtil_Access_Array is org.allbinary.math.RectangleCollisionUtil_Package_References.RectangleCollisionUtil_Access_Array;
   use type RectangleCollisionUtil_Access_Array;
   subtype RectangleCollisionUtil_Access_Array_Access is org.allbinary.math.RectangleCollisionUtil_Package_References.RectangleCollisionUtil_Access_Array_Access;
   use type RectangleCollisionUtil_Access_Array_Access;
   subtype RectangleCollisionUtil_Access_Array_Access_Array is org.allbinary.math.RectangleCollisionUtil_Package_References.RectangleCollisionUtil_Access_Array_Access_Array;
   use type RectangleCollisionUtil_Access_Array_Access_Array;
   subtype RectangleCollisionUtil_Access_Array_Access_Array_Access is org.allbinary.math.RectangleCollisionUtil_Package_References.RectangleCollisionUtil_Access_Array_Access_Array_Access;
   use type RectangleCollisionUtil_Access_Array_Access_Array_Access;
   subtype ItemPaintableFactory_Access is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access;
   use type ItemPaintableFactory_Access;
   subtype ItemPaintableFactory_Access_Array is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access_Array;
   use type ItemPaintableFactory_Access_Array;
   subtype ItemPaintableFactory_Access_Array_Access is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access_Array_Access;
   use type ItemPaintableFactory_Access_Array_Access;
   subtype ItemPaintableFactory_Access_Array_Access_Array is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access_Array_Access_Array;
   use type ItemPaintableFactory_Access_Array_Access_Array;
   subtype ItemPaintableFactory_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access_Array_Access_Array_Access;
   use type ItemPaintableFactory_Access_Array_Access_Array_Access;
   subtype ItemIndexPaintable_Access is org.allbinary.graphics.form.ItemIndexPaintable_Package_References.ItemIndexPaintable_Access;
   use type ItemIndexPaintable_Access;
   subtype ItemIndexPaintable_Access_Array is org.allbinary.graphics.form.ItemIndexPaintable_Package_References.ItemIndexPaintable_Access_Array;
   use type ItemIndexPaintable_Access_Array;
   subtype ItemIndexPaintable_Access_Array_Access is org.allbinary.graphics.form.ItemIndexPaintable_Package_References.ItemIndexPaintable_Access_Array_Access;
   use type ItemIndexPaintable_Access_Array_Access;
   subtype ItemIndexPaintable_Access_Array_Access_Array is org.allbinary.graphics.form.ItemIndexPaintable_Package_References.ItemIndexPaintable_Access_Array_Access_Array;
   use type ItemIndexPaintable_Access_Array_Access_Array;
   subtype ItemIndexPaintable_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ItemIndexPaintable_Package_References.ItemIndexPaintable_Access_Array_Access_Array_Access;
   use type ItemIndexPaintable_Access_Array_Access_Array_Access;
   subtype ItemIndexDx_Access is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access;
   use type ItemIndexDx_Access;
   subtype ItemIndexDx_Access_Array is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access_Array;
   use type ItemIndexDx_Access_Array;
   subtype ItemIndexDx_Access_Array_Access is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access_Array_Access;
   use type ItemIndexDx_Access_Array_Access;
   subtype ItemIndexDx_Access_Array_Access_Array is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access_Array_Access_Array;
   use type ItemIndexDx_Access_Array_Access_Array;
   subtype ItemIndexDx_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access_Array_Access_Array_Access;
   use type ItemIndexDx_Access_Array_Access_Array_Access;
   subtype ItemPaintable_Access is org.allbinary.graphics.form.ItemPaintable_Package_References.ItemPaintable_Access;
   use type ItemPaintable_Access;
   subtype ItemPaintable_Access_Array is org.allbinary.graphics.form.ItemPaintable_Package_References.ItemPaintable_Access_Array;
   use type ItemPaintable_Access_Array;
   subtype ItemPaintable_Access_Array_Access is org.allbinary.graphics.form.ItemPaintable_Package_References.ItemPaintable_Access_Array_Access;
   use type ItemPaintable_Access_Array_Access;
   subtype ItemPaintable_Access_Array_Access_Array is org.allbinary.graphics.form.ItemPaintable_Package_References.ItemPaintable_Access_Array_Access_Array;
   use type ItemPaintable_Access_Array_Access_Array;
   subtype ItemPaintable_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ItemPaintable_Package_References.ItemPaintable_Access_Array_Access_Array_Access;
   use type ItemPaintable_Access_Array_Access_Array_Access;
   subtype FormType_Access is org.allbinary.graphics.form.FormType_Package_References.FormType_Access;
   use type FormType_Access;
   subtype FormType_Access_Array is org.allbinary.graphics.form.FormType_Package_References.FormType_Access_Array;
   use type FormType_Access_Array;
   subtype FormType_Access_Array_Access is org.allbinary.graphics.form.FormType_Package_References.FormType_Access_Array_Access;
   use type FormType_Access_Array_Access;
   subtype FormType_Access_Array_Access_Array is org.allbinary.graphics.form.FormType_Package_References.FormType_Access_Array_Access_Array;
   use type FormType_Access_Array_Access_Array;
   subtype FormType_Access_Array_Access_Array_Access is org.allbinary.graphics.form.FormType_Package_References.FormType_Access_Array_Access_Array_Access;
   use type FormType_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype ScrollSelectionForm_Access is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access;
   function "=" (Left, Right : ScrollSelectionForm_Access) return Boolean renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References."=";
   subtype ScrollSelectionForm_Access_Array is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access_Array;
   function "=" (Left, Right : ScrollSelectionForm_Access_Array) return Boolean renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References."=";
   subtype ScrollSelectionForm_Access_Array_Access is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access_Array_Access;
   function "=" (Left, Right : ScrollSelectionForm_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References."=";
   function Java_Box (Value : ScrollSelectionForm_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References.Java_Box;
   function Java_Unbox_ScrollSelectionForm_Access_Array (Value : access Java_Object'Class) return ScrollSelectionForm_Access_Array_Access renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References.Java_Unbox_ScrollSelectionForm_Access_Array;
   subtype ScrollSelectionForm_Access_Array_Access_Array is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access_Array_Access_Array;
   function "=" (Left, Right : ScrollSelectionForm_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References."=";
   subtype ScrollSelectionForm_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ScrollSelectionForm_Package_References.ScrollSelectionForm_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ScrollSelectionForm_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References."=";
   function Java_Box (Value : ScrollSelectionForm_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References.Java_Box;
   function Java_Unbox_ScrollSelectionForm_Access_Array_Access_Array (Value : access Java_Object'Class) return ScrollSelectionForm_Access_Array_Access_Array_Access renames org.allbinary.graphics.form.ScrollSelectionForm_Package_References.Java_Unbox_ScrollSelectionForm_Access_Array_Access_Array;

   type ScrollSelectionForm is new PaintableForm with record
      rectangleCollisionUtil : RectangleCollisionUtil_Access;
      border : Integer;
      halfBorder : Integer;
      buttonBasicColor : BasicColor_Access;
      scrollSelectionFormFormTypeItemIndexPaintable : ItemIndexPaintable_Access;
      formTypeItemIndexDx : ItemIndexDx_Access;
      paintable : ItemPaintable_Access;
      adjustedExtraBorder : Integer;
   end record;
   NULL_SCROLL_SELECTION_FORM : Java_Object_Access;
   NULL_SCROLL_SELECTION_HORIZONTAL_FORM : Java_Object_Access;
   INSIDE_FORM : Unbounded_String;
   IS_IN_FORM : Unbounded_String;
   GET_SELECTED_INDEX : Unbounded_String;

   procedure Initialize (This : in out ScrollSelectionForm'Class; title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; adjustedExtraBorder : Integer; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class);
   function Create (title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; adjustedExtraBorder : Integer; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return ScrollSelectionForm_Access;
   function createForm (title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return PaintableForm_Access;
   procedure createForm (title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class);
   function getNullScrollSelectionForm return ScrollSelectionForm_Access;
   function getNullScrollSelectionFormHorizontal return ScrollSelectionForm_Access;
   procedure init (This : in out ScrollSelectionForm; rectangle_Param : access Rectangle_Package.Rectangle'Class; formType_Param : access FormType_Package.FormType'Class);
   function paintItemHorizontal (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer) return Integer;
   procedure paintItemHorizontal (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer);
   function paintItemVertical (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer) return Integer;
   procedure paintItemVertical (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer);
   function paintItemTempHorizontal (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer) return Integer;
   procedure paintItemTempHorizontal (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer);
   function getSelectedIndexForPointHorizontalDx (This : in out ScrollSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure getSelectedIndexForPointHorizontalDx (This : in out ScrollSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getSelectedIndexForPointVerticalDx (This : in out ScrollSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure getSelectedIndexForPointVerticalDx (This : in out ScrollSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getSelectedIndexForPointTempHorizontalDx (This : in out ScrollSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure getSelectedIndexForPointTempHorizontalDx (This : in out ScrollSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function append (This : in out ScrollSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class) return Integer;
   procedure append (This : in out ScrollSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class);
   function getSelectedItem (This : in out ScrollSelectionForm; point_Param : access GPoint_Package.GPoint'Class) return ABCustomItem_Access;
   procedure getSelectedItem (This : in out ScrollSelectionForm; point_Param : access GPoint_Package.GPoint'Class);
   function getItemIndex (This : in out ScrollSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class) return Integer;
   procedure getItemIndex (This : in out ScrollSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class);
   function getStartIndex (This : in out ScrollSelectionForm) return Integer;
   function getSelectedIndexForPoint (This : in out ScrollSelectionForm; point_Param : access GPoint_Package.GPoint'Class) return Integer;
   procedure getSelectedIndexForPoint (This : in out ScrollSelectionForm; point_Param : access GPoint_Package.GPoint'Class);
   function processInputKey (This : in out ScrollSelectionForm; gameKeyCode : Integer) return Integer;
   procedure processInputKey (This : in out ScrollSelectionForm; gameKeyCode : Integer);
   function isInForm (This : in out ScrollSelectionForm; point_Param : access GPoint_Package.GPoint'Class) return Boolean;
   procedure isInForm (This : in out ScrollSelectionForm; point_Param : access GPoint_Package.GPoint'Class);
   function paintItem (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer) return Integer;
   procedure paintItem (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer);
   function paintUnselectedItem (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer) return Integer;
   procedure paintUnselectedItem (This : in out ScrollSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; x : Integer; y : Integer);
   function getDiffX (This : in out ScrollSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class) return Integer;
   procedure getDiffX (This : in out ScrollSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class);
   function getDx (This : in out ScrollSelectionForm) return Integer;
   function getDy (This : in out ScrollSelectionForm) return Integer;
   procedure setButtonBasicColor (This : in out ScrollSelectionForm; buttonBasicColor_Param : access BasicColor_Package.BasicColor'Class);
   function getButtonBasicColor (This : in out ScrollSelectionForm) return BasicColor_Access;
   function getNullPaintableForm return PaintableForm_Access renames PaintableForm_Package.getNullPaintableForm;

end org.allbinary.graphics.form.ScrollSelectionForm_Package;


