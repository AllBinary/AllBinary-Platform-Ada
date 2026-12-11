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


with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.graphics.Rectangle_Package_References;
with org.allbinary.graphics.PointFactory_Package; use org.allbinary.graphics.PointFactory_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.PointFactory_Package;
with org.allbinary.graphics.Rectangle_Package;
with org.allbinary.graphics.PointFactory_Package; pragma Elaborate (org.allbinary.graphics.PointFactory_Package);
with org.allbinary.graphics.Rectangle_Package; pragma Elaborate (org.allbinary.graphics.Rectangle_Package);

package body org.allbinary.graphics.RectangleFactory_Package is

   subtype Rectangle_Access is org.allbinary.graphics.Rectangle_Package_References.Rectangle_Access;
   function "=" (Left, Right : Rectangle_Access) return Boolean renames org.allbinary.graphics.Rectangle_Package_References."=";
   subtype Rectangle_Access_Array is org.allbinary.graphics.Rectangle_Package_References.Rectangle_Access_Array;
   function "=" (Left, Right : Rectangle_Access_Array) return Boolean renames org.allbinary.graphics.Rectangle_Package_References."=";
   subtype Rectangle_Access_Array_Access is org.allbinary.graphics.Rectangle_Package_References.Rectangle_Access_Array_Access;
   function "=" (Left, Right : Rectangle_Access_Array_Access) return Boolean renames org.allbinary.graphics.Rectangle_Package_References."=";
   subtype Rectangle_Access_Array_Access_Array is org.allbinary.graphics.Rectangle_Package_References.Rectangle_Access_Array_Access_Array;
   function "=" (Left, Right : Rectangle_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.Rectangle_Package_References."=";
   subtype Rectangle_Access_Array_Access_Array_Access is org.allbinary.graphics.Rectangle_Package_References.Rectangle_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Rectangle_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.Rectangle_Package_References."=";
   procedure Initialize_Fields (This : in out RectangleFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out RectangleFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return RectangleFactory_Access is
      This : constant RectangleFactory_Access := new RectangleFactory;
   begin
      RectangleFactory_Package.Initialize (This.all);
      return This;
   end Create;


begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.RectangleFactory_Package");
   SINGLETON := Rectangle_Package.Create (PointFactory_Package.getInstance.ZERO_ZERO, 0, 0);
   ARRAY_OF_ARRAYS := new Rectangle_Access_Array_Access_Array'(0 .. (0) - 1 => new Rectangle_Access_Array'(0 .. (0) - 1 => null));
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.RectangleFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.RectangleFactory_Package;


