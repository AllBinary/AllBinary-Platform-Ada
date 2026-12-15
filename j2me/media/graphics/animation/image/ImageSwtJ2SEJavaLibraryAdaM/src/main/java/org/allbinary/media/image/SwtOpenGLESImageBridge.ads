--  Generated Code Do Not Modify

with AllBinary_Java;
limited with org.allbinary.media.image.SwtOpenGLESImageBridge_Package;
package org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References is
   type SwtOpenGLESImageBridge_Access is access all org.allbinary.media.image.SwtOpenGLESImageBridge_Package.SwtOpenGLESImageBridge'Class;
   type SwtOpenGLESImageBridge_Access_Array is array (Natural range <>) of SwtOpenGLESImageBridge_Access;
   type SwtOpenGLESImageBridge_Access_Array_Access is access all SwtOpenGLESImageBridge_Access_Array;
   type SwtOpenGLESImageBridge_Access_Array_Access_Array is array (Natural range <>) of SwtOpenGLESImageBridge_Access_Array_Access;
   type SwtOpenGLESImageBridge_Access_Array_Access_Array_Access is access all SwtOpenGLESImageBridge_Access_Array_Access_Array;
   type SwtOpenGLESImageBridge_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SwtOpenGLESImageBridge_Access_Array_Access;
   end record;
   function Java_Box (Value : SwtOpenGLESImageBridge_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SwtOpenGLESImageBridge_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SwtOpenGLESImageBridge_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SwtOpenGLESImageBridge_Access_Array_Access is (if Value /= null and then Value.all in SwtOpenGLESImageBridge_Access_Array_Object'Class then SwtOpenGLESImageBridge_Access_Array_Object'Class (Value.all).Value else null);
   type SwtOpenGLESImageBridge_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SwtOpenGLESImageBridge_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : SwtOpenGLESImageBridge_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SwtOpenGLESImageBridge_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SwtOpenGLESImageBridge_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SwtOpenGLESImageBridge_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in SwtOpenGLESImageBridge_Access_Array_Access_Array_Object'Class then SwtOpenGLESImageBridge_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References;

with org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
limited with javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
limited with org.allbinary.graphics.opengles.OpenGLUtil_Package;
with org.allbinary.graphics.opengles.OpenGLUtil_Package_References;
limited with org.allbinary.image.opengles.OpenGLESImage_Package;
with org.allbinary.image.opengles.OpenGLESImage_Package_References;
limited with org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package;
with org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References;

package org.allbinary.media.image.SwtOpenGLESImageBridge_Package is

   package Image_Package renames Standard.javax.microedition.lcdui.Image_Package;
   package OpenGLUtil_Package renames Standard.org.allbinary.graphics.opengles.OpenGLUtil_Package;
   package OpenGLESImage_Package renames Standard.org.allbinary.image.opengles.OpenGLESImage_Package;
   package OpenGLESImageExclusionUtil_Package renames Standard.org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package;
   package Reference_Types is
   subtype Image_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access;
   use type Image_Access;
   subtype Image_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array;
   use type Image_Access_Array;
   subtype Image_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access;
   use type Image_Access_Array_Access;
   subtype Image_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array;
   use type Image_Access_Array_Access_Array;
   subtype Image_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array_Access;
   use type Image_Access_Array_Access_Array_Access;
   subtype OpenGLUtil_Access is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access;
   use type OpenGLUtil_Access;
   subtype OpenGLUtil_Access_Array is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access_Array;
   use type OpenGLUtil_Access_Array;
   subtype OpenGLUtil_Access_Array_Access is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access_Array_Access;
   use type OpenGLUtil_Access_Array_Access;
   subtype OpenGLUtil_Access_Array_Access_Array is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access_Array_Access_Array;
   use type OpenGLUtil_Access_Array_Access_Array;
   subtype OpenGLUtil_Access_Array_Access_Array_Access is org.allbinary.graphics.opengles.OpenGLUtil_Package_References.OpenGLUtil_Access_Array_Access_Array_Access;
   use type OpenGLUtil_Access_Array_Access_Array_Access;
   subtype OpenGLESImage_Access is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access;
   use type OpenGLESImage_Access;
   subtype OpenGLESImage_Access_Array is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access_Array;
   use type OpenGLESImage_Access_Array;
   subtype OpenGLESImage_Access_Array_Access is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access_Array_Access;
   use type OpenGLESImage_Access_Array_Access;
   subtype OpenGLESImage_Access_Array_Access_Array is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access_Array_Access_Array;
   use type OpenGLESImage_Access_Array_Access_Array;
   subtype OpenGLESImage_Access_Array_Access_Array_Access is org.allbinary.image.opengles.OpenGLESImage_Package_References.OpenGLESImage_Access_Array_Access_Array_Access;
   use type OpenGLESImage_Access_Array_Access_Array_Access;
   subtype OpenGLESImageExclusionUtil_Access is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access;
   use type OpenGLESImageExclusionUtil_Access;
   subtype OpenGLESImageExclusionUtil_Access_Array is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access_Array;
   use type OpenGLESImageExclusionUtil_Access_Array;
   subtype OpenGLESImageExclusionUtil_Access_Array_Access is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access_Array_Access;
   use type OpenGLESImageExclusionUtil_Access_Array_Access;
   subtype OpenGLESImageExclusionUtil_Access_Array_Access_Array is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access_Array_Access_Array;
   use type OpenGLESImageExclusionUtil_Access_Array_Access_Array;
   subtype OpenGLESImageExclusionUtil_Access_Array_Access_Array_Access is org.allbinary.image.opengles.OpenGLESImageExclusionUtil_Package_References.OpenGLESImageExclusionUtil_Access_Array_Access_Array_Access;
   use type OpenGLESImageExclusionUtil_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype SwtOpenGLESImageBridge_Access is org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.SwtOpenGLESImageBridge_Access;
   function "=" (Left, Right : SwtOpenGLESImageBridge_Access) return Boolean renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References."=";
   subtype SwtOpenGLESImageBridge_Access_Array is org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.SwtOpenGLESImageBridge_Access_Array;
   function "=" (Left, Right : SwtOpenGLESImageBridge_Access_Array) return Boolean renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References."=";
   subtype SwtOpenGLESImageBridge_Access_Array_Access is org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.SwtOpenGLESImageBridge_Access_Array_Access;
   function "=" (Left, Right : SwtOpenGLESImageBridge_Access_Array_Access) return Boolean renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References."=";
   function Java_Box (Value : SwtOpenGLESImageBridge_Access_Array_Access) return Java_Object_Access renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.Java_Box;
   function Java_Unbox_SwtOpenGLESImageBridge_Access_Array (Value : access Java_Object'Class) return SwtOpenGLESImageBridge_Access_Array_Access renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.Java_Unbox_SwtOpenGLESImageBridge_Access_Array;
   subtype SwtOpenGLESImageBridge_Access_Array_Access_Array is org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.SwtOpenGLESImageBridge_Access_Array_Access_Array;
   function "=" (Left, Right : SwtOpenGLESImageBridge_Access_Array_Access_Array) return Boolean renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References."=";
   subtype SwtOpenGLESImageBridge_Access_Array_Access_Array_Access is org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.SwtOpenGLESImageBridge_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SwtOpenGLESImageBridge_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References."=";
   function Java_Box (Value : SwtOpenGLESImageBridge_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.Java_Box;
   function Java_Unbox_SwtOpenGLESImageBridge_Access_Array_Access_Array (Value : access Java_Object'Class) return SwtOpenGLESImageBridge_Access_Array_Access_Array_Access renames org.allbinary.media.image.SwtOpenGLESImageBridge_Package_References.Java_Unbox_SwtOpenGLESImageBridge_Access_Array_Access_Array;

   type SwtOpenGLESImageBridge is new Java_Object with null record;

   procedure Initialize (This : in out SwtOpenGLESImageBridge'Class);
   function Create return SwtOpenGLESImageBridge_Access;
   function addImage (util_Param : access OpenGLUtil_Package.OpenGLUtil'Class; image_Param : access Image_Package.Image'Class) return Image_Access;
   procedure addImage (util_Param : access OpenGLUtil_Package.OpenGLUtil'Class; image_Param : access Image_Package.Image'Class);
   function isCustomScaling (util_Param : access OpenGLESImageExclusionUtil_Package.OpenGLESImageExclusionUtil'Class; image_Param : access Image_Package.Image'Class) return Boolean;
   procedure isCustomScaling (util_Param : access OpenGLESImageExclusionUtil_Package.OpenGLESImageExclusionUtil'Class; image_Param : access Image_Package.Image'Class);
   function getOpenGLESImage (image_Param : access Image_Package.Image'Class) return OpenGLESImage_Access;
   procedure getOpenGLESImage (image_Param : access Image_Package.Image'Class);
   function getBitmapImage (image_Param : access OpenGLESImage_Package.OpenGLESImage'Class) return Image_Access;
   procedure getBitmapImage (image_Param : access OpenGLESImage_Package.OpenGLESImage'Class);
   function asImage (image_Param : access OpenGLESImage_Package.OpenGLESImage'Class) return Image_Access;
   procedure asImage (image_Param : access OpenGLESImage_Package.OpenGLESImage'Class);

end org.allbinary.media.image.SwtOpenGLESImageBridge_Package;


