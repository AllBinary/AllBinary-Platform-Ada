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
limited with org.allbinary.input.motion.button.MultitouchReleaseHelper_Package;
package org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References is
   type MultitouchReleaseHelper_Access is access all org.allbinary.input.motion.button.MultitouchReleaseHelper_Package.MultitouchReleaseHelper'Class;
   type MultitouchReleaseHelper_Access_Array is array (Natural range <>) of MultitouchReleaseHelper_Access;
   type MultitouchReleaseHelper_Access_Array_Access is access all MultitouchReleaseHelper_Access_Array;
   type MultitouchReleaseHelper_Access_Array_Access_Array is array (Natural range <>) of MultitouchReleaseHelper_Access_Array_Access;
   type MultitouchReleaseHelper_Access_Array_Access_Array_Access is access all MultitouchReleaseHelper_Access_Array_Access_Array;
   type MultitouchReleaseHelper_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : MultitouchReleaseHelper_Access_Array_Access;
   end record;
   function Java_Box (Value : MultitouchReleaseHelper_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new MultitouchReleaseHelper_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_MultitouchReleaseHelper_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return MultitouchReleaseHelper_Access_Array_Access is (if Value /= null and then Value.all in MultitouchReleaseHelper_Access_Array_Object'Class then MultitouchReleaseHelper_Access_Array_Object'Class (Value.all).Value else null);
   type MultitouchReleaseHelper_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : MultitouchReleaseHelper_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : MultitouchReleaseHelper_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new MultitouchReleaseHelper_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_MultitouchReleaseHelper_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return MultitouchReleaseHelper_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in MultitouchReleaseHelper_Access_Array_Access_Array_Object'Class then MultitouchReleaseHelper_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References;

with org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.input.motion.button.ReleaseHelper_Package; use org.allbinary.input.motion.button.ReleaseHelper_Package;
limited with org.allbinary.input.motion.button.TouchButtonRecognizer_Package;
with org.allbinary.input.motion.button.TouchButtonRecognizer_Package_References;
limited with org.allbinary.input.motion.button.TouchButtonInput_Package;
with org.allbinary.input.motion.button.TouchButtonInput_Package_References;

package org.allbinary.input.motion.button.MultitouchReleaseHelper_Package is

   package Reference_Types is
   subtype TouchButtonRecognizer_Access is org.allbinary.input.motion.button.TouchButtonRecognizer_Package_References.TouchButtonRecognizer_Access;
   use type TouchButtonRecognizer_Access;
   subtype TouchButtonRecognizer_Access_Array is org.allbinary.input.motion.button.TouchButtonRecognizer_Package_References.TouchButtonRecognizer_Access_Array;
   use type TouchButtonRecognizer_Access_Array;
   subtype TouchButtonRecognizer_Access_Array_Access is org.allbinary.input.motion.button.TouchButtonRecognizer_Package_References.TouchButtonRecognizer_Access_Array_Access;
   use type TouchButtonRecognizer_Access_Array_Access;
   subtype TouchButtonRecognizer_Access_Array_Access_Array is org.allbinary.input.motion.button.TouchButtonRecognizer_Package_References.TouchButtonRecognizer_Access_Array_Access_Array;
   use type TouchButtonRecognizer_Access_Array_Access_Array;
   subtype TouchButtonRecognizer_Access_Array_Access_Array_Access is org.allbinary.input.motion.button.TouchButtonRecognizer_Package_References.TouchButtonRecognizer_Access_Array_Access_Array_Access;
   use type TouchButtonRecognizer_Access_Array_Access_Array_Access;
   subtype TouchButtonInput_Access is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access;
   use type TouchButtonInput_Access;
   subtype TouchButtonInput_Access_Array is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access_Array;
   use type TouchButtonInput_Access_Array;
   subtype TouchButtonInput_Access_Array_Access is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access_Array_Access;
   use type TouchButtonInput_Access_Array_Access;
   subtype TouchButtonInput_Access_Array_Access_Array is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access_Array_Access_Array;
   use type TouchButtonInput_Access_Array_Access_Array;
   subtype TouchButtonInput_Access_Array_Access_Array_Access is org.allbinary.input.motion.button.TouchButtonInput_Package_References.TouchButtonInput_Access_Array_Access_Array_Access;
   use type TouchButtonInput_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype MultitouchReleaseHelper_Access is org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.MultitouchReleaseHelper_Access;
   function "=" (Left, Right : MultitouchReleaseHelper_Access) return Boolean renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References."=";
   subtype MultitouchReleaseHelper_Access_Array is org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.MultitouchReleaseHelper_Access_Array;
   function "=" (Left, Right : MultitouchReleaseHelper_Access_Array) return Boolean renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References."=";
   subtype MultitouchReleaseHelper_Access_Array_Access is org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.MultitouchReleaseHelper_Access_Array_Access;
   function "=" (Left, Right : MultitouchReleaseHelper_Access_Array_Access) return Boolean renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References."=";
   function Java_Box (Value : MultitouchReleaseHelper_Access_Array_Access) return Java_Object_Access renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.Java_Box;
   function Java_Unbox_MultitouchReleaseHelper_Access_Array (Value : access Java_Object'Class) return MultitouchReleaseHelper_Access_Array_Access renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.Java_Unbox_MultitouchReleaseHelper_Access_Array;
   subtype MultitouchReleaseHelper_Access_Array_Access_Array is org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.MultitouchReleaseHelper_Access_Array_Access_Array;
   function "=" (Left, Right : MultitouchReleaseHelper_Access_Array_Access_Array) return Boolean renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References."=";
   subtype MultitouchReleaseHelper_Access_Array_Access_Array_Access is org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.MultitouchReleaseHelper_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MultitouchReleaseHelper_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References."=";
   function Java_Box (Value : MultitouchReleaseHelper_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.Java_Box;
   function Java_Unbox_MultitouchReleaseHelper_Access_Array_Access_Array (Value : access Java_Object'Class) return MultitouchReleaseHelper_Access_Array_Access_Array_Access renames org.allbinary.input.motion.button.MultitouchReleaseHelper_Package_References.Java_Unbox_MultitouchReleaseHelper_Access_Array_Access_Array;

   type MultitouchReleaseHelper is new ReleaseHelper with null record;

   procedure Initialize (This : in out MultitouchReleaseHelper'Class; touchButtonRecognizer_Param : access TouchButtonRecognizer_Package.TouchButtonRecognizer'Class);
   function Create (touchButtonRecognizer_Param : access TouchButtonRecognizer_Package.TouchButtonRecognizer'Class) return MultitouchReleaseHelper_Access;
   procedure release (This : in out MultitouchReleaseHelper; touchButtonInput_Param : access TouchButtonInput_Package.TouchButtonInput'Class; deviceId : Integer);

end org.allbinary.input.motion.button.MultitouchReleaseHelper_Package;


