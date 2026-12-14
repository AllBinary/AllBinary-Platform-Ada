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


with org.allbinary.graphics.GPoint_Package; use org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.GPoint_Package_References;
with org.allbinary.graphics.PointFactory_Package; use org.allbinary.graphics.PointFactory_Package;
with org.allbinary.graphics.PointFactory_Package; pragma Elaborate (org.allbinary.graphics.PointFactory_Package);

package body org.allbinary.canvas.GameGlobalsFactory_Package is

   package PointFactory_Package renames Standard.org.allbinary.graphics.PointFactory_Package;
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
   procedure Initialize_Fields (This : in out GameGlobalsFactory'Class) is
   begin
      null;
      This.newCanvas := True;
      This.newDisplaybleTime := Long_Long_Integer (Integer'First);
      This.point := GPoint_Access (PointFactory_Package.getInstance.ZERO_ZERO);
   end Initialize_Fields;

   procedure Initialize (This : in out GameGlobalsFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return GameGlobalsFactory_Access is
      This : constant GameGlobalsFactory_Access := new GameGlobalsFactory;
   begin
      GameGlobalsFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return GameGlobalsFactory_Access is
   begin
        return GameGlobalsFactory_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.canvas.GameGlobalsFactory_Package");
   instance := GameGlobalsFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.canvas.GameGlobalsFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.canvas.GameGlobalsFactory_Package;


