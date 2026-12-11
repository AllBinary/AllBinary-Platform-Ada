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


with org.allbinary.math.Angle_Package; use org.allbinary.math.Angle_Package;
with org.allbinary.math.Angle_Package_References;
with org.allbinary.math.AngleFactory_Package; use org.allbinary.math.AngleFactory_Package;
with org.allbinary.direction.DirectionFactory_Package; use org.allbinary.direction.DirectionFactory_Package;
with org.allbinary.direction.Direction_Package; use org.allbinary.direction.Direction_Package;
with org.allbinary.direction.Direction_Package_References;
with org.allbinary.direction.Direction_Package;
with org.allbinary.direction.DirectionFactory_Package;
with org.allbinary.math.NamedAngle_Package;
with org.allbinary.direction.DirectionFactory_Package; pragma Elaborate (org.allbinary.direction.DirectionFactory_Package);
with org.allbinary.math.AngleFactory_Package; pragma Elaborate (org.allbinary.math.AngleFactory_Package);

package body org.allbinary.direction.DirectionUtil_Package is

   package AngleFactory_Package renames Standard.org.allbinary.math.AngleFactory_Package;
   subtype Angle_Access is org.allbinary.math.Angle_Package_References.Angle_Access;
   function "=" (Left, Right : Angle_Access) return Boolean renames org.allbinary.math.Angle_Package_References."=";
   subtype Angle_Access_Array is org.allbinary.math.Angle_Package_References.Angle_Access_Array;
   function "=" (Left, Right : Angle_Access_Array) return Boolean renames org.allbinary.math.Angle_Package_References."=";
   subtype Angle_Access_Array_Access is org.allbinary.math.Angle_Package_References.Angle_Access_Array_Access;
   function "=" (Left, Right : Angle_Access_Array_Access) return Boolean renames org.allbinary.math.Angle_Package_References."=";
   subtype Angle_Access_Array_Access_Array is org.allbinary.math.Angle_Package_References.Angle_Access_Array_Access_Array;
   function "=" (Left, Right : Angle_Access_Array_Access_Array) return Boolean renames org.allbinary.math.Angle_Package_References."=";
   subtype Angle_Access_Array_Access_Array_Access is org.allbinary.math.Angle_Package_References.Angle_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Angle_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.math.Angle_Package_References."=";
   subtype Direction_Access is org.allbinary.direction.Direction_Package_References.Direction_Access;
   function "=" (Left, Right : Direction_Access) return Boolean renames org.allbinary.direction.Direction_Package_References."=";
   subtype Direction_Access_Array is org.allbinary.direction.Direction_Package_References.Direction_Access_Array;
   function "=" (Left, Right : Direction_Access_Array) return Boolean renames org.allbinary.direction.Direction_Package_References."=";
   subtype Direction_Access_Array_Access is org.allbinary.direction.Direction_Package_References.Direction_Access_Array_Access;
   function "=" (Left, Right : Direction_Access_Array_Access) return Boolean renames org.allbinary.direction.Direction_Package_References."=";
   subtype Direction_Access_Array_Access_Array is org.allbinary.direction.Direction_Package_References.Direction_Access_Array_Access_Array;
   function "=" (Left, Right : Direction_Access_Array_Access_Array) return Boolean renames org.allbinary.direction.Direction_Package_References."=";
   subtype Direction_Access_Array_Access_Array_Access is org.allbinary.direction.Direction_Package_References.Direction_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Direction_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.direction.Direction_Package_References."=";
   procedure Initialize_Fields (This : in out DirectionUtil'Class) is
   begin
      null;
      This.directionArray := new Angle_Access_Array'(0 .. (10) - 1 => null);
      This.directionArray2 := new Angle_Access_Array'(0 .. (10) - 1 => null);
   end Initialize_Fields;


   function getInstance return DirectionUtil_Access is
   begin
        return DirectionUtil_Package.instance;
   end getInstance;

   procedure Initialize (This : in out DirectionUtil'Class) is
      angleFactory : AngleFactory_Access;
      directionFactory : DirectionFactory_Access;
   begin
      Initialize_Fields (This);
        angleFactory := AngleFactory_Package.getInstance;
        directionFactory := DirectionFactory_Package.getInstance;
        This.directionArray (directionFactory.LEFT.getValue) := Angle_Access (angleFactory.LEFT);
        This.directionArray (directionFactory.RIGHT.getValue) := Angle_Access (angleFactory.RIGHT);
        This.directionArray (directionFactory.UP.getValue) := Angle_Access (angleFactory.UP);
        This.directionArray (directionFactory.DOWN.getValue) := Angle_Access (angleFactory.DOWN);
        This.directionArray2 (directionFactory.LEFT.getValue) := Angle_Access (angleFactory.LEFT);
        This.directionArray2 (directionFactory.RIGHT.getValue) := Angle_Access (angleFactory.RIGHT);
        This.directionArray2 (directionFactory.UP.getValue) := Angle_Access (angleFactory.UP);
        This.directionArray2 (directionFactory.DOWN.getValue) := Angle_Access (angleFactory.DOWN);
   end Initialize;

   function Create return DirectionUtil_Access is
      This : constant DirectionUtil_Access := new DirectionUtil;
   begin
      DirectionUtil_Package.Initialize (This.all);
      return This;
   end Create;

   function getAngle (This : in out DirectionUtil; direction_Param : access Direction_Package.Direction'Class) return Angle_Access is
      direction : constant Direction_Access := Direction_Access (direction_Param);
   begin
        return This.directionArray2 (direction.getValue);
   end getAngle;

   function getFrameAngle (This : in out DirectionUtil; direction_Param : access Direction_Package.Direction'Class) return Angle_Access is
      direction : constant Direction_Access := Direction_Access (direction_Param);
   begin
        return This.directionArray (direction.getValue);
   end getFrameAngle;

   procedure getAngle (This : in out DirectionUtil; direction_Param : access Direction_Package.Direction'Class) is
      Java_Result : constant Angle_Access := DirectionUtil'Class (This).getAngle (direction_Param => direction_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getAngle;

   procedure getFrameAngle (This : in out DirectionUtil; direction_Param : access Direction_Package.Direction'Class) is
      Java_Result : constant Angle_Access := DirectionUtil'Class (This).getFrameAngle (direction_Param => direction_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getFrameAngle;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.direction.DirectionUtil_Package");
   instance := DirectionUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.direction.DirectionUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.direction.DirectionUtil_Package;


