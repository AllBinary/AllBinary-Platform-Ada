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
limited with org.allbinary.animation.NullAnimationFactory_Package;
package org.allbinary.animation.NullAnimationFactory_Package_References is
   type NullAnimationFactory_Access is access all org.allbinary.animation.NullAnimationFactory_Package.NullAnimationFactory'Class;
   type NullAnimationFactory_Access_Array is array (Natural range <>) of NullAnimationFactory_Access;
   type NullAnimationFactory_Access_Array_Access is access all NullAnimationFactory_Access_Array;
   type NullAnimationFactory_Access_Array_Access_Array is array (Natural range <>) of NullAnimationFactory_Access_Array_Access;
   type NullAnimationFactory_Access_Array_Access_Array_Access is access all NullAnimationFactory_Access_Array_Access_Array;
   type NullAnimationFactory_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : NullAnimationFactory_Access_Array_Access;
   end record;
   function Java_Box (Value : NullAnimationFactory_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new NullAnimationFactory_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_NullAnimationFactory_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return NullAnimationFactory_Access_Array_Access is (if Value /= null and then Value.all in NullAnimationFactory_Access_Array_Object'Class then NullAnimationFactory_Access_Array_Object'Class (Value.all).Value else null);
   type NullAnimationFactory_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : NullAnimationFactory_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : NullAnimationFactory_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new NullAnimationFactory_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_NullAnimationFactory_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return NullAnimationFactory_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in NullAnimationFactory_Access_Array_Access_Array_Object'Class then NullAnimationFactory_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.animation.NullAnimationFactory_Package_References;

with org.allbinary.animation.NullAnimationFactory_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.media.ScaleProperties_Package; use org.allbinary.media.ScaleProperties_Package;
with org.allbinary.animation.AnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.AnimationInterfaceFactoryInterface_Package;
with org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package;
with org.allbinary.animation.Animation_Package; use org.allbinary.animation.Animation_Package;

package org.allbinary.animation.NullAnimationFactory_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package ScaleProperties_Package renames Standard.org.allbinary.media.ScaleProperties_Package;
   package Reference_Types is
   end Reference_Types;
   use Reference_Types;


   subtype NullAnimationFactory_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access;
   function "=" (Left, Right : NullAnimationFactory_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   subtype NullAnimationFactory_Access_Array is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array;
   function "=" (Left, Right : NullAnimationFactory_Access_Array) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   subtype NullAnimationFactory_Access_Array_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access;
   function "=" (Left, Right : NullAnimationFactory_Access_Array_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   function Java_Box (Value : NullAnimationFactory_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.NullAnimationFactory_Package_References.Java_Box;
   function Java_Unbox_NullAnimationFactory_Access_Array (Value : access Java_Object'Class) return NullAnimationFactory_Access_Array_Access renames org.allbinary.animation.NullAnimationFactory_Package_References.Java_Unbox_NullAnimationFactory_Access_Array;
   subtype NullAnimationFactory_Access_Array_Access_Array is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access_Array;
   function "=" (Left, Right : NullAnimationFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   subtype NullAnimationFactory_Access_Array_Access_Array_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NullAnimationFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   function Java_Box (Value : NullAnimationFactory_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.NullAnimationFactory_Package_References.Java_Box;
   function Java_Unbox_NullAnimationFactory_Access_Array_Access_Array (Value : access Java_Object'Class) return NullAnimationFactory_Access_Array_Access_Array_Access renames org.allbinary.animation.NullAnimationFactory_Package_References.Java_Unbox_NullAnimationFactory_Access_Array_Access_Array;

   type NullAnimationFactory is new Java_Object and AnimationInterfaceFactoryInterface and ProceduralAnimationInterfaceFactoryInterface with record
      NULL_ANIMATION : Animation_Access;
      EMPTY_ARRAY : Animation_Access_Array_Access;
   end record;
   NULL_NOT_FOR_USE_ANIMATION_FACTORY : NullAnimationFactory_Access;
   NULL_ANIMATION_FACTORY : NullAnimationFactory_Access;

   procedure Initialize (This : in out NullAnimationFactory'Class);
   function Create return NullAnimationFactory_Access;
   function getFactoryInstance return NullAnimationFactory_Access;
   function getInstance (This : in out NullAnimationFactory; instanceId : Integer) return Animation_Access;
   procedure getInstance (This : in out NullAnimationFactory; instanceId : Integer);
   function getInstanceAnimation (This : in out NullAnimationFactory; animationInterface_Param : access Animation_Package.Animation'Class) return Animation_Access;
   procedure getInstanceAnimation (This : in out NullAnimationFactory; animationInterface_Param : access Animation_Package.Animation'Class);
   procedure setInitialScale (This : in out NullAnimationFactory; scaleProperties_Param : access ScaleProperties_Package.ScaleProperties'Class);

end org.allbinary.animation.NullAnimationFactory_Package;

with AllBinary_Java;
limited with org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package;
package org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References is
   type NullAnimationFactory_Anon_NULL_ANIMATION_1_Access is access all org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package.NullAnimationFactory_Anon_NULL_ANIMATION_1'Class;
   type NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array is array (Natural range <>) of NullAnimationFactory_Anon_NULL_ANIMATION_1_Access;
   type NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access is access all NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array;
   type NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array is array (Natural range <>) of NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access;
   type NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access is access all NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array;
   type NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access;
   end record;
   function Java_Box (Value : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access is (if Value /= null and then Value.all in NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Object'Class then NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Object'Class (Value.all).Value else null);
   type NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Object'Class then NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References;

with org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.media.ScaleProperties_Package; use org.allbinary.media.ScaleProperties_Package;
with org.allbinary.animation.Animation_Package; use org.allbinary.animation.Animation_Package;
with org.allbinary.animation.AnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.AnimationInterfaceFactoryInterface_Package;
with org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package;
limited with org.allbinary.animation.NullAnimationFactory_Package;
with org.allbinary.animation.NullAnimationFactory_Package_References;

package org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package ScaleProperties_Package renames Standard.org.allbinary.media.ScaleProperties_Package;
   package Reference_Types is
   subtype NullAnimationFactory_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access;
   use type NullAnimationFactory_Access;
   subtype NullAnimationFactory_Access_Array is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array;
   use type NullAnimationFactory_Access_Array;
   subtype NullAnimationFactory_Access_Array_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access;
   use type NullAnimationFactory_Access_Array_Access;
   subtype NullAnimationFactory_Access_Array_Access_Array is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access_Array;
   use type NullAnimationFactory_Access_Array_Access_Array;
   subtype NullAnimationFactory_Access_Array_Access_Array_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access_Array_Access;
   use type NullAnimationFactory_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype NullAnimationFactory_Anon_NULL_ANIMATION_1_Access is org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.NullAnimationFactory_Anon_NULL_ANIMATION_1_Access;
   function "=" (Left, Right : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References."=";
   subtype NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array is org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array;
   function "=" (Left, Right : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array) return Boolean renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References."=";
   subtype NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access is org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access;
   function "=" (Left, Right : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References."=";
   function Java_Box (Value : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.Java_Box;
   function Java_Unbox_NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array (Value : access Java_Object'Class) return NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.Java_Unbox_NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array;
   subtype NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array is org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array;
   function "=" (Left, Right : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References."=";
   subtype NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access is org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References."=";
   function Java_Box (Value : NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.Java_Box;
   function Java_Unbox_NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array (Value : access Java_Object'Class) return NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array_Access renames org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package_References.Java_Unbox_NullAnimationFactory_Anon_NULL_ANIMATION_1_Access_Array_Access_Array;

   type NullAnimationFactory_Anon_NULL_ANIMATION_1 is new Animation_Package.Animation with null record;

   procedure Initialize (This : in out NullAnimationFactory_Anon_NULL_ANIMATION_1'Class);
   function Create return NullAnimationFactory_Anon_NULL_ANIMATION_1_Access;
   procedure paintXY (This : in out NullAnimationFactory_Anon_NULL_ANIMATION_1; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer);

end org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package;


