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
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.string_Id.CommonPhoneStrings_Package; use org.allbinary.string_Id.CommonPhoneStrings_Package;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with jsinterop.annotations.JsMethod_Package; use jsinterop.annotations.JsMethod_Package;
with jsinterop.annotations.JsConstructor_Package; use jsinterop.annotations.JsConstructor_Package;
with jsinterop.annotations.JsProperty_Package; use jsinterop.annotations.JsProperty_Package;
with org.allbinary.math.Angle_Package; use org.allbinary.math.Angle_Package;
with org.allbinary.math.Angle_Package_References;
with org.allbinary.math.NamedAngle_Package; use org.allbinary.math.NamedAngle_Package;
with org.allbinary.math.NamedAngle_Package_References;
with org.allbinary.math.FrameUtil_Package; use org.allbinary.math.FrameUtil_Package;
with org.allbinary.math.FrameUtil_Package_References;
with org.allbinary.math.Angle_Package;
with org.allbinary.math.FrameUtil_Package;
with org.allbinary.math.NamedAngle_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.math.Angle_Package; pragma Elaborate (org.allbinary.math.Angle_Package);
with org.allbinary.math.NamedAngle_Package; pragma Elaborate (org.allbinary.math.NamedAngle_Package);
with org.allbinary.string_Id.CommonPhoneStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonPhoneStrings_Package);
with org.allbinary.string_Id.CommonSeps_Package; pragma Elaborate (org.allbinary.string_Id.CommonSeps_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.math.AngleFactory_Package is

   pragma Suppress (Elaboration_Check);

   package JsType_Package renames Standard.jsinterop.annotations.JsType_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package CommonPhoneStrings_Package renames Standard.org.allbinary.string_Id.CommonPhoneStrings_Package;
   package CommonSeps_Package renames Standard.org.allbinary.string_Id.CommonSeps_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   package JsMethod_Package renames Standard.jsinterop.annotations.JsMethod_Package;
   package JsConstructor_Package renames Standard.jsinterop.annotations.JsConstructor_Package;
   package JsProperty_Package renames Standard.jsinterop.annotations.JsProperty_Package;
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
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
   subtype NamedAngle_Access is org.allbinary.math.NamedAngle_Package_References.NamedAngle_Access;
   function "=" (Left, Right : NamedAngle_Access) return Boolean renames org.allbinary.math.NamedAngle_Package_References."=";
   subtype NamedAngle_Access_Array is org.allbinary.math.NamedAngle_Package_References.NamedAngle_Access_Array;
   function "=" (Left, Right : NamedAngle_Access_Array) return Boolean renames org.allbinary.math.NamedAngle_Package_References."=";
   subtype NamedAngle_Access_Array_Access is org.allbinary.math.NamedAngle_Package_References.NamedAngle_Access_Array_Access;
   function "=" (Left, Right : NamedAngle_Access_Array_Access) return Boolean renames org.allbinary.math.NamedAngle_Package_References."=";
   subtype NamedAngle_Access_Array_Access_Array is org.allbinary.math.NamedAngle_Package_References.NamedAngle_Access_Array_Access_Array;
   function "=" (Left, Right : NamedAngle_Access_Array_Access_Array) return Boolean renames org.allbinary.math.NamedAngle_Package_References."=";
   subtype NamedAngle_Access_Array_Access_Array_Access is org.allbinary.math.NamedAngle_Package_References.NamedAngle_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NamedAngle_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.math.NamedAngle_Package_References."=";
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
   procedure Initialize_Fields (This : in out AngleFactory'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.TOTAL_ANGLE := 360;
      This.QUARTER_TOTAL_ANGLE := 90;
      This.angleArray := new Angle_Access_Array'(0 .. (Integer (This.TOTAL_ANGLE)) - 1 => null);
      This.NEGATIVE_ONE := Short_Integer (-(1));
      This.NOT_ANGLE := NamedAngle_Package.Create (This.NEGATIVE_ONE, CommonStrings_Package.getInstance.EMPTY);
      
      
      
      
      This.frameUtil := FrameUtil_Package.getInstance;
   end Initialize_Fields;


   function getInstance return AngleFactory_Access is
   begin
        return AngleFactory_Package.instance;
   end getInstance;

   procedure Initialize (This : in out AngleFactory'Class) is
      commonPhoneStrings : CommonPhoneStrings_Access;
      total : Short_Integer;
      index : Integer;
   begin
      Initialize_Fields (This);
        commonPhoneStrings := CommonPhoneStrings_Package.getInstance;
        total := Java_To_Short (Long_Long_Integer (This.angleArray'Length));
        This.UP := NamedAngle_Package.Create (Java_To_Short (Long_Long_Integer (0)), commonPhoneStrings.UP);
        This.angleArray (0) := Angle_Access (This.UP);
        for index in 1 .. (90) - 1 loop
            This.angleArray (index) := Angle_Package.Create (Java_To_Short (Long_Long_Integer (index)));
        end loop;
        This.RIGHT := NamedAngle_Package.Create (Java_To_Short (Long_Long_Integer (90)), commonPhoneStrings.RIGHT);
        This.angleArray (90) := Angle_Access (This.RIGHT);
        for index in 91 .. (180) - 1 loop
            This.angleArray (index) := Angle_Package.Create (Java_To_Short (Long_Long_Integer (index)));
        end loop;
        This.DOWN := NamedAngle_Package.Create (Java_To_Short (Long_Long_Integer (180)), commonPhoneStrings.DOWN);
        This.angleArray (180) := Angle_Access (This.DOWN);
        for index in 181 .. (270) - 1 loop
            This.angleArray (index) := Angle_Package.Create (Java_To_Short (Long_Long_Integer (index)));
        end loop;
        This.LEFT := NamedAngle_Package.Create (Java_To_Short (Long_Long_Integer (270)), commonPhoneStrings.LEFT);
        This.angleArray (270) := Angle_Access (This.LEFT);
        for index in 271 .. (Integer (total)) - 1 loop
            This.angleArray (index) := Angle_Package.Create (Java_To_Short (Long_Long_Integer (index)));
        end loop;
   end Initialize;

   function Create return AngleFactory_Access is
      This : constant AngleFactory_Access := new AngleFactory;
   begin
      AngleFactory_Package.Initialize (This.all);
      return This;
   end Create;

   function getAt (This : in out AngleFactory; index : Integer) return Angle_Access is
      adjustedIndex : Integer;
   begin
        adjustedIndex := This.frameUtil.adjustAngleToFrameAngle (index);
        return This.angleArray (adjustedIndex);
   end getAt;

   function getClosestDirection (This : in out AngleFactory; angle : Integer) return Angle_Access is
   begin
        if ((((angle) >= (315)) and then ((angle) < (360)))) or else ((((angle) >= (0)) and then ((angle) < (45)))) then
            return Angle_Access (This.UP);
        elsif ((angle) >= (45)) and then ((angle) < (135)) then
            return Angle_Access (This.RIGHT);
        elsif ((angle) >= (135)) and then ((angle) < (225)) then
            return Angle_Access (This.DOWN);
        elsif ((angle) >= (225)) and then ((angle) < (315)) then
            return Angle_Access (This.LEFT);
        end if;
        Java_Throw (Java_New_Exception ("RuntimeException"));
   end getClosestDirection;

   function getGeneralDirection (This : in out AngleFactory) return Angle_Access is
   begin
        return Angle_Access (This.NOT_ANGLE);
   end getGeneralDirection;

   procedure main (args : Unbounded_String_Array_Access) is
      stringMaker : StringMaker_Access;
      angleFactory_Var : AngleFactory_Access;
      index : Integer;
   begin
        stringMaker := StringMaker_Package.Create;
        angleFactory_Var := AngleFactory_Package.getInstance;
        for index in 0 .. (360) - 1 loop
            stringMaker.appendint (index).append (CommonSeps_Package.getInstance.FORWARD_SLASH).appendshort (angleFactory_Var.getClosestDirection (index).getValue).append (CommonSeps_Package.getInstance.NEW_LINE);
        end loop;
        LogUtil_Package.getInstance.putF (stringMaker.toString, Java_Box (To_Unbounded_String ("main")), To_Unbounded_String ("main"));
   end main;

   procedure getAt (This : in out AngleFactory; index : Integer) is
      Java_Result : constant Angle_Access := AngleFactory'Class (This).getAt (index => index);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getAt;

   procedure getClosestDirection (This : in out AngleFactory; angle : Integer) is
      Java_Result : constant Angle_Access := AngleFactory'Class (This).getClosestDirection (angle => angle);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getClosestDirection;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.math.AngleFactory_Package");
   instance := AngleFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.math.AngleFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.math.AngleFactory_Package;


