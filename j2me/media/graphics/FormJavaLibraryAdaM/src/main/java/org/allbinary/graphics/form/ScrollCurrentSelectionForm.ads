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
limited with org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package;
package org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References is
   type ScrollCurrentSelectionForm_Access is access all org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package.ScrollCurrentSelectionForm'Class;
   type ScrollCurrentSelectionForm_Access_Array is array (Natural range <>) of ScrollCurrentSelectionForm_Access;
   type ScrollCurrentSelectionForm_Access_Array_Access is access all ScrollCurrentSelectionForm_Access_Array;
   type ScrollCurrentSelectionForm_Access_Array_Access_Array is array (Natural range <>) of ScrollCurrentSelectionForm_Access_Array_Access;
   type ScrollCurrentSelectionForm_Access_Array_Access_Array_Access is access all ScrollCurrentSelectionForm_Access_Array_Access_Array;
   type ScrollCurrentSelectionForm_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ScrollCurrentSelectionForm_Access_Array_Access;
   end record;
   function Java_Box (Value : ScrollCurrentSelectionForm_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ScrollCurrentSelectionForm_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ScrollCurrentSelectionForm_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ScrollCurrentSelectionForm_Access_Array_Access is (if Value /= null and then Value.all in ScrollCurrentSelectionForm_Access_Array_Object'Class then ScrollCurrentSelectionForm_Access_Array_Object'Class (Value.all).Value else null);
   type ScrollCurrentSelectionForm_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ScrollCurrentSelectionForm_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : ScrollCurrentSelectionForm_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ScrollCurrentSelectionForm_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ScrollCurrentSelectionForm_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ScrollCurrentSelectionForm_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in ScrollCurrentSelectionForm_Access_Array_Access_Array_Object'Class then ScrollCurrentSelectionForm_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References;

with org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
limited with org.allbinary.canvas.Processor_Package;
with org.allbinary.canvas.Processor_Package_References;
with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
limited with org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package_References;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package; use org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.graphics.form.item.ABCustomItem_Package; use org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.graphics.form.ScrollSelectionForm_Package; use org.allbinary.graphics.form.ScrollSelectionForm_Package;
limited with org.allbinary.graphics.form.ItemIndexDx_Package;
with org.allbinary.graphics.form.ItemIndexDx_Package_References;
limited with org.allbinary.graphics.form.ItemPaintableFactory_Package;
with org.allbinary.graphics.form.ItemPaintableFactory_Package_References;
limited with org.allbinary.graphics.form.FormType_Package;
with org.allbinary.graphics.form.FormType_Package_References;
with org.allbinary.graphics.form.PaintableForm_Package; use org.allbinary.graphics.form.PaintableForm_Package;

package org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package Processor_Package renames Standard.org.allbinary.canvas.Processor_Package;
   package Rectangle_Package renames Standard.org.allbinary.graphics.Rectangle_Package;
   package BasicColor_Package renames Standard.org.allbinary.graphics.color.BasicColor_Package;
   package MyFontProcessor_Package renames Standard.org.allbinary.graphics.font.MyFontProcessor_Package;
   package UpdateMyFontInterface_Package renames Standard.org.allbinary.graphics.font.UpdateMyFontInterface_Package;
   package ABCustomItem_Package renames Standard.org.allbinary.graphics.form.item.ABCustomItem_Package;
   package Reference_Types is
   subtype Processor_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access;
   use type Processor_Access;
   subtype Processor_Access_Array is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array;
   use type Processor_Access_Array;
   subtype Processor_Access_Array_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access;
   use type Processor_Access_Array_Access;
   subtype Processor_Access_Array_Access_Array is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access_Array;
   use type Processor_Access_Array_Access_Array;
   subtype Processor_Access_Array_Access_Array_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access_Array_Access;
   use type Processor_Access_Array_Access_Array_Access;
   subtype MyFontProcessor_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access;
   use type MyFontProcessor_Access;
   subtype MyFontProcessor_Access_Array is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array;
   use type MyFontProcessor_Access_Array;
   subtype MyFontProcessor_Access_Array_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access;
   use type MyFontProcessor_Access_Array_Access;
   subtype MyFontProcessor_Access_Array_Access_Array is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access_Array;
   use type MyFontProcessor_Access_Array_Access_Array;
   subtype MyFontProcessor_Access_Array_Access_Array_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access_Array_Access;
   use type MyFontProcessor_Access_Array_Access_Array_Access;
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


   subtype ScrollCurrentSelectionForm_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access;
   function "=" (Left, Right : ScrollCurrentSelectionForm_Access) return Boolean renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References."=";
   subtype ScrollCurrentSelectionForm_Access_Array is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array;
   function "=" (Left, Right : ScrollCurrentSelectionForm_Access_Array) return Boolean renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References."=";
   subtype ScrollCurrentSelectionForm_Access_Array_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access;
   function "=" (Left, Right : ScrollCurrentSelectionForm_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References."=";
   function Java_Box (Value : ScrollCurrentSelectionForm_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.Java_Box;
   function Java_Unbox_ScrollCurrentSelectionForm_Access_Array (Value : access Java_Object'Class) return ScrollCurrentSelectionForm_Access_Array_Access renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.Java_Unbox_ScrollCurrentSelectionForm_Access_Array;
   subtype ScrollCurrentSelectionForm_Access_Array_Access_Array is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access_Array;
   function "=" (Left, Right : ScrollCurrentSelectionForm_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References."=";
   subtype ScrollCurrentSelectionForm_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ScrollCurrentSelectionForm_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References."=";
   function Java_Box (Value : ScrollCurrentSelectionForm_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.Java_Box;
   function Java_Unbox_ScrollCurrentSelectionForm_Access_Array_Access_Array (Value : access Java_Object'Class) return ScrollCurrentSelectionForm_Access_Array_Access_Array_Access renames org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.Java_Unbox_ScrollCurrentSelectionForm_Access_Array_Access_Array;

   type ScrollCurrentSelectionForm is new ScrollSelectionForm and UpdateMyFontInterface with record
      moveForSmallScreen : Boolean;
      updateMyFontProcessor : MyFontProcessor_Access;
      myFontProcessor : MyFontProcessor_Access;
      processor : Processor_Access;
      preItemIndexDx : ItemIndexDx_Access;
      dx : Integer;
      dy : Integer;
      maxWidth : Integer;
   end record;

   procedure Initialize (This : in out ScrollCurrentSelectionForm'Class; title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; adjustedExtraBorder : Integer; moveForSmallScreen : Boolean; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class);
   function Create (title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; adjustedExtraBorder : Integer; moveForSmallScreen : Boolean; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return ScrollCurrentSelectionForm_Access;
   procedure init (This : in out ScrollCurrentSelectionForm; rectangle_Param : access Rectangle_Package.Rectangle'Class; formType_Param : access FormType_Package.FormType'Class);
   procedure updateMeasurement (This : in out ScrollCurrentSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class);
   procedure processTempHorizontalForm (This : in out ScrollCurrentSelectionForm);
   procedure processHorizontalForm (This : in out ScrollCurrentSelectionForm);
   procedure processVerticalForm (This : in out ScrollCurrentSelectionForm);
   function getXTempHorizontalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure getXTempHorizontalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getXHorizontalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure getXHorizontalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getXVerticalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure getXVerticalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getDiffX (This : in out ScrollCurrentSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class) return Integer;
   procedure getDiffX (This : in out ScrollCurrentSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class);
   function getDx (This : in out ScrollCurrentSelectionForm) return Integer;
   function getDy (This : in out ScrollCurrentSelectionForm) return Integer;
   procedure paint (This : in out ScrollCurrentSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class);
   function getNullScrollSelectionFormHorizontal return ScrollSelectionForm_Access renames ScrollSelectionForm_Package.getNullScrollSelectionFormHorizontal;
   function getNullPaintableForm return PaintableForm_Access renames ScrollSelectionForm_Package.getNullPaintableForm;

end org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package;


