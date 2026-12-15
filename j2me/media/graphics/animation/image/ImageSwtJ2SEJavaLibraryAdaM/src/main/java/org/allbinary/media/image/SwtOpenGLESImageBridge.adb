--  Generated Code Do Not Modify


with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
with org.allbinary.graphics.opengles.OpenGLUtil_Package; use org.allbinary.graphics.opengles.OpenGLUtil_Package;
with org.allbinary.graphics.opengles.OpenGLUtil_Package_References;
with org.allbinary.image.opengles.OpenGLESImage_Package; use org.allbinary.image.opengles.OpenGLESImage_Package;
with org.allbinary.image.opengles.OpenGLESImage_Package_References;
with org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package; use org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package;
with org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References;
with org.allbinary.image.opengles.OpenGLESImageProperties_Package;
with org.allbinary.image.opengles.OpenGLESImageTranslate_Package;
with org.allbinary.platform.graphics.PlatformBitmapBase_Package;

package body org.allbinary.media.image.SwtOpenGLESImageBridge_Package is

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
   subtype OpenGLUtil_Access is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access;
   function "=" (Left, Right : OpenGLUtil_Access) return Boolean renames org.allbinary.graphics.opengles.OpenGLUtil_Package_References."=";
   subtype OpenGLUtil_Access_Array is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access_Array;
   function "=" (Left, Right : OpenGLUtil_Access_Array) return Boolean renames org.allbinary.graphics.opengles.OpenGLUtil_Package_References."=";
   subtype OpenGLUtil_Access_Array_Access is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access_Array_Access;
   function "=" (Left, Right : OpenGLUtil_Access_Array_Access) return Boolean renames org.allbinary.graphics.opengles.OpenGLUtil_Package_References."=";
   subtype OpenGLUtil_Access_Array_Access_Array is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.opengles.OpenGLUtil_Package_References."=";
   subtype OpenGLUtil_Access_Array_Access_Array_Access is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.opengles.OpenGLUtil_Package_References."=";
   subtype OpenGLESImage_Access is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access;
   function "=" (Left, Right : OpenGLESImage_Access) return Boolean renames org.allbinary.image.opengles.OpenGLESImage_Package_References."=";
   subtype OpenGLESImage_Access_Array is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access_Array;
   function "=" (Left, Right : OpenGLESImage_Access_Array) return Boolean renames org.allbinary.image.opengles.OpenGLESImage_Package_References."=";
   subtype OpenGLESImage_Access_Array_Access is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access_Array_Access;
   function "=" (Left, Right : OpenGLESImage_Access_Array_Access) return Boolean renames org.allbinary.image.opengles.OpenGLESImage_Package_References."=";
   subtype OpenGLESImage_Access_Array_Access_Array is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLESImage_Access_Array_Access_Array) return Boolean renames org.allbinary.image.opengles.OpenGLESImage_Package_References."=";
   subtype OpenGLESImage_Access_Array_Access_Array_Access is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLESImage_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.image.opengles.OpenGLESImage_Package_References."=";
   subtype OpenGLESImageExclusionUtil_Access is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access;
   function "=" (Left, Right : OpenGLESImageExclusionUtil_Access) return Boolean renames org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References."=";
   subtype OpenGLESImageExclusionUtil_Access_Array is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access_Array;
   function "=" (Left, Right : OpenGLESImageExclusionUtil_Access_Array) return Boolean renames org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References."=";
   subtype OpenGLESImageExclusionUtil_Access_Array_Access is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access_Array_Access;
   function "=" (Left, Right : OpenGLESImageExclusionUtil_Access_Array_Access) return Boolean renames org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References."=";
   subtype OpenGLESImageExclusionUtil_Access_Array_Access_Array is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLESImageExclusionUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References."=";
   subtype OpenGLESImageExclusionUtil_Access_Array_Access_Array_Access is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLESImageExclusionUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References."=";
   procedure Initialize_Fields (This : in out SwtOpenGLESImageBridge'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out SwtOpenGLESImageBridge'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return SwtOpenGLESImageBridge_Access is
      This : constant SwtOpenGLESImageBridge_Access := new SwtOpenGLESImageBridge;
   begin
      SwtOpenGLESImageBridge_Package.Initialize (This.all);
      return This;
   end Create;

   function addImage (util_Param : access OpenGLUtil_Package.OpenGLUtil'Class; image_Param : access Image_Package.Image'Class) return Image_Access is
      util : constant OpenGLUtil_Access := OpenGLUtil_Access (util_Param);
      image : constant Image_Access := Image_Access (image_Param);
   begin
        return util.addImage (image);
   end addImage;

   function isCustomScaling (util_Param : access OpenGLESImageExclusionUtil_Package.OpenGLESImageExclusionUtil'Class; image_Param : access Image_Package.Image'Class) return Boolean is
      util : constant OpenGLESImageExclusionUtil_Access := OpenGLESImageExclusionUtil_Access (util_Param);
      image : constant Image_Access := Image_Access (image_Param);
   begin
        return util.isCustomScaling (image);
   end isCustomScaling;

   function getOpenGLESImage (image_Param : access Image_Package.Image'Class) return OpenGLESImage_Access is
      image : constant Image_Access := Image_Access (image_Param);
   begin
        return OpenGLESImage_Access (image);
   end getOpenGLESImage;

   function getBitmapImage (image_Param : access OpenGLESImage_Package.OpenGLESImage'Class) return Image_Access is
      image : constant OpenGLESImage_Access := OpenGLESImage_Access (image_Param);
   begin
        return image.openGLBitmap.getImage;
   end getBitmapImage;

   function asImage (image_Param : access OpenGLESImage_Package.OpenGLESImage'Class) return Image_Access is
      image : constant OpenGLESImage_Access := OpenGLESImage_Access (image_Param);
   begin
        return Image_Access (image);
   end asImage;

   procedure addImage (util_Param : access OpenGLUtil_Package.OpenGLUtil'Class; image_Param : access Image_Package.Image'Class) is
      Java_Result : constant Image_Access := addImage (util_Param => util_Param, image_Param => image_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end addImage;

   procedure isCustomScaling (util_Param : access OpenGLESImageExclusionUtil_Package.OpenGLESImageExclusionUtil'Class; image_Param : access Image_Package.Image'Class) is
      Java_Result : constant Boolean := isCustomScaling (util_Param => util_Param, image_Param => image_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isCustomScaling;

   procedure getOpenGLESImage (image_Param : access Image_Package.Image'Class) is
      Java_Result : constant OpenGLESImage_Access := getOpenGLESImage (image_Param => image_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getOpenGLESImage;

   procedure getBitmapImage (image_Param : access OpenGLESImage_Package.OpenGLESImage'Class) is
      Java_Result : constant Image_Access := getBitmapImage (image_Param => image_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getBitmapImage;

   procedure asImage (image_Param : access OpenGLESImage_Package.OpenGLESImage'Class) is
      Java_Result : constant Image_Access := asImage (image_Param => image_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end asImage;

end org.allbinary.media.image.SwtOpenGLESImageBridge_Package;


