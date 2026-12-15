--  Generated Code Do Not Modify


with java.io.InputStream_Package; use java.io.InputStream_Package;
with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.platform.graphics.PlatformBitmapBase_Package; use org.allbinary.platform.graphics.PlatformBitmapBase_Package;
with org.allbinary.platform.graphics.PlatformBitmapBase_Package_References;
with org.allbinary.platform.graphics.PlatformBitmapBaseFactory_Package; use org.allbinary.platform.graphics.PlatformBitmapBaseFactory_Package;
with org.allbinary.graphics.OpenGLBitmapConfig_Package; use org.allbinary.graphics.OpenGLBitmapConfig_Package;
with org.allbinary.graphics.OpenGLBitmapConfig_Package_References;
with org.allbinary.graphics.OpenGLBitmap_Package; use org.allbinary.graphics.OpenGLBitmap_Package;
with org.allbinary.graphics.OpenGLBitmap_Package_References;
with org.allbinary.graphics.OpenGLBitmap_Package;
with org.allbinary.graphics.OpenGLBitmapConfig_Package;
with org.allbinary.graphics.OpenGLBitmap_Package; pragma Elaborate (org.allbinary.graphics.OpenGLBitmap_Package);
with org.allbinary.graphics.OpenGLBitmapConfig_Package; pragma Elaborate (org.allbinary.graphics.OpenGLBitmapConfig_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.platform.graphics.PlatformBitmapBaseFactory_Package; pragma Elaborate (org.allbinary.platform.graphics.PlatformBitmapBaseFactory_Package);

package body org.allbinary.graphics.OpenGLBitmapFactory_Package is

   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   subtype PlatformBitmapBase_Access is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access;
   function "=" (Left, Right : PlatformBitmapBase_Access) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype PlatformBitmapBase_Access_Array is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access_Array;
   function "=" (Left, Right : PlatformBitmapBase_Access_Array) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype PlatformBitmapBase_Access_Array_Access is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access_Array_Access;
   function "=" (Left, Right : PlatformBitmapBase_Access_Array_Access) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype PlatformBitmapBase_Access_Array_Access_Array is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access_Array_Access_Array;
   function "=" (Left, Right : PlatformBitmapBase_Access_Array_Access_Array) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype PlatformBitmapBase_Access_Array_Access_Array_Access is org.allbinary.platform.graphics.PlatformBitmapBase_Package_References.PlatformBitmapBase_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PlatformBitmapBase_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.platform.graphics.PlatformBitmapBase_Package_References."=";
   subtype OpenGLBitmapConfig_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array_Access_Array is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array_Access_Array_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmap_Access is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access;
   function "=" (Left, Right : OpenGLBitmap_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   subtype OpenGLBitmap_Access_Array is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access_Array;
   function "=" (Left, Right : OpenGLBitmap_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   subtype OpenGLBitmap_Access_Array_Access is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmap_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   subtype OpenGLBitmap_Access_Array_Access_Array is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLBitmap_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   subtype OpenGLBitmap_Access_Array_Access_Array_Access is org.allbinary.graphics.OpenGLBitmap_Package_References.OpenGLBitmap_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmap_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmap_Package_References."=";
   procedure Initialize_Fields (This : in out OpenGLBitmapFactory'Class) is
   begin
      null;
      This.ARGB_8888 := OpenGLBitmapConfig_Package.Create (NullUtil_Package.getInstance.NULL_OBJECT);
   end Initialize_Fields;

   procedure Initialize (This : in out OpenGLBitmapFactory'Class) is
   begin
      PlatformBitmapBaseFactory_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return OpenGLBitmapFactory_Access is
      This : constant OpenGLBitmapFactory_Access := new OpenGLBitmapFactory;
   begin
      OpenGLBitmapFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return OpenGLBitmapFactory_Access is
   begin
        return OpenGLBitmapFactory_Package.instance;
   end getInstance;

   function createBitmap (This : in out OpenGLBitmapFactory; width : Integer; height : Integer; config_Param : access OpenGLBitmapConfig_Package.OpenGLBitmapConfig'Class) return OpenGLBitmap_Access is
      config : constant OpenGLBitmapConfig_Access := OpenGLBitmapConfig_Access (config_Param);
   begin
        return OpenGLBitmap_Package.Create (NullUtil_Package.getInstance.NULL_OBJECT);
   end createBitmap;

   --  throws IOException
   function decodeStream (This : in out OpenGLBitmapFactory; inputStream_Param : access InputStream_Package.InputStream'Class) return OpenGLBitmap_Access is
      inputStream : constant InputStream_Access := InputStream_Access (inputStream_Param);
   begin
        return OpenGLBitmap_Package.Create (NullUtil_Package.getInstance.NULL_OBJECT);
   end decodeStream;

   function createBitmap (This : in out OpenGLBitmapFactory; image_Param : access Image_Package.Image'Class) return PlatformBitmapBase_Access is
      image : constant Image_Access := Image_Access (image_Param);
   begin
        return PlatformBitmapBase_Access (OpenGLBitmap_Package.Create (NullUtil_Package.getInstance.NULL_OBJECT));
   end createBitmap;

   procedure createBitmap (This : in out OpenGLBitmapFactory; width : Integer; height : Integer; config_Param : access OpenGLBitmapConfig_Package.OpenGLBitmapConfig'Class) is
      Java_Result : constant OpenGLBitmap_Access := OpenGLBitmapFactory'Class (This).createBitmap (width => width, height => height, config_Param => config_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createBitmap;

   procedure decodeStream (This : in out OpenGLBitmapFactory; inputStream_Param : access InputStream_Package.InputStream'Class) is
      Java_Result : constant OpenGLBitmap_Access := OpenGLBitmapFactory'Class (This).decodeStream (inputStream_Param => inputStream_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end decodeStream;

   procedure createBitmap (This : in out OpenGLBitmapFactory; image_Param : access Image_Package.Image'Class) is
      Java_Result : constant PlatformBitmapBase_Access := OpenGLBitmapFactory'Class (This).createBitmap (image_Param => image_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createBitmap;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.OpenGLBitmapFactory_Package");
   instance := OpenGLBitmapFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.OpenGLBitmapFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.OpenGLBitmapFactory_Package;


