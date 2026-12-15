--
-- AllBinary Open License Version 1
-- Copyright (c) 2023 AllBinary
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


with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
with javax.microedition.lcdui.Image_Package; pragma Elaborate (javax.microedition.lcdui.Image_Package);

package body org.allbinary.media.image.ImageJ2MEScaleUtil_Package is

   subtype Image_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access;
   function "=" (Left, Right : Image_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array;
   function "=" (Left, Right : Image_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array;
   function "=" (Left, Right : Image_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   procedure Initialize_Fields (This : in out ImageJ2MEScaleUtil'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return ImageJ2MEScaleUtil_Access is
   begin
        return ImageJ2MEScaleUtil_Package.instance;
   end getInstance;

   procedure Initialize (This : in out ImageJ2MEScaleUtil'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return ImageJ2MEScaleUtil_Access is
      This : constant ImageJ2MEScaleUtil_Access := new ImageJ2MEScaleUtil;
   begin
      ImageJ2MEScaleUtil_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   function scaleArray (This : in out ImageJ2MEScaleUtil; images : Image_Access_Array_Access; width : Integer; height : Integer) return Image_Access_Array_Access is
      scaledImages : Image_Access_Array_Access;
      index : Integer;
   begin
        scaledImages := new Image_Access_Array'(0 .. (images'Length) - 1 => null);
        index := images'Length;
        while (Java_Pre_Decrement (index)) >= (0) loop
            scaledImages (index) := ImageJ2MEScaleUtil'Class (This).scale (images (index), width, height);
        end loop;
        return scaledImages;
   end scaleArray;

   --  throws Exception
   function scale (This : in out ImageJ2MEScaleUtil; image_Param : access Image_Package.Image'Class; width : Integer; height : Integer) return Image_Access is
      image : constant Image_Access := Image_Access (image_Param);
      sourceWidth : Integer;
      sourceHeight : Integer;
      originalData : Integer_Array_Access;
      scaledData : Integer_Array_Access;
      heightRatioFactor : Integer;
      widthRatioFactor : Integer;
      scaledIndex : Integer;
      dx : Integer;
      dy : Integer;
      index2 : Integer;
      index : Integer;
      scaledImage : Image_Access;
   begin
        sourceWidth := image.getWidth;
        sourceHeight := image.getHeight;
        originalData := new Integer_Array'(0 .. ((image.getWidth) * (image.getHeight)) - 1 => 0);
        image.getRGB (originalData, 0, image.getWidth, 0, 0, image.getWidth, image.getHeight);
        scaledData := new Integer_Array'(0 .. ((width) * (height)) - 1 => 0);
        heightRatioFactor := (((8) * (sourceHeight))) / (height);
        widthRatioFactor := (((8) * (sourceWidth))) / (width);
        scaledIndex := (scaledData'Length) - (1);
        dx := 0;
        dy := 0;
        index := height;
        while (Java_Pre_Decrement (index)) >= (0) loop
            dy := Java_Shift_Right_Arithmetic (((index) * (heightRatioFactor)), 3);
            index2 := width;
            while (Java_Pre_Decrement (index2)) >= (0) loop
                dx := Java_Shift_Right_Arithmetic (((index2) * (widthRatioFactor)), 3);
                scaledData (Java_Post_Decrement (scaledIndex)) := originalData ((((sourceWidth) * (dy))) + (dx));
            end loop;
        end loop;
        scaledImage := Image_Package.createRGBImage (scaledData, width, height, True);
        return scaledImage;
   end scale;

   procedure scaleArray (This : in out ImageJ2MEScaleUtil; images : Image_Access_Array_Access; width : Integer; height : Integer) is
      Java_Result : constant Image_Access_Array_Access := ImageJ2MEScaleUtil'Class (This).scaleArray (images => images, width => width, height => height);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end scaleArray;

   procedure scale (This : in out ImageJ2MEScaleUtil; image_Param : access Image_Package.Image'Class; width : Integer; height : Integer) is
      Java_Result : constant Image_Access := ImageJ2MEScaleUtil'Class (This).scale (image_Param => image_Param, width => width, height => height);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end scale;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.media.image.ImageJ2MEScaleUtil_Package");
   instance := ImageJ2MEScaleUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.media.image.ImageJ2MEScaleUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.media.image.ImageJ2MEScaleUtil_Package;


