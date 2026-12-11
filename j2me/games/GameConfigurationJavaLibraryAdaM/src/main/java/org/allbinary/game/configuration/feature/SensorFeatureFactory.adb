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


with org.allbinary.game.configuration.feature.SensorFeature_Package; use org.allbinary.game.configuration.feature.SensorFeature_Package;
with org.allbinary.game.configuration.feature.SensorFeature_Package_References;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.game.configuration.feature.SensorFeature_Package;

package body org.allbinary.game.configuration.feature.SensorFeatureFactory_Package is

   pragma Suppress (Elaboration_Check);

   subtype SensorFeature_Access is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access;
   function "=" (Left, Right : SensorFeature_Access) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   subtype SensorFeature_Access_Array is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access_Array;
   function "=" (Left, Right : SensorFeature_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   subtype SensorFeature_Access_Array_Access is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access_Array_Access;
   function "=" (Left, Right : SensorFeature_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   subtype SensorFeature_Access_Array_Access_Array is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access_Array_Access_Array;
   function "=" (Left, Right : SensorFeature_Access_Array_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   subtype SensorFeature_Access_Array_Access_Array_Access is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SensorFeature_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   procedure Initialize_Fields (This : in out SensorFeatureFactory'Class) is
   begin
      null;
      This.NO_ORIENTATION := SensorFeature_Package.Create (To_Unbounded_String ("No Orientation"));
      This.ORIENTATION_SENSORS := SensorFeature_Package.Create (To_Unbounded_String ("Orientation Sensors"));
      This.SIMULATED_ORIENTATION_SENSORS := SensorFeature_Package.Create (To_Unbounded_String ("Simulated Orientation Sensors"));
      This.YAW := SensorFeature_Package.Create (To_Unbounded_String ("Yaw"));
      This.YAW_MINUS_RIGHT_PLUS_LEFT := SensorFeature_Package.Create (To_Unbounded_String ("Yaw -Right +Left"));
      This.YAW_MINUS_LEFT_PLUS_RIGHT := SensorFeature_Package.Create (To_Unbounded_String ("Yaw -Left +Right "));
      This.PITCH := SensorFeature_Package.Create (To_Unbounded_String ("Pitch"));
      This.ROLL := SensorFeature_Package.Create (To_Unbounded_String ("Roll"));
   end Initialize_Fields;


   function getInstance return SensorFeatureFactory_Access is
   begin
        return SensorFeatureFactory_Package.instance;
   end getInstance;

   procedure Initialize (This : in out SensorFeatureFactory'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return SensorFeatureFactory_Access is
      This : constant SensorFeatureFactory_Access := new SensorFeatureFactory;
   begin
      SensorFeatureFactory_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.configuration.feature.SensorFeatureFactory_Package");
   instance := SensorFeatureFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.configuration.feature.SensorFeatureFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.configuration.feature.SensorFeatureFactory_Package;


