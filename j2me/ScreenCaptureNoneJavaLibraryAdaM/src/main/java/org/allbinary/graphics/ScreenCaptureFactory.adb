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


with org.allbinary.graphics.ScreenCaptureNoneFactory_Package; use org.allbinary.graphics.ScreenCaptureNoneFactory_Package;
with org.allbinary.graphics.ScreenCapture_Package; use org.allbinary.graphics.ScreenCapture_Package;
with org.allbinary.graphics.ScreenCapture_Package_References;
with org.allbinary.graphics.ScreenCapture_Package;
with org.allbinary.graphics.ScreenCaptureNoneFactory_Package;
with org.allbinary.graphics.ScreenCaptureNoneFactory_Package; pragma Elaborate (org.allbinary.graphics.ScreenCaptureNoneFactory_Package);

package body org.allbinary.graphics.ScreenCaptureFactory_Package is

   subtype ScreenCapture_Access is org.allbinary.graphics.ScreenCapture_Package_References.ScreenCapture_Access;
   function "=" (Left, Right : ScreenCapture_Access) return Boolean renames org.allbinary.graphics.ScreenCapture_Package_References."=";
   subtype ScreenCapture_Access_Array is org.allbinary.graphics.ScreenCapture_Package_References.ScreenCapture_Access_Array;
   function "=" (Left, Right : ScreenCapture_Access_Array) return Boolean renames org.allbinary.graphics.ScreenCapture_Package_References."=";
   subtype ScreenCapture_Access_Array_Access is org.allbinary.graphics.ScreenCapture_Package_References.ScreenCapture_Access_Array_Access;
   function "=" (Left, Right : ScreenCapture_Access_Array_Access) return Boolean renames org.allbinary.graphics.ScreenCapture_Package_References."=";
   subtype ScreenCapture_Access_Array_Access_Array is org.allbinary.graphics.ScreenCapture_Package_References.ScreenCapture_Access_Array_Access_Array;
   function "=" (Left, Right : ScreenCapture_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.ScreenCapture_Package_References."=";
   subtype ScreenCapture_Access_Array_Access_Array_Access is org.allbinary.graphics.ScreenCapture_Package_References.ScreenCapture_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ScreenCapture_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.ScreenCapture_Package_References."=";
   procedure Initialize_Fields (This : in out ScreenCaptureFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out ScreenCaptureFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return ScreenCaptureFactory_Access is
      This : constant ScreenCaptureFactory_Access := new ScreenCaptureFactory;
   begin
      ScreenCaptureFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return ScreenCapture_Access is
   begin
        return ScreenCaptureFactory_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.ScreenCaptureFactory_Package");
   instance := ScreenCaptureNoneFactory_Package.getInstance;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.ScreenCaptureFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.ScreenCaptureFactory_Package;


