-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
with javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package; pragma Elaborate (javax.microedition.lcdui.Image_Package);

package body javax.microedition.lcdui.NullImage_Package is

   subtype Image_Access is javax.microedition.lcdui.Image_Package_References.Image_Access;
   function "=" (Left, Right : Image_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array is javax.microedition.lcdui.Image_Package_References.Image_Access_Array;
   function "=" (Left, Right : Image_Access_Array) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array;
   function "=" (Left, Right : Image_Access_Array_Access_Array) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array_Access is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   procedure Initialize_Fields (This : in out NullImage'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullImage'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullImage_Access is
      This : constant NullImage_Access := new NullImage;
   begin
      NullImage_Package.Initialize (This.all);
      return This;
   end Create;


begin
   AllBinary_Java.Java_Static_Initializer_Run ("javax.microedition.lcdui.NullImage_Package");
   NULL_IMAGE_ARRAY := new Image_Access_Array'(0 .. (0) - 1 => null);
   NULL_IMAGE := Image_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("javax.microedition.lcdui.NullImage_Package", Java_Static_Initializer_Error);

end javax.microedition.lcdui.NullImage_Package;


