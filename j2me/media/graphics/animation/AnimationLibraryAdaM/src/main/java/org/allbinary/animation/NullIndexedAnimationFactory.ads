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
limited with org.allbinary.animation.NullIndexedAnimationFactory_Package;
package org.allbinary.animation.NullIndexedAnimationFactory_Package_References is
   type NullIndexedAnimationFactory_Access is access all org.allbinary.animation.NullIndexedAnimationFactory_Package.NullIndexedAnimationFactory'Class;
   type NullIndexedAnimationFactory_Access_Array is array (Natural range <>) of NullIndexedAnimationFactory_Access;
   type NullIndexedAnimationFactory_Access_Array_Access is access all NullIndexedAnimationFactory_Access_Array;
   type NullIndexedAnimationFactory_Access_Array_Access_Array is array (Natural range <>) of NullIndexedAnimationFactory_Access_Array_Access;
   type NullIndexedAnimationFactory_Access_Array_Access_Array_Access is access all NullIndexedAnimationFactory_Access_Array_Access_Array;
   type NullIndexedAnimationFactory_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : NullIndexedAnimationFactory_Access_Array_Access;
   end record;
   function Java_Box (Value : NullIndexedAnimationFactory_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new NullIndexedAnimationFactory_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_NullIndexedAnimationFactory_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return NullIndexedAnimationFactory_Access_Array_Access is (if Value /= null and then Value.all in NullIndexedAnimationFactory_Access_Array_Object'Class then NullIndexedAnimationFactory_Access_Array_Object'Class (Value.all).Value else null);
   type NullIndexedAnimationFactory_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : NullIndexedAnimationFactory_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : NullIndexedAnimationFactory_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new NullIndexedAnimationFactory_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_NullIndexedAnimationFactory_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return NullIndexedAnimationFactory_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in NullIndexedAnimationFactory_Access_Array_Access_Array_Object'Class then NullIndexedAnimationFactory_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.animation.NullIndexedAnimationFactory_Package_References;

with org.allbinary.animation.NullIndexedAnimationFactory_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.media.ScaleProperties_Package; use org.allbinary.media.ScaleProperties_Package;
with org.allbinary.animation.AnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.AnimationInterfaceFactoryInterface_Package;
with org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package;
limited with org.allbinary.animation.IndexedAnimation_Package;
with org.allbinary.animation.IndexedAnimation_Package_References;
limited with org.allbinary.animation.Animation_Package;
with org.allbinary.animation.Animation_Package_References;

package org.allbinary.animation.NullIndexedAnimationFactory_Package is

   package ScaleProperties_Package renames Standard.org.allbinary.media.ScaleProperties_Package;
   package Reference_Types is
   subtype IndexedAnimation_Access is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access;
   use type IndexedAnimation_Access;
   subtype IndexedAnimation_Access_Array is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access_Array;
   use type IndexedAnimation_Access_Array;
   subtype IndexedAnimation_Access_Array_Access is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access_Array_Access;
   use type IndexedAnimation_Access_Array_Access;
   subtype IndexedAnimation_Access_Array_Access_Array is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access_Array_Access_Array;
   use type IndexedAnimation_Access_Array_Access_Array;
   subtype IndexedAnimation_Access_Array_Access_Array_Access is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access_Array_Access_Array_Access;
   use type IndexedAnimation_Access_Array_Access_Array_Access;
   subtype Animation_Access is org.allbinary.animation.Animation_Package_References.Animation_Access;
   use type Animation_Access;
   subtype Animation_Access_Array is org.allbinary.animation.Animation_Package_References.Animation_Access_Array;
   use type Animation_Access_Array;
   subtype Animation_Access_Array_Access is org.allbinary.animation.Animation_Package_References.Animation_Access_Array_Access;
   use type Animation_Access_Array_Access;
   subtype Animation_Access_Array_Access_Array is org.allbinary.animation.Animation_Package_References.Animation_Access_Array_Access_Array;
   use type Animation_Access_Array_Access_Array;
   subtype Animation_Access_Array_Access_Array_Access is org.allbinary.animation.Animation_Package_References.Animation_Access_Array_Access_Array_Access;
   use type Animation_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype NullIndexedAnimationFactory_Access is org.allbinary.animation.NullIndexedAnimationFactory_Package_References.NullIndexedAnimationFactory_Access;
   function "=" (Left, Right : NullIndexedAnimationFactory_Access) return Boolean renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References."=";
   subtype NullIndexedAnimationFactory_Access_Array is org.allbinary.animation.NullIndexedAnimationFactory_Package_References.NullIndexedAnimationFactory_Access_Array;
   function "=" (Left, Right : NullIndexedAnimationFactory_Access_Array) return Boolean renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References."=";
   subtype NullIndexedAnimationFactory_Access_Array_Access is org.allbinary.animation.NullIndexedAnimationFactory_Package_References.NullIndexedAnimationFactory_Access_Array_Access;
   function "=" (Left, Right : NullIndexedAnimationFactory_Access_Array_Access) return Boolean renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References."=";
   function Java_Box (Value : NullIndexedAnimationFactory_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References.Java_Box;
   function Java_Unbox_NullIndexedAnimationFactory_Access_Array (Value : access Java_Object'Class) return NullIndexedAnimationFactory_Access_Array_Access renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References.Java_Unbox_NullIndexedAnimationFactory_Access_Array;
   subtype NullIndexedAnimationFactory_Access_Array_Access_Array is org.allbinary.animation.NullIndexedAnimationFactory_Package_References.NullIndexedAnimationFactory_Access_Array_Access_Array;
   function "=" (Left, Right : NullIndexedAnimationFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References."=";
   subtype NullIndexedAnimationFactory_Access_Array_Access_Array_Access is org.allbinary.animation.NullIndexedAnimationFactory_Package_References.NullIndexedAnimationFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NullIndexedAnimationFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References."=";
   function Java_Box (Value : NullIndexedAnimationFactory_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References.Java_Box;
   function Java_Unbox_NullIndexedAnimationFactory_Access_Array_Access_Array (Value : access Java_Object'Class) return NullIndexedAnimationFactory_Access_Array_Access_Array_Access renames org.allbinary.animation.NullIndexedAnimationFactory_Package_References.Java_Unbox_NullIndexedAnimationFactory_Access_Array_Access_Array;

   type NullIndexedAnimationFactory is new Java_Object and AnimationInterfaceFactoryInterface and ProceduralAnimationInterfaceFactoryInterface with record
      NULL_ANIMATION : Animation_Access;
   end record;
   NULL_INDEXED_ANIMATION_ARRAY : IndexedAnimation_Access_Array_Access;
   NULL_INDEXED_ANIMATION_FACTORY : NullIndexedAnimationFactory_Access;

   procedure Initialize (This : in out NullIndexedAnimationFactory'Class);
   function Create return NullIndexedAnimationFactory_Access;
   function getFactoryInstance return NullIndexedAnimationFactory_Access;
   function getInstance (This : in out NullIndexedAnimationFactory; instanceId : Integer) return Animation_Access;
   procedure getInstance (This : in out NullIndexedAnimationFactory; instanceId : Integer);
   function getInstanceAnimation (This : in out NullIndexedAnimationFactory; animationInterface_Param : access Animation_Package.Animation'Class) return Animation_Access;
   procedure getInstanceAnimation (This : in out NullIndexedAnimationFactory; animationInterface_Param : access Animation_Package.Animation'Class);
   procedure setInitialScale (This : in out NullIndexedAnimationFactory; scaleProperties_Param : access ScaleProperties_Package.ScaleProperties'Class);

end org.allbinary.animation.NullIndexedAnimationFactory_Package;


