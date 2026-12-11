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


with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.image.opengles.OpenGLImageFactory_Package; use org.allbinary.image.opengles.OpenGLImageFactory_Package;
with org.allbinary.image.opengles.OpenGLImageFactory_Package_References;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.khronos.opengles.GL10_Package;
with javax.microedition.lcdui.Image_Package;
with org.allbinary.image.opengles.OpenGLImageFactory_Package;
with org.allbinary.platform.graphics.PlatformBitmapBase_Package;
with org.allbinary.platform.graphics.PlatformBitmapBaseFactory_Package;
with org.allbinary.platform.opengles.PlatformTextureBaseFactory_Package;
with org.allbinary.image.opengles.OpenGLImageFactory_Package; pragma Elaborate (org.allbinary.image.opengles.OpenGLImageFactory_Package);
with org.allbinary.logic.communication.log.PreLogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.PreLogUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.image.opengles.OpenGLImageSpecificFactory_Package is

   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype OpenGLImageFactory_Access is org.allbinary.image.opengles.OpenGLImageFactory_Package_References.OpenGLImageFactory_Access;
   function "=" (Left, Right : OpenGLImageFactory_Access) return Boolean renames org.allbinary.image.opengles.OpenGLImageFactory_Package_References."=";
   subtype OpenGLImageFactory_Access_Array is org.allbinary.image.opengles.OpenGLImageFactory_Package_References.OpenGLImageFactory_Access_Array;
   function "=" (Left, Right : OpenGLImageFactory_Access_Array) return Boolean renames org.allbinary.image.opengles.OpenGLImageFactory_Package_References."=";
   subtype OpenGLImageFactory_Access_Array_Access is org.allbinary.image.opengles.OpenGLImageFactory_Package_References.OpenGLImageFactory_Access_Array_Access;
   function "=" (Left, Right : OpenGLImageFactory_Access_Array_Access) return Boolean renames org.allbinary.image.opengles.OpenGLImageFactory_Package_References."=";
   subtype OpenGLImageFactory_Access_Array_Access_Array is org.allbinary.image.opengles.OpenGLImageFactory_Package_References.OpenGLImageFactory_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLImageFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.image.opengles.OpenGLImageFactory_Package_References."=";
   subtype OpenGLImageFactory_Access_Array_Access_Array_Access is org.allbinary.image.opengles.OpenGLImageFactory_Package_References.OpenGLImageFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLImageFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.image.opengles.OpenGLImageFactory_Package_References."=";
   procedure Initialize_Fields (This : in out OpenGLImageSpecificFactory'Class) is
   begin
      null;
      This.imageFactory := OpenGLImageFactory_Access (OpenGLImageFactory_Package.NULL_OPENGL_IMAGE_FACTORY);
      This.updating := False;
   end Initialize_Fields;

   procedure Initialize (This : in out OpenGLImageSpecificFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return OpenGLImageSpecificFactory_Access is
      This : constant OpenGLImageSpecificFactory_Access := new OpenGLImageSpecificFactory;
   begin
      OpenGLImageSpecificFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return OpenGLImageSpecificFactory_Access is
   begin
        return OpenGLImageSpecificFactory_Package.instance;
   end getInstance;

   procedure setImageFactory (This : in out OpenGLImageSpecificFactory; imageFactory_Param : access OpenGLImageFactory_Package.OpenGLImageFactory'Class) is
      imageFactory : constant OpenGLImageFactory_Access := OpenGLImageFactory_Access (imageFactory_Param);
   begin
        This.imageFactory := imageFactory;
        PreLogUtil_Package.put (StringMaker_Package.Create.append (To_Unbounded_String ("Selected Image Factory: ")).append (StringUtil_Package.getInstance.toString (This.imageFactory)).toString, OpenGLImageSpecificFactory_Access'(This'Unchecked_Access), To_Unbounded_String ("setImageFactory"));
   end setImageFactory;

   function getImageFactory (This : in out OpenGLImageSpecificFactory) return OpenGLImageFactory_Access is
   begin
        return This.imageFactory;
   end getImageFactory;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.image.opengles.OpenGLImageSpecificFactory_Package");
   instance := OpenGLImageSpecificFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.image.opengles.OpenGLImageSpecificFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.image.opengles.OpenGLImageSpecificFactory_Package;


