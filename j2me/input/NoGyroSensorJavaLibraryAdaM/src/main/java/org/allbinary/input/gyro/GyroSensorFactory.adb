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


with org.allbinary.input.gyro.AllBinaryOrientationSensor_Package; use org.allbinary.input.gyro.AllBinaryOrientationSensor_Package;
with org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References;
with org.allbinary.input.gyro.NoGyroSensor_Package; use org.allbinary.input.gyro.NoGyroSensor_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.input.gyro.AllBinaryOrientationSensor_Package;
with org.allbinary.input.AllBinarySensor_Package;
with org.allbinary.input.AllBinarySensorListener_Package;
with org.allbinary.game.input.CompleteMotionGestureInputEvent_Package;
with org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface_Package;
with org.allbinary.game.input.CompleteMotionGestureInputInterface_Package;
with org.allbinary.logic.util.event.EventListenerInterface_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.input.motion.gesture.MotionGestureInput_Package;
with org.allbinary.layer.NamedInterface_Package;
with org.allbinary.input.gyro.NoGyroSensor_Package;
with org.allbinary.logic.math.Orientation_Package;
with org.allbinary.input.gyro.AllBinaryOrientationSensor_Package; pragma Elaborate (org.allbinary.input.gyro.AllBinaryOrientationSensor_Package);
with org.allbinary.input.gyro.NoGyroSensor_Package; pragma Elaborate (org.allbinary.input.gyro.NoGyroSensor_Package);

package body org.allbinary.input.gyro.GyroSensorFactory_Package is

   subtype AllBinaryOrientationSensor_Access is org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References.AllBinaryOrientationSensor_Access;
   function "=" (Left, Right : AllBinaryOrientationSensor_Access) return Boolean renames org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References."=";
   subtype AllBinaryOrientationSensor_Access_Array is org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References.AllBinaryOrientationSensor_Access_Array;
   function "=" (Left, Right : AllBinaryOrientationSensor_Access_Array) return Boolean renames org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References."=";
   subtype AllBinaryOrientationSensor_Access_Array_Access is org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References.AllBinaryOrientationSensor_Access_Array_Access;
   function "=" (Left, Right : AllBinaryOrientationSensor_Access_Array_Access) return Boolean renames org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References."=";
   subtype AllBinaryOrientationSensor_Access_Array_Access_Array is org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References.AllBinaryOrientationSensor_Access_Array_Access_Array;
   function "=" (Left, Right : AllBinaryOrientationSensor_Access_Array_Access_Array) return Boolean renames org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References."=";
   subtype AllBinaryOrientationSensor_Access_Array_Access_Array_Access is org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References.AllBinaryOrientationSensor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : AllBinaryOrientationSensor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.input.gyro.AllBinaryOrientationSensor_Package_References."=";
   procedure Initialize_Fields (This : in out GyroSensorFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out GyroSensorFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return GyroSensorFactory_Access is
      This : constant GyroSensorFactory_Access := new GyroSensorFactory;
   begin
      GyroSensorFactory_Package.Initialize (This.all);
      return This;
   end Create;


   --  throws Exception
   procedure init is
   begin
        GyroSensorFactory_Package.allBinaryGyroSensor := AllBinaryOrientationSensor_Access (NoGyroSensor_Package.Create);
   end init;

   function getInstance return AllBinaryOrientationSensor_Access is
   begin
        return GyroSensorFactory_Package.allBinaryGyroSensor;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.gyro.GyroSensorFactory_Package");
   allBinaryGyroSensor := AllBinaryOrientationSensor_Access (AllBinaryOrientationSensor_Package.NULL_ALLBINARY_ORIENTATION_SENSOR);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.gyro.GyroSensorFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.input.gyro.GyroSensorFactory_Package;


