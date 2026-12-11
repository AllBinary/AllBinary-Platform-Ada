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
limited with org.allbinary.animation.NullRotationAnimation2_Package;
package org.allbinary.animation.NullRotationAnimation2_Package_References is
   type NullRotationAnimation2_Access is access all org.allbinary.animation.NullRotationAnimation2_Package.NullRotationAnimation2'Class;
   type NullRotationAnimation2_Access_Array is array (Natural range <>) of NullRotationAnimation2_Access;
   type NullRotationAnimation2_Access_Array_Access is access all NullRotationAnimation2_Access_Array;
   type NullRotationAnimation2_Access_Array_Access_Array is array (Natural range <>) of NullRotationAnimation2_Access_Array_Access;
   type NullRotationAnimation2_Access_Array_Access_Array_Access is access all NullRotationAnimation2_Access_Array_Access_Array;
   type NullRotationAnimation2_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : NullRotationAnimation2_Access_Array_Access;
   end record;
   function Java_Box (Value : NullRotationAnimation2_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new NullRotationAnimation2_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_NullRotationAnimation2_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return NullRotationAnimation2_Access_Array_Access is (if Value /= null and then Value.all in NullRotationAnimation2_Access_Array_Object'Class then NullRotationAnimation2_Access_Array_Object'Class (Value.all).Value else null);
   type NullRotationAnimation2_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : NullRotationAnimation2_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : NullRotationAnimation2_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new NullRotationAnimation2_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_NullRotationAnimation2_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return NullRotationAnimation2_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in NullRotationAnimation2_Access_Array_Access_Array_Object'Class then NullRotationAnimation2_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.animation.NullRotationAnimation2_Package_References;

with org.allbinary.animation.NullRotationAnimation2_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.animation.NullRotationAnimation_Package; use org.allbinary.animation.NullRotationAnimation_Package;

package org.allbinary.animation.NullRotationAnimation2_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package Reference_Types is
   end Reference_Types;
   use Reference_Types;


   subtype NullRotationAnimation2_Access is org.allbinary.animation.NullRotationAnimation2_Package_References.NullRotationAnimation2_Access;
   function "=" (Left, Right : NullRotationAnimation2_Access) return Boolean renames org.allbinary.animation.NullRotationAnimation2_Package_References."=";
   subtype NullRotationAnimation2_Access_Array is org.allbinary.animation.NullRotationAnimation2_Package_References.NullRotationAnimation2_Access_Array;
   function "=" (Left, Right : NullRotationAnimation2_Access_Array) return Boolean renames org.allbinary.animation.NullRotationAnimation2_Package_References."=";
   subtype NullRotationAnimation2_Access_Array_Access is org.allbinary.animation.NullRotationAnimation2_Package_References.NullRotationAnimation2_Access_Array_Access;
   function "=" (Left, Right : NullRotationAnimation2_Access_Array_Access) return Boolean renames org.allbinary.animation.NullRotationAnimation2_Package_References."=";
   function Java_Box (Value : NullRotationAnimation2_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.NullRotationAnimation2_Package_References.Java_Box;
   function Java_Unbox_NullRotationAnimation2_Access_Array (Value : access Java_Object'Class) return NullRotationAnimation2_Access_Array_Access renames org.allbinary.animation.NullRotationAnimation2_Package_References.Java_Unbox_NullRotationAnimation2_Access_Array;
   subtype NullRotationAnimation2_Access_Array_Access_Array is org.allbinary.animation.NullRotationAnimation2_Package_References.NullRotationAnimation2_Access_Array_Access_Array;
   function "=" (Left, Right : NullRotationAnimation2_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.NullRotationAnimation2_Package_References."=";
   subtype NullRotationAnimation2_Access_Array_Access_Array_Access is org.allbinary.animation.NullRotationAnimation2_Package_References.NullRotationAnimation2_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NullRotationAnimation2_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.NullRotationAnimation2_Package_References."=";
   function Java_Box (Value : NullRotationAnimation2_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.NullRotationAnimation2_Package_References.Java_Box;
   function Java_Unbox_NullRotationAnimation2_Access_Array_Access_Array (Value : access Java_Object'Class) return NullRotationAnimation2_Access_Array_Access_Array_Access renames org.allbinary.animation.NullRotationAnimation2_Package_References.Java_Unbox_NullRotationAnimation2_Access_Array_Access_Array;

   type NullRotationAnimation2 is new NullRotationAnimation with null record;

   procedure Initialize (This : in out NullRotationAnimation2'Class);
   function Create return NullRotationAnimation2_Access;
   procedure paintXY (This : in out NullRotationAnimation2; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer);

end org.allbinary.animation.NullRotationAnimation2_Package;


