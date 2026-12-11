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


with jsinterop.annotations.JsType_Package; use jsinterop.annotations.JsType_Package;
with jsinterop.annotations.JsMethod_Package; use jsinterop.annotations.JsMethod_Package;
with jsinterop.annotations.JsConstructor_Package; use jsinterop.annotations.JsConstructor_Package;
with jsinterop.annotations.JsProperty_Package; use jsinterop.annotations.JsProperty_Package;
with org.allbinary.graphics.GPoint_Package; use org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.GPoint_Package_References;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.GPoint_Package; pragma Elaborate (org.allbinary.graphics.GPoint_Package);

package body org.allbinary.graphics.PointFactory_Package is

   package JsType_Package renames Standard.jsinterop.annotations.JsType_Package;
   package JsMethod_Package renames Standard.jsinterop.annotations.JsMethod_Package;
   package JsConstructor_Package renames Standard.jsinterop.annotations.JsConstructor_Package;
   package JsProperty_Package renames Standard.jsinterop.annotations.JsProperty_Package;
   subtype GPoint_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access;
   function "=" (Left, Right : GPoint_Access) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   subtype GPoint_Access_Array is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array;
   function "=" (Left, Right : GPoint_Access_Array) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   subtype GPoint_Access_Array_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access;
   function "=" (Left, Right : GPoint_Access_Array_Access) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   subtype GPoint_Access_Array_Access_Array is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access_Array;
   function "=" (Left, Right : GPoint_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   subtype GPoint_Access_Array_Access_Array_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GPoint_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   procedure Initialize_Fields (This : in out PointFactory'Class) is
   begin
      null;
      This.ZERO_ZERO := PointFactory'Class (This).createXYZ (0, 0, 0);
   end Initialize_Fields;


   function getInstance return PointFactory_Access is
   begin
        return PointFactory_Package.instance;
   end getInstance;

   procedure init (This : in out PointFactory) is
   begin
        null;
   end init;

   procedure Initialize (This : in out PointFactory'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return PointFactory_Access is
      This : constant PointFactory_Access := new PointFactory;
   begin
      PointFactory_Package.Initialize (This.all);
      return This;
   end Create;

   function createXY (This : in out PointFactory; x : Integer; y : Integer) return GPoint_Access is
   begin
        return GPoint_Package.Create (x, y, 0);
   end createXY;

   function createXYZ (This : in out PointFactory; x : Integer; y : Integer; z : Integer) return GPoint_Access is
   begin
        return GPoint_Package.Create (x, y, z);
   end createXYZ;

   procedure createXY (This : in out PointFactory; x : Integer; y : Integer) is
      Java_Result : constant GPoint_Access := PointFactory'Class (This).createXY (x => x, y => y);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createXY;

   procedure createXYZ (This : in out PointFactory; x : Integer; y : Integer; z : Integer) is
      Java_Result : constant GPoint_Access := PointFactory'Class (This).createXYZ (x => x, y => y, z => z);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createXYZ;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.PointFactory_Package");
   instance := PointFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.PointFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.PointFactory_Package;


