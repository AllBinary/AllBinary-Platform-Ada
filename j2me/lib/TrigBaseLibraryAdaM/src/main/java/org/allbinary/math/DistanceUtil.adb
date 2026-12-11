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


with org.allbinary.logic.math.MathUtil_Package; use org.allbinary.logic.math.MathUtil_Package;
with org.allbinary.logic.math.MathUtil_Package_References;
with org.allbinary.logic.math.MathUtil_Package; pragma Elaborate (org.allbinary.logic.math.MathUtil_Package);

package body org.allbinary.math.DistanceUtil_Package is

   subtype MathUtil_Access is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access;
   function "=" (Left, Right : MathUtil_Access) return Boolean renames org.allbinary.logic.math.MathUtil_Package_References."=";
   subtype MathUtil_Access_Array is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access_Array;
   function "=" (Left, Right : MathUtil_Access_Array) return Boolean renames org.allbinary.logic.math.MathUtil_Package_References."=";
   subtype MathUtil_Access_Array_Access is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access_Array_Access;
   function "=" (Left, Right : MathUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.math.MathUtil_Package_References."=";
   subtype MathUtil_Access_Array_Access_Array is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access_Array_Access_Array;
   function "=" (Left, Right : MathUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.math.MathUtil_Package_References."=";
   subtype MathUtil_Access_Array_Access_Array_Access is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MathUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.math.MathUtil_Package_References."=";
   procedure Initialize_Fields (This : in out DistanceUtil'Class) is
   begin
      null;
      This.mathUtil := MathUtil_Package.getInstance;
   end Initialize_Fields;

   procedure Initialize (This : in out DistanceUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return DistanceUtil_Access is
      This : constant DistanceUtil_Access := new DistanceUtil;
   begin
      DistanceUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return DistanceUtil_Access is
   begin
        return DistanceUtil_Package.instance;
   end getInstance;

   function getDistance (This : in out DistanceUtil; x1 : Integer; y1 : Integer; x2 : Integer; y2 : Integer) return Integer is
      dx : Integer;
      dy : Integer;
   begin
        dx := (x1) - (x2);
        dy := (y1) - (y2);
        return This.mathUtil.sqrt ((((dx) * (dx))) + (((dy) * (dy))));
   end getDistance;

   procedure getDistance (This : in out DistanceUtil; x1 : Integer; y1 : Integer; x2 : Integer; y2 : Integer) is
      Java_Result : constant Integer := DistanceUtil'Class (This).getDistance (x1 => x1, y1 => y1, x2 => x2, y2 => y2);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getDistance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.math.DistanceUtil_Package");
   instance := DistanceUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.math.DistanceUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.math.DistanceUtil_Package;


