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

with AllBinary_Java;
limited with org.allbinary.game.configuration.feature.SensorFeature_Package;
package org.allbinary.game.configuration.feature.SensorFeature_Package_References is
   type SensorFeature_Access is access all org.allbinary.game.configuration.feature.SensorFeature_Package.SensorFeature'Class;
   type SensorFeature_Access_Array is array (Natural range <>) of SensorFeature_Access;
   type SensorFeature_Access_Array_Access is access all SensorFeature_Access_Array;
   type SensorFeature_Access_Array_Access_Array is array (Natural range <>) of SensorFeature_Access_Array_Access;
   type SensorFeature_Access_Array_Access_Array_Access is access all SensorFeature_Access_Array_Access_Array;
   type SensorFeature_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SensorFeature_Access_Array_Access;
   end record;
   function Java_Box (Value : SensorFeature_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SensorFeature_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SensorFeature_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SensorFeature_Access_Array_Access is (if Value /= null and then Value.all in SensorFeature_Access_Array_Object'Class then SensorFeature_Access_Array_Object'Class (Value.all).Value else null);
   type SensorFeature_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SensorFeature_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : SensorFeature_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SensorFeature_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SensorFeature_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SensorFeature_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in SensorFeature_Access_Array_Access_Array_Object'Class then SensorFeature_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.configuration.feature.SensorFeature_Package_References;

with org.allbinary.game.configuration.feature.SensorFeature_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.game.configuration.feature.Feature_Package; use org.allbinary.game.configuration.feature.Feature_Package;

package org.allbinary.game.configuration.feature.SensorFeature_Package is

   package Reference_Types is
   end Reference_Types;
   use Reference_Types;


   subtype SensorFeature_Access is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access;
   function "=" (Left, Right : SensorFeature_Access) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   subtype SensorFeature_Access_Array is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access_Array;
   function "=" (Left, Right : SensorFeature_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   subtype SensorFeature_Access_Array_Access is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access_Array_Access;
   function "=" (Left, Right : SensorFeature_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   function Java_Box (Value : SensorFeature_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.configuration.feature.SensorFeature_Package_References.Java_Box;
   function Java_Unbox_SensorFeature_Access_Array (Value : access Java_Object'Class) return SensorFeature_Access_Array_Access renames org.allbinary.game.configuration.feature.SensorFeature_Package_References.Java_Unbox_SensorFeature_Access_Array;
   subtype SensorFeature_Access_Array_Access_Array is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access_Array_Access_Array;
   function "=" (Left, Right : SensorFeature_Access_Array_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   subtype SensorFeature_Access_Array_Access_Array_Access is org.allbinary.game.configuration.feature.SensorFeature_Package_References.SensorFeature_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SensorFeature_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.SensorFeature_Package_References."=";
   function Java_Box (Value : SensorFeature_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.configuration.feature.SensorFeature_Package_References.Java_Box;
   function Java_Unbox_SensorFeature_Access_Array_Access_Array (Value : access Java_Object'Class) return SensorFeature_Access_Array_Access_Array_Access renames org.allbinary.game.configuration.feature.SensorFeature_Package_References.Java_Unbox_SensorFeature_Access_Array_Access_Array;

   type SensorFeature is new Feature_Package.Feature with null record;

   procedure Initialize (This : in out SensorFeature'Class; name : Unbounded_String);
   function Create (name : Unbounded_String) return SensorFeature_Access;
   function getInstance (name : Unbounded_String) return Feature_Access renames Feature_Package.getInstance;
   procedure getInstance (name : Unbounded_String) renames Feature_Package.getInstance;

end org.allbinary.game.configuration.feature.SensorFeature_Package;


