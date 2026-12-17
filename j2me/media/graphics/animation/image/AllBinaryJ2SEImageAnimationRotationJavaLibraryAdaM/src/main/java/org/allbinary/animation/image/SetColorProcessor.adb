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
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.media.image.ImageModifierUtil_Package; use org.allbinary.media.image.ImageModifierUtil_Package;
with org.eclipse.swt.graphics.Resource_Package;
with org.allbinary.animation.image.ModifierBaseProcessor_Package; pragma Elaborate (org.allbinary.animation.image.ModifierBaseProcessor_Package);

package body org.allbinary.animation.image.SetColorProcessor_Package is

   procedure Initialize_Fields (This : in out SetColorProcessor'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out SetColorProcessor'Class) is
   begin
      ModifierBaseProcessor_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return SetColorProcessor_Access is
      This : constant SetColorProcessor_Access := new SetColorProcessor;
   begin
      SetColorProcessor_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return SetColorProcessor_Access is
   begin
        return SetColorProcessor_Package.instanceC;
   end getInstance;

   procedure updateColor (This : in out SetColorProcessor; imageModifierUtil_Param : access ImageModifierUtil_Package.ImageModifierUtil'Class; originalImage_Param : access Image_Package.Image'Class; imageToShow_Param : access Image_Package.Image'Class; index : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class) is
      imageModifierUtil : constant ImageModifierUtil_Access := ImageModifierUtil_Access (imageModifierUtil_Param);
      originalImage : constant Image_Access := Image_Access (originalImage_Param);
      imageToShow : constant Image_Access := Image_Access (imageToShow_Param);
      basicColor : constant BasicColor_Access := BasicColor_Access (basicColor_Param);
   begin
        imageModifierUtil.setColor (originalImage, imageToShow, index, basicColor);
   end updateColor;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.animation.image.SetColorProcessor_Package");
   instanceC := SetColorProcessor_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.animation.image.SetColorProcessor_Package", Java_Static_Initializer_Error);

end org.allbinary.animation.image.SetColorProcessor_Package;


