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
with org.allbinary.canvas.Processor_Package; use org.allbinary.canvas.Processor_Package;
with org.allbinary.canvas.Processor_Package_References;
with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package; use org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package_References;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package; use org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.graphics.font.UpdateMyFontProcessor_Package; use org.allbinary.graphics.font.UpdateMyFontProcessor_Package;
with org.allbinary.graphics.form.item.ABCustomItem_Package; use org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.graphics.form.ItemIndexDx_Package; use org.allbinary.graphics.form.ItemIndexDx_Package;
with org.allbinary.graphics.form.ItemIndexDx_Package_References;
with org.allbinary.graphics.form.ItemPaintableFactory_Package; use org.allbinary.graphics.form.ItemPaintableFactory_Package;
with org.allbinary.graphics.form.ItemPaintableFactory_Package_References;
with org.allbinary.graphics.form.FormTypeFactory_Package; use org.allbinary.graphics.form.FormTypeFactory_Package;
with org.allbinary.graphics.form.VerticalFormProcessor_Package; use org.allbinary.graphics.form.VerticalFormProcessor_Package;
with org.allbinary.graphics.form.VerticalItemIndexDx_Package; use org.allbinary.graphics.form.VerticalItemIndexDx_Package;
with org.allbinary.graphics.form.HorizontalFormProcessor_Package; use org.allbinary.graphics.form.HorizontalFormProcessor_Package;
with org.allbinary.graphics.form.HorizontalItemIndexDx_Package; use org.allbinary.graphics.form.HorizontalItemIndexDx_Package;
with org.allbinary.graphics.form.TempHorizontalFormProcessor_Package; use org.allbinary.graphics.form.TempHorizontalFormProcessor_Package;
with org.allbinary.graphics.form.TempHorizontalItemIndexDx_Package; use org.allbinary.graphics.form.TempHorizontalItemIndexDx_Package;
with org.allbinary.graphics.form.FormType_Package; use org.allbinary.graphics.form.FormType_Package;
with org.allbinary.graphics.form.FormType_Package_References;
with org.allbinary.graphics.form.PaintableForm_Package; use org.allbinary.graphics.form.PaintableForm_Package;
with org.allbinary.graphics.form.ABCustomForm_Package;
with org.allbinary.graphics.displayable.CanvasStrings_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.graphics.form.CustomDisplayable_Package;
with org.allbinary.graphics.form.CustomScreen_Package;
with org.allbinary.graphics.form.FormType_Package;
with org.allbinary.graphics.form.FormTypeFactory_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.form.HorizontalFormProcessor_Package;
with org.allbinary.graphics.form.HorizontalItemIndexDx_Package;
with org.allbinary.graphics.form.ItemIndexDx_Package;
with org.allbinary.graphics.form.ItemIndexPaintable_Package;
with org.allbinary.graphics.form.ItemPaintable_Package;
with org.allbinary.graphics.form.ItemPaintableFactory_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.graphics.form.PaintableForm_Package;
with org.allbinary.math.RectangleCollisionUtil_Package;
with org.allbinary.graphics.form.TempHorizontalFormProcessor_Package;
with org.allbinary.graphics.form.TempHorizontalItemIndexDx_Package;
with org.allbinary.graphics.form.VerticalFormProcessor_Package;
with org.allbinary.graphics.form.VerticalItemIndexDx_Package;
with org.allbinary.graphics.form.FormType_Package_References;
with org.allbinary.canvas.Processor_Package; pragma Elaborate (org.allbinary.canvas.Processor_Package);
with org.allbinary.graphics.font.MyFontProcessor_Package; pragma Elaborate (org.allbinary.graphics.font.MyFontProcessor_Package);
with org.allbinary.graphics.font.UpdateMyFontProcessor_Package; pragma Elaborate (org.allbinary.graphics.font.UpdateMyFontProcessor_Package);
with org.allbinary.graphics.form.FormTypeFactory_Package; pragma Elaborate (org.allbinary.graphics.form.FormTypeFactory_Package);
with org.allbinary.graphics.form.HorizontalFormProcessor_Package; pragma Elaborate (org.allbinary.graphics.form.HorizontalFormProcessor_Package);
with org.allbinary.graphics.form.HorizontalItemIndexDx_Package; pragma Elaborate (org.allbinary.graphics.form.HorizontalItemIndexDx_Package);
with org.allbinary.graphics.form.ItemIndexDx_Package; pragma Elaborate (org.allbinary.graphics.form.ItemIndexDx_Package);
with org.allbinary.graphics.form.ScrollSelectionForm_Package; pragma Elaborate (org.allbinary.graphics.form.ScrollSelectionForm_Package);
with org.allbinary.graphics.form.TempHorizontalFormProcessor_Package; pragma Elaborate (org.allbinary.graphics.form.TempHorizontalFormProcessor_Package);
with org.allbinary.graphics.form.TempHorizontalItemIndexDx_Package; pragma Elaborate (org.allbinary.graphics.form.TempHorizontalItemIndexDx_Package);
with org.allbinary.graphics.form.VerticalFormProcessor_Package; pragma Elaborate (org.allbinary.graphics.form.VerticalFormProcessor_Package);
with org.allbinary.graphics.form.VerticalItemIndexDx_Package; pragma Elaborate (org.allbinary.graphics.form.VerticalItemIndexDx_Package);

package body org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package is

   package UpdateMyFontProcessor_Package renames Standard.org.allbinary.graphics.font.UpdateMyFontProcessor_Package;
   subtype Processor_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access;
   function "=" (Left, Right : Processor_Access) return Boolean renames org.allbinary.canvas.Processor_Package_References."=";
   subtype Processor_Access_Array is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array;
   function "=" (Left, Right : Processor_Access_Array) return Boolean renames org.allbinary.canvas.Processor_Package_References."=";
   subtype Processor_Access_Array_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access;
   function "=" (Left, Right : Processor_Access_Array_Access) return Boolean renames org.allbinary.canvas.Processor_Package_References."=";
   subtype Processor_Access_Array_Access_Array is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access_Array;
   function "=" (Left, Right : Processor_Access_Array_Access_Array) return Boolean renames org.allbinary.canvas.Processor_Package_References."=";
   subtype Processor_Access_Array_Access_Array_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Processor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.canvas.Processor_Package_References."=";
   subtype MyFontProcessor_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access;
   function "=" (Left, Right : MyFontProcessor_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array;
   function "=" (Left, Right : MyFontProcessor_Access_Array) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access_Array is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access_Array;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access_Array_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype ItemIndexDx_Access is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access;
   function "=" (Left, Right : ItemIndexDx_Access) return Boolean renames org.allbinary.graphics.form.ItemIndexDx_Package_References."=";
   subtype ItemIndexDx_Access_Array is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access_Array;
   function "=" (Left, Right : ItemIndexDx_Access_Array) return Boolean renames org.allbinary.graphics.form.ItemIndexDx_Package_References."=";
   subtype ItemIndexDx_Access_Array_Access is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access_Array_Access;
   function "=" (Left, Right : ItemIndexDx_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ItemIndexDx_Package_References."=";
   subtype ItemIndexDx_Access_Array_Access_Array is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access_Array_Access_Array;
   function "=" (Left, Right : ItemIndexDx_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.ItemIndexDx_Package_References."=";
   subtype ItemIndexDx_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ItemIndexDx_Package_References.ItemIndexDx_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ItemIndexDx_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ItemIndexDx_Package_References."=";
   subtype ItemPaintableFactory_Access is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access;
   function "=" (Left, Right : ItemPaintableFactory_Access) return Boolean renames org.allbinary.graphics.form.ItemPaintableFactory_Package_References."=";
   subtype ItemPaintableFactory_Access_Array is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access_Array;
   function "=" (Left, Right : ItemPaintableFactory_Access_Array) return Boolean renames org.allbinary.graphics.form.ItemPaintableFactory_Package_References."=";
   subtype ItemPaintableFactory_Access_Array_Access is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access_Array_Access;
   function "=" (Left, Right : ItemPaintableFactory_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ItemPaintableFactory_Package_References."=";
   subtype ItemPaintableFactory_Access_Array_Access_Array is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access_Array_Access_Array;
   function "=" (Left, Right : ItemPaintableFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.ItemPaintableFactory_Package_References."=";
   subtype ItemPaintableFactory_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ItemPaintableFactory_Package_References.ItemPaintableFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ItemPaintableFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.ItemPaintableFactory_Package_References."=";
   subtype FormType_Access is org.allbinary.graphics.form.FormType_Package_References.FormType_Access;
   function "=" (Left, Right : FormType_Access) return Boolean renames org.allbinary.graphics.form.FormType_Package_References."=";
   subtype FormType_Access_Array is org.allbinary.graphics.form.FormType_Package_References.FormType_Access_Array;
   function "=" (Left, Right : FormType_Access_Array) return Boolean renames org.allbinary.graphics.form.FormType_Package_References."=";
   subtype FormType_Access_Array_Access is org.allbinary.graphics.form.FormType_Package_References.FormType_Access_Array_Access;
   function "=" (Left, Right : FormType_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.FormType_Package_References."=";
   subtype FormType_Access_Array_Access_Array is org.allbinary.graphics.form.FormType_Package_References.FormType_Access_Array_Access_Array;
   function "=" (Left, Right : FormType_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.FormType_Package_References."=";
   subtype FormType_Access_Array_Access_Array_Access is org.allbinary.graphics.form.FormType_Package_References.FormType_Access_Array_Access_Array_Access;
   function "=" (Left, Right : FormType_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.FormType_Package_References."=";
   procedure Initialize_Fields (This : in out ScrollCurrentSelectionForm'Class) is
   begin
      null;
      
      This.updateMyFontProcessor := MyFontProcessor_Access (UpdateMyFontProcessor_Package.Create (ScrollCurrentSelectionForm_Access'(This'Unchecked_Access)));
      This.myFontProcessor := This.updateMyFontProcessor;
      This.processor := Processor_Package.getInstance;
      This.preItemIndexDx := ItemIndexDx_Package.getInstance;
      This.dx := 0;
      This.dy := 0;
      This.maxWidth := 0;
   end Initialize_Fields;


   procedure Initialize (This : in out ScrollCurrentSelectionForm'Class; title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; adjustedExtraBorder : Integer; moveForSmallScreen : Boolean; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) is
      formPaintableFactory : constant ItemPaintableFactory_Access := ItemPaintableFactory_Access (formPaintableFactory_Param);
      backgroundBasicColor : constant BasicColor_Access := BasicColor_Access (backgroundBasicColor_Param);
      foregroundBasicColor : constant BasicColor_Access := BasicColor_Access (foregroundBasicColor_Param);
   begin
        ScrollSelectionForm_Package.Initialize (This, title, items, formPaintableFactory, border, adjustedExtraBorder, backgroundBasicColor, foregroundBasicColor);
        Initialize_Fields (This);
        This.moveForSmallScreen := moveForSmallScreen;
   end Initialize;

   function Create (title : Unbounded_String; items : ABCustomItem_Access_Array_Access; formPaintableFactory_Param : access ItemPaintableFactory_Package.ItemPaintableFactory'Class; border : Integer; adjustedExtraBorder : Integer; moveForSmallScreen : Boolean; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return ScrollCurrentSelectionForm_Access is
      This : constant ScrollCurrentSelectionForm_Access := new ScrollCurrentSelectionForm;
   begin
      ScrollCurrentSelectionForm_Package.Initialize (This.all, title, items, formPaintableFactory_Param, border, adjustedExtraBorder, moveForSmallScreen, backgroundBasicColor_Param, foregroundBasicColor_Param);
      return This;
   end Create;

   --  throws Exception
   procedure init (This : in out ScrollCurrentSelectionForm; rectangle_Param : access Rectangle_Package.Rectangle'Class; formType_Param : access FormType_Package.FormType'Class) is
      rectangle : constant Rectangle_Access := Rectangle_Access (rectangle_Param);
      formType : constant FormType_Access := FormType_Access (formType_Param);
      formTypeFactory : FormTypeFactory_Access;
   begin
        ScrollSelectionForm_Package.ScrollSelectionForm (This).init (rectangle, formType);
        formTypeFactory := FormTypeFactory_Package.getInstance;
        if org.allbinary.graphics.form.FormType_Package_References."=" (formType, formTypeFactory.TEMP_HORIZONTAL_FORM) then
            This.processor := Processor_Access (TempHorizontalFormProcessor_Package.Create (ScrollCurrentSelectionForm_Access'(This'Unchecked_Access)));
            This.preItemIndexDx := ItemIndexDx_Access (TempHorizontalItemIndexDx_Package.Create (ScrollCurrentSelectionForm_Access'(This'Unchecked_Access)));
        elsif org.allbinary.graphics.form.FormType_Package_References."=" (formType, formTypeFactory.HORIZONTAL_FORM) then
            This.processor := Processor_Access (HorizontalFormProcessor_Package.Create (ScrollCurrentSelectionForm_Access'(This'Unchecked_Access)));
            This.preItemIndexDx := ItemIndexDx_Access (HorizontalItemIndexDx_Package.Create (ScrollCurrentSelectionForm_Access'(This'Unchecked_Access)));
        elsif org.allbinary.graphics.form.FormType_Package_References."=" (formType, formTypeFactory.VERTICAL_CENTER_FORM) then
            This.processor := Processor_Access (VerticalFormProcessor_Package.Create (ScrollCurrentSelectionForm_Access'(This'Unchecked_Access)));
            This.preItemIndexDx := ItemIndexDx_Access (VerticalItemIndexDx_Package.Create (ScrollCurrentSelectionForm_Access'(This'Unchecked_Access)));
        elsif org.allbinary.graphics.form.FormType_Package_References."=" (formType, formTypeFactory.NULL_FORM_TYPE) then
            null;
        else
            This.logUtil.putF (formTypeFactory.UNK, ScrollCurrentSelectionForm_Access'(This'Unchecked_Access), This.commonStrings.INIT);
        end if;
        This.myFontProcessor := This.updateMyFontProcessor;
   end init;

   procedure updateMeasurement (This : in out ScrollCurrentSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        This.myFontProcessor := MyFontProcessor_Package.getInstance;
   end updateMeasurement;

   procedure processTempHorizontalForm (This : in out ScrollCurrentSelectionForm) is
   begin
        This.dx := ((This.x) - (30)) + ((Java_Shift_Right_Arithmetic (This.rectangle.getWidth, 1)));
        This.dy := This.y;
   end processTempHorizontalForm;

   procedure processHorizontalForm (This : in out ScrollCurrentSelectionForm) is
      size : Integer;
      totalWidth : Integer;
      item : ABCustomItem_Access;
      index : Integer;
      maxTitleHeight : Integer;
   begin
        size := ScrollCurrentSelectionForm'Class (This).size;
        totalWidth := 0;
        item := null;
        for index in 0 .. (size) - 1 loop
            item := ScrollCurrentSelectionForm'Class (This).get (index);
            totalWidth := (totalWidth) + ((item.getMinimumWidth) + (This.border));
        end loop;
        This.dx := ((This.x) + ((Java_Shift_Right_Arithmetic (This.rectangle.getWidth, 1)))) - ((Java_Shift_Right_Arithmetic (totalWidth, 1)));
        This.dy := (This.y) + ((Java_Shift_Right_Arithmetic (This.rectangle.getHeight, 1)));
        if This.moveForSmallScreen then
            maxTitleHeight := 175;
            if (This.dy) < (maxTitleHeight) then
                This.dy := maxTitleHeight;
            end if;
        end if;
   end processHorizontalForm;

   procedure processVerticalForm (This : in out ScrollCurrentSelectionForm) is
      totalHeight : Integer;
      size : Integer;
      item2 : ABCustomItem_Access;
      index : Integer;
      maxTitleHeight : Integer;
   begin
        totalHeight := 0;
        size := ScrollCurrentSelectionForm'Class (This).size;
        item2 := null;
        for index in 0 .. (size) - 1 loop
            item2 := ScrollCurrentSelectionForm'Class (This).get (index);
            if (This.maxWidth) < (item2.getMinimumWidth) then
                This.maxWidth := item2.getMinimumWidth;
            end if;
            totalHeight := (totalHeight) + ((item2.getMinimumHeight) + (This.border));
        end loop;
        This.dx := ((((This.rectangle.getWidth) - (This.maxWidth))) / (2));
        if (ScrollCurrentSelectionForm'Class (This).size) > (0) then
            This.dy := (This.y) + (((((This.rectangle.getHeight) - (totalHeight))) / (2)));
            if This.moveForSmallScreen then
                maxTitleHeight := 175;
                if (This.dy) < (maxTitleHeight) then
                    This.dy := maxTitleHeight;
                end if;
            end if;
        else
            This.dy := This.y;
        end if;
   end processVerticalForm;

   function getXTempHorizontalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer is
      item : constant ABCustomItem_Access := ABCustomItem_Access (item_Param);
   begin
        return ScrollCurrentSelectionForm'Class (This).getDiffX (item);
   end getXTempHorizontalForm;

   function getXHorizontalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer is
      item : constant ABCustomItem_Access := ABCustomItem_Access (item_Param);
   begin
        return 0;
   end getXHorizontalForm;

   function getXVerticalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) return Integer is
      item : constant ABCustomItem_Access := ABCustomItem_Access (item_Param);
   begin
        return (ScrollCurrentSelectionForm'Class (This).getDiffX (item)) + (This.halfBorder);
   end getXVerticalForm;

   function getDiffX (This : in out ScrollCurrentSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class) return Integer is
      item : constant ABCustomItem_Access := ABCustomItem_Access (item_Param);
   begin
        return (Java_Shift_Right_Arithmetic (((This.maxWidth) - (item.getMinimumWidth)), 1));
   end getDiffX;

   function getDx (This : in out ScrollCurrentSelectionForm) return Integer is
   begin
        return This.dx;
   end getDx;

   function getDy (This : in out ScrollCurrentSelectionForm) return Integer is
   begin
        return This.dy;
   end getDy;

   procedure paint (This : in out ScrollCurrentSelectionForm; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
      delta_Id : Integer;
      deltaX : Integer;
      deltaY : Integer;
      size : Integer;
      formTypeFactory : FormTypeFactory_Access;
      item : ABCustomItem_Access;
      diffX : Integer;
      index : Integer;
   begin
        begin
            This.processor.process;
            delta_Id := 0;
            deltaX := ScrollCurrentSelectionForm'Class (This).getDx;
            deltaY := ScrollCurrentSelectionForm'Class (This).getDy;
            size := ScrollCurrentSelectionForm'Class (This).size;
            formTypeFactory := FormTypeFactory_Package.getInstance;
            item := null;
            for index in 0 .. (size) - 1 loop
                item := ScrollCurrentSelectionForm'Class (This).get (index);
                diffX := This.preItemIndexDx.getDx (index, item, This.dx, This.dy);
                if (index) = (ScrollCurrentSelectionForm'Class (This).getSelectedIndex) then
                    delta_Id := ScrollCurrentSelectionForm'Class (This).paintItem (graphics, index, item, (deltaX) + (diffX), deltaY);
                    This.paintable.paint (graphics, index, (deltaX) + (diffX), deltaY);
                else
                    delta_Id := ScrollCurrentSelectionForm'Class (This).paintUnselectedItem (graphics, index, item, (deltaX) + (diffX), deltaY);
                    This.paintable.paint (graphics, index, (deltaX) + (diffX), deltaY);
                end if;
                if org.allbinary.graphics.form.FormType_Package_References."=" (This.formType, formTypeFactory.TEMP_HORIZONTAL_FORM) then
                    null;
                elsif org.allbinary.graphics.form.FormType_Package_References."=" (This.formType, formTypeFactory.HORIZONTAL_FORM) then
                    deltaX := delta_Id;
                elsif org.allbinary.graphics.form.FormType_Package_References."=" (This.formType, formTypeFactory.VERTICAL_CENTER_FORM) then
                    deltaY := delta_Id;
                else
                    Java_Throw (Java_New_Exception ("Exception", formTypeFactory.UNK));
                end if;
            end loop;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, ScrollCurrentSelectionForm_Access'(This'Unchecked_Access), This.canvasStrings.PAINT, e);
                end;
        end;
   end paint;

   procedure getXTempHorizontalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) is
      Java_Result : constant Integer := ScrollCurrentSelectionForm'Class (This).getXTempHorizontalForm (index => index, item_Param => item_Param, dx => dx, dy => dy);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getXTempHorizontalForm;

   procedure getXHorizontalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) is
      Java_Result : constant Integer := ScrollCurrentSelectionForm'Class (This).getXHorizontalForm (index => index, item_Param => item_Param, dx => dx, dy => dy);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getXHorizontalForm;

   procedure getXVerticalForm (This : in out ScrollCurrentSelectionForm; index : Integer; item_Param : access ABCustomItem_Package.ABCustomItem'Class; dx : Integer; dy : Integer) is
      Java_Result : constant Integer := ScrollCurrentSelectionForm'Class (This).getXVerticalForm (index => index, item_Param => item_Param, dx => dx, dy => dy);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getXVerticalForm;

   procedure getDiffX (This : in out ScrollCurrentSelectionForm; item_Param : access ABCustomItem_Package.ABCustomItem'Class) is
      Java_Result : constant Integer := ScrollCurrentSelectionForm'Class (This).getDiffX (item_Param => item_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getDiffX;

end org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package;


