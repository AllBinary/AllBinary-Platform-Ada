--  Generated Code Do Not Modify

with AllBinary_Java;
limited with org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package;
package org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References is
   type MultipleScrollSelectionHorizontalForm_Access is access all org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package.MultipleScrollSelectionHorizontalForm'Class;
   type MultipleScrollSelectionHorizontalForm_Access_Array is array (Natural range <>) of MultipleScrollSelectionHorizontalForm_Access;
   type MultipleScrollSelectionHorizontalForm_Access_Array_Access is access all MultipleScrollSelectionHorizontalForm_Access_Array;
   type MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array is array (Natural range <>) of MultipleScrollSelectionHorizontalForm_Access_Array_Access;
   type MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access is access all MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array;
   type MultipleScrollSelectionHorizontalForm_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : MultipleScrollSelectionHorizontalForm_Access_Array_Access;
   end record;
   function Java_Box (Value : MultipleScrollSelectionHorizontalForm_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new MultipleScrollSelectionHorizontalForm_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_MultipleScrollSelectionHorizontalForm_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return MultipleScrollSelectionHorizontalForm_Access_Array_Access is (if Value /= null and then Value.all in MultipleScrollSelectionHorizontalForm_Access_Array_Object'Class then MultipleScrollSelectionHorizontalForm_Access_Array_Object'Class (Value.all).Value else null);
   type MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Object'Class then MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References;

with org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
limited with org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package_References;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package; use org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.graphics.form.item.ABCustomItem_Package; use org.allbinary.graphics.form.item.ABCustomItem_Package;
limited with org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.graphics.paint.Paintable_Package_References;
with org.allbinary.graphics.form.ScrollSelectionForm_Package; use org.allbinary.graphics.form.ScrollSelectionForm_Package;
limited with org.allbinary.graphics.form.ItemPaintableFactory_Package;
with org.allbinary.graphics.form.ItemPaintableFactory_Package_References;
limited with org.allbinary.graphics.form.FormType_Package;
with org.allbinary.graphics.form.FormType_Package_References;
limited with org.allbinary.graphics.form.ItemIndexPaintable_Package;
with org.allbinary.graphics.form.ItemIndexPaintable_Package_References;
with org.allbinary.graphics.form.PaintableForm_Package; use org.allbinary.graphics.form.PaintableForm_Package;

package org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package Rectangle_Package renames Standard.org.allbinary.graphics.Rectangle_Package;
   package BasicColor_Package renames Standard.org.allbinary.graphics.color.BasicColor_Package;
   package MyFontProcessor_Package renames Standard.org.allbinary.graphics.font.MyFontProcessor_Package;
   package UpdateMyFontInterface_Package renames Standard.org.allbinary.graphics.font.UpdateMyFontInterface_Package;
   package ABCustomItem_Package renames Standard.org.allbinary.graphics.form.item.ABCustomItem_Package;
   package Paintable_Package renames Standard.org.allbinary.graphics.paint.Paintable_Package;
   package Reference_Types is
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
   subtype Paintable_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access;
   use type Paintable_Access;
   subtype Paintable_Access_Array is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array;
   use type Paintable_Access_Array;
   subtype Paintable_Access_Array_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access;
   use type Paintable_Access_Array_Access;
   subtype Paintable_Access_Array_Access_Array is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access_Array;
   use type Paintable_Access_Array_Access_Array;
   subtype Paintable_Access_Array_Access_Array_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access_Array_Access;
   use type Paintable_Access_Array_Access_Array_Access;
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
   end Reference_Types;
   use Reference_Types;


   subtype MultipleScrollSelectionHorizontalForm_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   subtype MultipleScrollSelectionHorizontalForm_Access_Array is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access_Array) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   function Java_Box (Value : MultipleScrollSelectionHorizontalForm_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.Java_Box;
   function Java_Unbox_MultipleScrollSelectionHorizontalForm_Access_Array (Value : access Java_Object'Class) return MultipleScrollSelectionHorizontalForm_Access_Array_Access renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.Java_Unbox_MultipleScrollSelectionHorizontalForm_Access_Array;
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   function Java_Box (Value : MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.Java_Box;
   function Java_Unbox_MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array (Value : access Java_Object'Class) return MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.Java_Unbox_MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array;

   type MultipleScrollSelectionHorizontalForm is new ScrollSelectionForm and UpdateMyFontInterface with record
      rectPaintable : Paintable_Access;
      multipleScrollSelectionHorizontalFormTypeItemIndexPaintable : ItemIndexPaintable_Access;
      backgroundColor : Integer;
      myFontProcessor : MyFontProcessor_Access;
      logged : Boolean;
      fontHeight : Integer;
   end record;

   procedure Initialize (This : in out MultipleScrollSelectionHorizontalForm'Class; title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class);
   function Create (title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return MultipleScrollSelectionHorizontalForm_Access;
   function createForm (title : Unbounded_String; items : ABCustomItem_Access_Array_Access; rectangle_Param : access Rectangle_Package.Rectangle'Class; formType_Param : access FormType_Package.FormType'Class; border : Integer; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return ScrollSelectionForm_Access;
   procedure createForm (title : Unbounded_String; items : ABCustomItem_Access_Array_Access; rectangle_Param : access Rectangle_Package.Rectangle'Class; formType_Param : access FormType_Package.FormType'Class; border : Integer; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class);
   procedure fillRect (This : in out MultipleScrollSelectionHorizontalForm; graphics_Param : access Graphics_Package.Graphics'Class);
   procedure init (This : in out MultipleScrollSelectionHorizontalForm; rectangle_Param : access Rectangle_Package.Rectangle'Class; formType_Param : access FormType_Package.FormType'Class);
   procedure updateMeasurement (This : in out MultipleScrollSelectionHorizontalForm; graphics_Param : access Graphics_Package.Graphics'Class);
   function paintHorizontal (This : in out MultipleScrollSelectionHorizontalForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx_Param : Integer; dy : Integer) return Integer;
   procedure paintHorizontal (This : in out MultipleScrollSelectionHorizontalForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx_Param : Integer; dy : Integer);
   function paintVertical (This : in out MultipleScrollSelectionHorizontalForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer;
   procedure paintVertical (This : in out MultipleScrollSelectionHorizontalForm; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer);
   function getStartIndex (This : in out MultipleScrollSelectionHorizontalForm) return Integer;
   procedure paint (This : in out MultipleScrollSelectionHorizontalForm; graphics_Param : access Graphics_Package.Graphics'Class);
   function getNullScrollSelectionFormHorizontal return ScrollSelectionForm_Access renames ScrollSelectionForm_Package.getNullScrollSelectionFormHorizontal;
   function getNullPaintableForm return PaintableForm_Access renames ScrollSelectionForm_Package.getNullPaintableForm;

end org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package;


