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
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; use org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with jsinterop.annotations.JsProperty_Package; use jsinterop.annotations.JsProperty_Package;
with jsinterop.annotations.JsMethod_Package; use jsinterop.annotations.JsMethod_Package;
with jsinterop.annotations.JsConstructor_Package; use jsinterop.annotations.JsConstructor_Package;
with org.allbinary.math.AngleFactory_Package; use org.allbinary.math.AngleFactory_Package;
with org.allbinary.math.FrameUtil_Package; use org.allbinary.math.FrameUtil_Package;
with org.allbinary.math.FrameUtil_Package_References;
with org.allbinary.math.Angle_Package;
with org.allbinary.math.AngleFactory_Package;
with org.allbinary.math.FrameUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.math.NamedAngle_Package;
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; pragma Elaborate (org.allbinary.logic.math.SmallIntegerSingletonFactory_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.math.AngleFactory_Package; pragma Elaborate (org.allbinary.math.AngleFactory_Package);
with org.allbinary.math.FrameUtil_Package; pragma Elaborate (org.allbinary.math.FrameUtil_Package);

package body org.allbinary.math.AngleIncrementInfo_Package is

   package JsType_Package renames Standard.jsinterop.annotations.JsType_Package;
   package SmallIntegerSingletonFactory_Package renames Standard.org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package JsProperty_Package renames Standard.jsinterop.annotations.JsProperty_Package;
   package JsMethod_Package renames Standard.jsinterop.annotations.JsMethod_Package;
   package JsConstructor_Package renames Standard.jsinterop.annotations.JsConstructor_Package;
   subtype FrameUtil_Access is org.allbinary.math.FrameUtil_Package_References.FrameUtil_Access;
   function "=" (Left, Right : FrameUtil_Access) return Boolean renames org.allbinary.math.FrameUtil_Package_References."=";
   subtype FrameUtil_Access_Array is org.allbinary.math.FrameUtil_Package_References.FrameUtil_Access_Array;
   function "=" (Left, Right : FrameUtil_Access_Array) return Boolean renames org.allbinary.math.FrameUtil_Package_References."=";
   subtype FrameUtil_Access_Array_Access is org.allbinary.math.FrameUtil_Package_References.FrameUtil_Access_Array_Access;
   function "=" (Left, Right : FrameUtil_Access_Array_Access) return Boolean renames org.allbinary.math.FrameUtil_Package_References."=";
   subtype FrameUtil_Access_Array_Access_Array is org.allbinary.math.FrameUtil_Package_References.FrameUtil_Access_Array_Access_Array;
   function "=" (Left, Right : FrameUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.math.FrameUtil_Package_References."=";
   subtype FrameUtil_Access_Array_Access_Array_Access is org.allbinary.math.FrameUtil_Package_References.FrameUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : FrameUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.math.FrameUtil_Package_References."=";
   procedure Initialize_Fields (This : in out AngleIncrementInfo'Class) is
   begin
      null;
      
      
      
      
      
      This.frameUtil := FrameUtil_Package.getInstance;
   end Initialize_Fields;


   procedure Initialize (This : in out AngleIncrementInfo'Class; angleIncrement : Short_Integer) is
      angleFactory : AngleFactory_Access;
      smallIntegerSingletonFactory : SmallIntegerSingletonFactory_Access;
   begin
      Initialize_Fields (This);
        This.angleIncrement := angleIncrement;
        angleFactory := AngleFactory_Package.getInstance;
        smallIntegerSingletonFactory := SmallIntegerSingletonFactory_Package.getInstance;
        This.DOWN_FRAME := smallIntegerSingletonFactory.getAt ((Integer (angleFactory.DOWN.getValue)) / (Integer (This.angleIncrement)));
        This.UP_FRAME := smallIntegerSingletonFactory.getAt (Integer (angleFactory.UP.getValue));
        This.LEFT_FRAME := smallIntegerSingletonFactory.getAt ((Integer (angleFactory.LEFT.getValue)) / (Integer (This.angleIncrement)));
        This.RIGHT_FRAME := smallIntegerSingletonFactory.getAt ((Integer (angleFactory.RIGHT.getValue)) / (Integer (This.angleIncrement)));
   end Initialize;

   function Create (angleIncrement : Short_Integer) return AngleIncrementInfo_Access is
      This : constant AngleIncrementInfo_Access := new AngleIncrementInfo;
   begin
      AngleIncrementInfo_Package.Initialize (This.all, angleIncrement);
      return This;
   end Create;

   function getFrameAngle (This : in out AngleIncrementInfo; frame : Integer) return Integer is
   begin
        return This.frameUtil.getFrameAngle (frame, Integer (This.angleIncrement));
   end getFrameAngle;

   function getAngleIncrement (This : in out AngleIncrementInfo) return Short_Integer is
   begin
        return This.angleIncrement;
   end getAngleIncrement;

   function toString (This : in out AngleIncrementInfo) return Unbounded_String is
   begin
        return StringMaker_Package.Create.append (AngleIncrementInfo_Package.INCREMENT).appendshort (This.angleIncrement).toString;
   end toString;

   function getClosestGeneralDirection (This : in out AngleIncrementInfo; angle : Short_Integer) return Integer is
      closestDirection : Integer;
   begin
        closestDirection := SmallIntegerSingletonFactory_Package.getInstance.getAt (360);
        if ((Integer (This.UP_FRAME)) - (Integer (Integer (angle)))) < ((Integer (closestDirection)) - (Integer (Integer (angle)))) then
            closestDirection := This.UP_FRAME;
        end if;
        if ((Integer (This.DOWN_FRAME)) - (Integer (Integer (angle)))) < ((Integer (closestDirection)) - (Integer (Integer (angle)))) then
            closestDirection := This.DOWN_FRAME;
        end if;
        if ((Integer (This.LEFT_FRAME)) - (Integer (Integer (angle)))) < ((Integer (closestDirection)) - (Integer (Integer (angle)))) then
            closestDirection := This.LEFT_FRAME;
        end if;
        if ((Integer (This.RIGHT_FRAME)) - (Integer (Integer (angle)))) < ((Integer (closestDirection)) - (Integer (Integer (angle)))) then
            closestDirection := This.RIGHT_FRAME;
        end if;
        return Integer (closestDirection);
   end getClosestGeneralDirection;

   procedure getFrameAngle (This : in out AngleIncrementInfo; frame : Integer) is
      Java_Result : constant Integer := AngleIncrementInfo'Class (This).getFrameAngle (frame => frame);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getFrameAngle;

   procedure getClosestGeneralDirection (This : in out AngleIncrementInfo; angle : Short_Integer) is
      Java_Result : constant Integer := AngleIncrementInfo'Class (This).getClosestGeneralDirection (angle => angle);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getClosestGeneralDirection;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.math.AngleIncrementInfo_Package");
   INCREMENT := To_Unbounded_String ("Inc: ");
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.math.AngleIncrementInfo_Package", Java_Static_Initializer_Error);

end org.allbinary.math.AngleIncrementInfo_Package;


