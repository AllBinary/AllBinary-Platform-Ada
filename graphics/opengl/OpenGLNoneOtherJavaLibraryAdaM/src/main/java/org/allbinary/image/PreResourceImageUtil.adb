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


with javax.microedition.khronos.opengles.GL_Package; use javax.microedition.khronos.opengles.GL_Package;
with javax.microedition.khronos.opengles.GL_Package_References;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with javax.microedition.lcdui.Graphics_Package_References;
with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;

package body org.allbinary.image.PreResourceImageUtil_Package is

   subtype GL_Access is Standard.javax.microedition.khronos.opengles.GL_Package_References.GL_Access;
   function "=" (Left, Right : GL_Access) return Boolean renames Standard.javax.microedition.khronos.opengles.GL_Package_References."=";
   subtype GL_Access_Array is Standard.javax.microedition.khronos.opengles.GL_Package_References.GL_Access_Array;
   function "=" (Left, Right : GL_Access_Array) return Boolean renames Standard.javax.microedition.khronos.opengles.GL_Package_References."=";
   subtype GL_Access_Array_Access is Standard.javax.microedition.khronos.opengles.GL_Package_References.GL_Access_Array_Access;
   function "=" (Left, Right : GL_Access_Array_Access) return Boolean renames Standard.javax.microedition.khronos.opengles.GL_Package_References."=";
   subtype GL_Access_Array_Access_Array is Standard.javax.microedition.khronos.opengles.GL_Package_References.GL_Access_Array_Access_Array;
   function "=" (Left, Right : GL_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.khronos.opengles.GL_Package_References."=";
   subtype GL_Access_Array_Access_Array_Access is Standard.javax.microedition.khronos.opengles.GL_Package_References.GL_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GL_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.khronos.opengles.GL_Package_References."=";
   subtype Graphics_Access is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access;
   function "=" (Left, Right : Graphics_Access) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array;
   function "=" (Left, Right : Graphics_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access;
   function "=" (Left, Right : Graphics_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access_Array;
   function "=" (Left, Right : Graphics_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Graphics_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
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
   procedure Initialize_Fields (This : in out PreResourceImageUtil'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out PreResourceImageUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return PreResourceImageUtil_Access is
      This : constant PreResourceImageUtil_Access := new PreResourceImageUtil;
   begin
      PreResourceImageUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return PreResourceImageUtil_Access is
   begin
        return PreResourceImageUtil_Package.instance;
   end getInstance;

   function encapsulate (This : in out PreResourceImageUtil; image_Param : access Image_Package.Image'Class) return Image_Access is
      image : constant Image_Access := Image_Access (image_Param);
   begin
        return image;
   end encapsulate;

   procedure updateGL (This : in out PreResourceImageUtil; gl_Param : access GL_Package.GL'Class; image_Param : access Image_Package.Image'Class) is
      gl : constant GL_Access := GL_Access (gl_Param);
      image : constant Image_Access := Image_Access (image_Param);
   begin
        null;
   end updateGL;

   procedure update (This : in out PreResourceImageUtil; graphics_Param : access Graphics_Package.Graphics'Class; image_Param : access Image_Package.Image'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
      image : constant Image_Access := Image_Access (image_Param);
   begin
        null;
   end update;

   procedure encapsulate (This : in out PreResourceImageUtil; image_Param : access Image_Package.Image'Class) is
      Java_Result : constant Image_Access := PreResourceImageUtil'Class (This).encapsulate (image_Param => image_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end encapsulate;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.image.PreResourceImageUtil_Package");
   instance := PreResourceImageUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.image.PreResourceImageUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.image.PreResourceImageUtil_Package;


