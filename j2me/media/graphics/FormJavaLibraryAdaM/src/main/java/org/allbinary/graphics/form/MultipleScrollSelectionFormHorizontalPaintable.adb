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


with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.graphics.form.item.ABCustomItem_Package; use org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package; use org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package;
with org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References;
with org.allbinary.graphics.form.ABCustomForm_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.displayable.CanvasStrings_Package;
with org.allbinary.graphics.form.CustomDisplayable_Package;
with org.allbinary.graphics.form.CustomScreen_Package;
with org.allbinary.graphics.form.FormType_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.form.ItemIndexDx_Package;
with org.allbinary.graphics.form.ItemPaintable_Package;
with org.allbinary.graphics.form.ItemPaintableFactory_Package;
with org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.graphics.form.PaintableForm_Package;
with org.allbinary.graphics.Rectangle_Package;
with org.allbinary.math.RectangleCollisionUtil_Package;
with org.allbinary.graphics.form.ScrollSelectionForm_Package;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.graphics.form.ItemIndexPaintable_Package; pragma Elaborate (org.allbinary.graphics.form.ItemIndexPaintable_Package);

package body org.allbinary.graphics.form.MultipleScrollSelectionFormHorizontalPaintable_Package is

   subtype MultipleScrollSelectionHorizontalForm_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   subtype MultipleScrollSelectionHorizontalForm_Access_Array is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access_Array) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   subtype MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access is org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References.MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MultipleScrollSelectionHorizontalForm_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm_Package_References."=";
   procedure Initialize_Fields (This : in out MultipleScrollSelectionFormHorizontalPaintable'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out MultipleScrollSelectionFormHorizontalPaintable'Class; multipleScrollSelectionForm_Param : access MultipleScrollSelectionHorizontalForm_Package.MultipleScrollSelectionHorizontalForm'Class) is
      multipleScrollSelectionForm : constant MultipleScrollSelectionHorizontalForm_Access := MultipleScrollSelectionHorizontalForm_Access (multipleScrollSelectionForm_Param);
   begin
      ItemIndexPaintable_Package.Initialize (This);
      Initialize_Fields (This);
        This.multipleScrollSelectionForm := multipleScrollSelectionForm;
   end Initialize;

   function Create (multipleScrollSelectionForm_Param : access MultipleScrollSelectionHorizontalForm_Package.MultipleScrollSelectionHorizontalForm'Class) return MultipleScrollSelectionFormHorizontalPaintable_Access is
      This : constant MultipleScrollSelectionFormHorizontalPaintable_Access := new MultipleScrollSelectionFormHorizontalPaintable;
   begin
      MultipleScrollSelectionFormHorizontalPaintable_Package.Initialize (This.all, multipleScrollSelectionForm_Param);
      return This;
   end Create;

   --  throws Exception
   function paint (This : in out MultipleScrollSelectionFormHorizontalPaintable; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
      item : constant ABCustomItem_Access := ABCustomItem_Access (item_Param);
   begin
        return This.multipleScrollSelectionForm.paintHorizontal (graphics, index, item, dx, dy);
   end paint;

   procedure paint (This : in out MultipleScrollSelectionFormHorizontalPaintable; graphics_Param : access Graphics_Package.Graphics'Class; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) is
      Java_Result : constant Integer := MultipleScrollSelectionFormHorizontalPaintable'Class (This).paint (graphics_Param => graphics_Param, index => index, item_Param => item_Param, dx => dx, dy => dy);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end paint;

end org.allbinary.graphics.form.MultipleScrollSelectionFormHorizontalPaintable_Package;


