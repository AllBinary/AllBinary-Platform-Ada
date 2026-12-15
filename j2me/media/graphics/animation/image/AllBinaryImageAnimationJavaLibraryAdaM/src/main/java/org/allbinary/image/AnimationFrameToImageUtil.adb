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
with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
with org.allbinary.animation.Animation_Package; use org.allbinary.animation.Animation_Package;
with org.allbinary.animation.Animation_Package_References;
with org.allbinary.image.GameFeatureImageCacheFactory_Package; use org.allbinary.image.GameFeatureImageCacheFactory_Package;
with org.allbinary.image.GameFeatureImageCacheFactory_Package;
with org.allbinary.image.ImageCache_Package;
with org.allbinary.image.ImageCacheBase_Package;
with org.allbinary.image.GameFeatureImageCacheFactory_Package; pragma Elaborate (org.allbinary.image.GameFeatureImageCacheFactory_Package);

package body org.allbinary.image.AnimationFrameToImageUtil_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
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
   subtype Animation_Access is org.allbinary.animation.Animation_Package_References.Animation_Access;
   function "=" (Left, Right : Animation_Access) return Boolean renames org.allbinary.animation.Animation_Package_References."=";
   subtype Animation_Access_Array is org.allbinary.animation.Animation_Package_References.Animation_Access_Array;
   function "=" (Left, Right : Animation_Access_Array) return Boolean renames org.allbinary.animation.Animation_Package_References."=";
   subtype Animation_Access_Array_Access is org.allbinary.animation.Animation_Package_References.Animation_Access_Array_Access;
   function "=" (Left, Right : Animation_Access_Array_Access) return Boolean renames org.allbinary.animation.Animation_Package_References."=";
   subtype Animation_Access_Array_Access_Array is org.allbinary.animation.Animation_Package_References.Animation_Access_Array_Access_Array;
   function "=" (Left, Right : Animation_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.Animation_Package_References."=";
   subtype Animation_Access_Array_Access_Array_Access is org.allbinary.animation.Animation_Package_References.Animation_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Animation_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.Animation_Package_References."=";
   procedure Initialize_Fields (This : in out AnimationFrameToImageUtil'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out AnimationFrameToImageUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return AnimationFrameToImageUtil_Access is
      This : constant AnimationFrameToImageUtil_Access := new AnimationFrameToImageUtil;
   begin
      AnimationFrameToImageUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return AnimationFrameToImageUtil_Access is
   begin
        return AnimationFrameToImageUtil_Package.instance;
   end getInstance;

   --  throws Exception
   function getInstanceTranslate (This : in out AnimationFrameToImageUtil; width : Integer; height : Integer; animationInterface_Param : access Animation_Package.Animation'Class) return Image_Access is
      animationInterface : constant Animation_Access := Animation_Access (animationInterface_Param);
      image : Image_Access;
      graphics : Graphics_Access;
      tranlateX : Integer;
      tranlateY : Integer;
   begin
        image := GameFeatureImageCacheFactory_Package.getInstance.get (To_Unbounded_String (Ada.Tags.Expanded_Name (AnimationFrameToImageUtil_Package.instance.all'Tag)), (Java_Shift_Right_Arithmetic (((width) * (3)), 1)), (Java_Shift_Right_Arithmetic (((height) * (3)), 1)));
        graphics := image.getGraphics;
        tranlateX := (Java_Shift_Right_Arithmetic (width, 2));
        tranlateY := (Java_Shift_Right_Arithmetic (height, 2));
        graphics.translate (tranlateX, tranlateY);
        animationInterface.paintXY (graphics, 0, 0);
        graphics.translate (-(tranlateX), -(tranlateY));
        return image;
   end getInstanceTranslate;

   --  throws Exception
   function getInstanceWH (This : in out AnimationFrameToImageUtil; width : Integer; height : Integer; animationInterface_Param : access Animation_Package.Animation'Class) return Image_Access is
      animationInterface : constant Animation_Access := Animation_Access (animationInterface_Param);
      image : Image_Access;
      graphics : Graphics_Access;
   begin
        image := GameFeatureImageCacheFactory_Package.getInstance.get (To_Unbounded_String (Ada.Tags.Expanded_Name (AnimationFrameToImageUtil_Package.instance.all'Tag)), width, height);
        graphics := image.getGraphics;
        animationInterface.paintXY (graphics, 0, 0);
        return image;
   end getInstanceWH;

   procedure getInstanceTranslate (This : in out AnimationFrameToImageUtil; width : Integer; height : Integer; animationInterface_Param : access Animation_Package.Animation'Class) is
      Java_Result : constant Image_Access := AnimationFrameToImageUtil'Class (This).getInstanceTranslate (width => width, height => height, animationInterface_Param => animationInterface_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstanceTranslate;

   procedure getInstanceWH (This : in out AnimationFrameToImageUtil; width : Integer; height : Integer; animationInterface_Param : access Animation_Package.Animation'Class) is
      Java_Result : constant Image_Access := AnimationFrameToImageUtil'Class (This).getInstanceWH (width => width, height => height, animationInterface_Param => animationInterface_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstanceWH;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.image.AnimationFrameToImageUtil_Package");
   instance := AnimationFrameToImageUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.image.AnimationFrameToImageUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.image.AnimationFrameToImageUtil_Package;


