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


with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
with org.allbinary.game.configuration.feature.Features_Package; use org.allbinary.game.configuration.feature.Features_Package;
with org.allbinary.game.configuration.feature.Features_Package_References;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColor_Package_References;
with org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package; use org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package;
with org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package; use org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package;
with org.allbinary.image.opengles.OpenGLESImage_Package; use org.allbinary.image.opengles.OpenGLESImage_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.eclipse.swt.graphics.ImageData_Package; use org.eclipse.swt.graphics.ImageData_Package;
with org.microemu.device.swt.SwtImmutableImage_Package; use org.microemu.device.swt.SwtImmutableImage_Package;
with org.microemu.device.swt.SwtMutableImage_Package; use org.microemu.device.swt.SwtMutableImage_Package;
with org.allbinary.media.image.ImageCopyUtil_Package; use org.allbinary.media.image.ImageCopyUtil_Package;
with org.allbinary.media.image.ImageCopyUtil_Package_References;
with org.allbinary.media.image.SwtOpenGLESImageBridge_Package; use org.allbinary.media.image.SwtOpenGLESImageBridge_Package;
with org.eclipse.swt.graphics.Image_Package;
with org.eclipse.swt.graphics.Image_Package_References; use type org.eclipse.swt.graphics.Image_Package_References.Image_Access;
with org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.game.configuration.feature.GameFeatureFactory_Package;
with org.allbinary.media.image.ImageCopyUtil_Package;
with org.microemu.device.MutableImage_Package;
with org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package;
with org.allbinary.image.opengles.OpenGLESImageProcessor_Package;
with org.allbinary.image.opengles.OpenGLESImageProperties_Package;
with org.allbinary.image.opengles.OpenGLESImageTranslate_Package;
with org.allbinary.graphics.opengles.OpenGLFeature_Package;
with org.allbinary.graphics.opengles.OpenGLUtil_Package;
with org.allbinary.platform.graphics.PlatformBitmapBase_Package;
with org.eclipse.swt.graphics.Resource_Package;
with org.allbinary.media.image.SwtOpenGLESImageBridge_Package;
with org.allbinary.game.configuration.feature.Features_Package; pragma Elaborate (org.allbinary.game.configuration.feature.Features_Package);
with org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package; pragma Elaborate (org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package);
with org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package; pragma Elaborate (org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package);
with org.allbinary.image.opengles.OpenGLESImage_Package; pragma Elaborate (org.allbinary.image.opengles.OpenGLESImage_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.communication.log.PreLogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.PreLogUtil_Package);
with org.allbinary.media.image.ImageCopyUtil_Package; pragma Elaborate (org.allbinary.media.image.ImageCopyUtil_Package);
with org.allbinary.media.image.SwtOpenGLESImageBridge_Package; pragma Elaborate (org.allbinary.media.image.SwtOpenGLESImageBridge_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.media.image.ImageModifierUtil_Package is

   package OpenGLFeatureFactory_Package renames Standard.org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package;
   package ModifierOpenGLESImageProcessor_Package renames Standard.org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package;
   package OpenGLESImage_Package renames Standard.org.allbinary.image.opengles.OpenGLESImage_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package ImageData_Package renames Standard.org.eclipse.swt.graphics.ImageData_Package;
   package SwtImmutableImage_Package renames Standard.org.microemu.device.swt.SwtImmutableImage_Package;
   package SwtMutableImage_Package renames Standard.org.microemu.device.swt.SwtMutableImage_Package;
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
   subtype Features_Access is org.allbinary.game.configuration.feature.Features_Package_References.Features_Access;
   function "=" (Left, Right : Features_Access) return Boolean renames org.allbinary.game.configuration.feature.Features_Package_References."=";
   subtype Features_Access_Array is org.allbinary.game.configuration.feature.Features_Package_References.Features_Access_Array;
   function "=" (Left, Right : Features_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.Features_Package_References."=";
   subtype Features_Access_Array_Access is org.allbinary.game.configuration.feature.Features_Package_References.Features_Access_Array_Access;
   function "=" (Left, Right : Features_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.Features_Package_References."=";
   subtype Features_Access_Array_Access_Array is org.allbinary.game.configuration.feature.Features_Package_References.Features_Access_Array_Access_Array;
   function "=" (Left, Right : Features_Access_Array_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.Features_Package_References."=";
   subtype Features_Access_Array_Access_Array_Access is org.allbinary.game.configuration.feature.Features_Package_References.Features_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Features_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.Features_Package_References."=";
   subtype BasicColor_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access;
   function "=" (Left, Right : BasicColor_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype ImageCopyUtil_Access is org.allbinary.media.image.ImageCopyUtil_Package_References.ImageCopyUtil_Access;
   function "=" (Left, Right : ImageCopyUtil_Access) return Boolean renames org.allbinary.media.image.ImageCopyUtil_Package_References."=";
   subtype ImageCopyUtil_Access_Array is org.allbinary.media.image.ImageCopyUtil_Package_References.ImageCopyUtil_Access_Array;
   function "=" (Left, Right : ImageCopyUtil_Access_Array) return Boolean renames org.allbinary.media.image.ImageCopyUtil_Package_References."=";
   subtype ImageCopyUtil_Access_Array_Access is org.allbinary.media.image.ImageCopyUtil_Package_References.ImageCopyUtil_Access_Array_Access;
   function "=" (Left, Right : ImageCopyUtil_Access_Array_Access) return Boolean renames org.allbinary.media.image.ImageCopyUtil_Package_References."=";
   subtype ImageCopyUtil_Access_Array_Access_Array is org.allbinary.media.image.ImageCopyUtil_Package_References.ImageCopyUtil_Access_Array_Access_Array;
   function "=" (Left, Right : ImageCopyUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.media.image.ImageCopyUtil_Package_References."=";
   subtype ImageCopyUtil_Access_Array_Access_Array_Access is org.allbinary.media.image.ImageCopyUtil_Package_References.ImageCopyUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ImageCopyUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.image.ImageCopyUtil_Package_References."=";
   procedure Initialize_Fields (This : in out ImageModifierUtil'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.imageCopyUtil := ImageCopyUtil_Package.getInstance;
      This.features := Features_Package.getInstance;
   end Initialize_Fields;

   procedure Initialize (This : in out ImageModifierUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return ImageModifierUtil_Access is
      This : constant ImageModifierUtil_Access := new ImageModifierUtil;
   begin
      ImageModifierUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstanceOrCreate return ImageModifierUtil_Access is
   begin
        return ImageModifierUtil_Package.instance;
   end getInstanceOrCreate;

   procedure setBasicColorP (This : in out ImageModifierUtil; basicColor_Param : access BasicColor_Package.BasicColor'Class) is
      basicColor : constant BasicColor_Access := BasicColor_Access (basicColor_Param);
   begin
        null;
   end setBasicColorP;

   procedure setColor (This : in out ImageModifierUtil; unusedOriginalImage_Param : access Image_Package.Image'Class; image_Param : access Image_Package.Image'Class; imageIndex : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class) is
      unusedOriginalImage : constant Image_Access := Image_Access (unusedOriginalImage_Param);
      image : constant Image_Access := Image_Access (image_Param);
      basicColor : constant BasicColor_Access := BasicColor_Access (basicColor_Param);
      newBufferedImage : Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access;
      swtImage : SwtImmutableImage_Access;
      swtImage_2 : SwtMutableImage_Access;
      r : Short_Integer;
      g : Short_Integer;
      b : Short_Integer;
      width : Integer;
      height : Integer;
      imageData : ImageData_Access;
      rx : Integer;
      gx : Integer;
      bx : Integer;
      index3 : Integer;
      index2 : Integer;
      index : Integer;
   begin
        newBufferedImage := null;
        if image.isMutable then
            swtImage_2 := SwtMutableImage_Access (image);
            newBufferedImage := Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access (swtImage_2.getImage);
        else
            swtImage := SwtImmutableImage_Access (image);
            newBufferedImage := Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access (swtImage.getImage);
        end if;
        r := basicColor.red;
        g := basicColor.green;
        b := basicColor.blue;
        width := image.getWidth;
        height := image.getHeight;
        imageData := newBufferedImage.getImageData;
        if (imageData.depth) = (24) then
            rx := 0;
            gx := 0;
            bx := 0;
            index3 := 0;
            for index in 0 .. (width) - 1 loop
                for index2 in 0 .. (height) - 1 loop
                    index3 := (((index2) * (imageData.bytesPerLine))) + (((index) * (4)));
                    rx := Java_Shift_Left ((Java_And (Integer (Integer (imageData.data (index3))), 16#FF#)), 16);
                    gx := Java_Shift_Left ((Java_And (Integer (Integer (imageData.data ((index3) + (1)))), 16#FF#)), 8);
                    bx := (Java_And (Integer (Integer (imageData.data ((index3) + (2)))), 16#FF#));
                    if (((rx) /= (0)) or else ((gx) /= (0))) or else ((bx) /= (0)) then
                        imageData.data (index3) := Short_Short_Integer (r);
                        imageData.data ((index3) + (1)) := Short_Short_Integer (g);
                        imageData.data ((index3) + (2)) := Short_Short_Integer (b);
                    end if;
                end loop;
            end loop;
        end if;
   end setColor;

   procedure changeColor (This : in out ImageModifierUtil; unusedOriginalImage_Param : access Image_Package.Image'Class; image_Param : access Image_Package.Image'Class; imageIndex : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class) is
      unusedOriginalImage : constant Image_Access := Image_Access (unusedOriginalImage_Param);
      image : constant Image_Access := Image_Access (image_Param);
      basicColor : constant BasicColor_Access := BasicColor_Access (basicColor_Param);
      openGLESImage : OpenGLESImage_Access;
      newBufferedImage : Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access;
      swtImage : SwtImmutableImage_Access;
      swtImage_2 : SwtMutableImage_Access;
      MAX : Float;
      r : Float;
      g : Float;
      b : Float;
      rx : Integer;
      gx : Integer;
      bx : Integer;
      imageData : ImageData_Access;
      size : Integer;
      index : Integer;
   begin
        if This.features.isFeature (OpenGLFeatureFactory_Package.getInstance.OPENGL) then
            if (image.getType) >= (OpenGLESImage_Package.TYPE_Id) then
                openGLESImage := SwtOpenGLESImageBridge_Package.getOpenGLESImage (image);
                openGLESImage.imageProcessor := org.allbinary.image.opengles.OpenGLESImageProcessor_Package.OpenGLESImageProcessor_Access (ModifierOpenGLESImageProcessor_Package.getInstance);
                openGLESImage.openGLESImageProperties.redf := basicColor.getRedComponent;
                openGLESImage.openGLESImageProperties.greenf := basicColor.getGreenComponent;
                openGLESImage.openGLESImageProperties.bluef := basicColor.getBlueComponent;
                return;
            end if;
        end if;
        newBufferedImage := null;
        if image.isMutable then
            swtImage_2 := SwtMutableImage_Access (image);
            newBufferedImage := Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access (swtImage_2.getImage);
        else
            swtImage := SwtImmutableImage_Access (image);
            newBufferedImage := Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access (swtImage.getImage);
        end if;
        MAX := 255.0;
        r := ((Float (basicColor.red))) / (MAX);
        g := ((Float (basicColor.green))) / (MAX);
        b := ((Float (basicColor.blue))) / (MAX);
        rx := 0;
        gx := 0;
        bx := 0;
        imageData := newBufferedImage.getImageData;
        if (imageData.depth) = (24) then
            size := imageData.data'Length;
            index := 0;
            while (index) < (size) loop
                rx := Java_Shift_Left ((Java_And (Integer (Integer (imageData.data (index))), 16#FF#)), 16);
                gx := Java_Shift_Left ((Java_And (Integer (Integer (imageData.data ((index) + (1)))), 16#FF#)), 8);
                bx := (Java_And (Integer (Integer (imageData.data ((index) + (2)))), 16#FF#));
                rx := Integer ((Float (rx)) * (r));
                gx := Integer ((Float (gx)) * (g));
                bx := Integer ((Float (bx)) * (b));
                imageData.data (index) := Java_To_Byte (Long_Long_Integer (rx));
                imageData.data ((index) + (1)) := Java_To_Byte (Long_Long_Integer (gx));
                imageData.data ((index) + (2)) := Java_To_Byte (Long_Long_Integer (bx));
                index := (index) + (4);
            end loop;
        end if;
   end changeColor;

   procedure setAlpha (This : in out ImageModifierUtil; unusedOriginalImage_Param : access Image_Package.Image'Class; image_Param : access Image_Package.Image'Class; imageIndex : Integer; alphaInt : Integer) is
      unusedOriginalImage : constant Image_Access := Image_Access (unusedOriginalImage_Param);
      image : constant Image_Access := Image_Access (image_Param);
      openGLESImage : OpenGLESImage_Access;
   begin
        if This.features.isFeature (OpenGLFeatureFactory_Package.getInstance.OPENGL) then
            if (image.getType) >= (OpenGLESImage_Package.TYPE_Id) then
                openGLESImage := SwtOpenGLESImageBridge_Package.getOpenGLESImage (image);
                openGLESImage.imageProcessor := org.allbinary.image.opengles.OpenGLESImageProcessor_Package.OpenGLESImageProcessor_Access (ModifierOpenGLESImageProcessor_Package.getInstance);
                openGLESImage.openGLESImageProperties.alphaf := ((Float (alphaInt))) / (255.0);
                return;
            end if;
        end if;
        ImageModifierUtil'Class (This).setAlphaSWT (image, alphaInt);
   end setAlpha;

   procedure setAlphaSWT (This : in out ImageModifierUtil; image_Param : access Image_Package.Image'Class; alphaInt : Integer) is
      image : constant Image_Access := Image_Access (image_Param);
      alpha : Short_Short_Integer;
      newBufferedImage : Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access;
      swtImage : SwtImmutableImage_Access;
      swtImage_2 : SwtMutableImage_Access;
   begin
        alpha := Java_To_Byte (Long_Long_Integer (alphaInt));
        newBufferedImage := null;
        if image.isMutable then
            swtImage_2 := SwtMutableImage_Access (image);
            newBufferedImage := Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access (swtImage_2.getImage);
        else
            swtImage := SwtImmutableImage_Access (image);
            newBufferedImage := Standard.org.eclipse.swt.graphics.Image_Package_References.Image_Access (swtImage.getImage);
        end if;
        newBufferedImage.getImageData.alpha := Integer (Integer (alpha));
   end setAlphaSWT;

   function getImageArray (This : in out ImageModifierUtil; originalImageArray : Image_Access_Array_Access) return Image_Access_Array_Access is
      newImageArray : Image_Access_Array_Access;
      size : Integer;
      originalImage : Image_Access;
      image : Image_Access;
      index : Integer;
      commonStrings : CommonStrings_Access;
   begin
        begin
            newImageArray := new Image_Access_Array'(0 .. (originalImageArray'Length) - 1 => null);
            size := newImageArray'Length;
            originalImage := null;
            for index in 0 .. (size) - 1 loop
                originalImage := originalImageArray (index);
                image := This.imageCopyUtil.createImage (originalImage);
                newImageArray (index) := image;
            end loop;
            return newImageArray;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            PreLogUtil_Package.putOE (commonStrings.EXCEPTION_Id, ImageModifierUtil_Access'(This'Unchecked_Access), To_Unbounded_String ("getImageArray"), e);
            return originalImageArray;
                end;
        end;
   end getImageArray;

   procedure handleImage (This : in out ImageModifierUtil; imageArray : Image_Access_Array_Access; index : Integer; image_Param : access Image_Package.Image'Class) is
      image : constant Image_Access := Image_Access (image_Param);
   begin
        null;
   end handleImage;

   procedure reset (This : in out ImageModifierUtil) is
   begin
        null;
   end reset;

   procedure getImageArray (This : in out ImageModifierUtil; originalImageArray : Image_Access_Array_Access) is
      Java_Result : constant Image_Access_Array_Access := ImageModifierUtil'Class (This).getImageArray (originalImageArray => originalImageArray);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getImageArray;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.media.image.ImageModifierUtil_Package");
   instance := ImageModifierUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.media.image.ImageModifierUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.media.image.ImageModifierUtil_Package;


