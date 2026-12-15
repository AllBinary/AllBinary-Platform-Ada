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
limited with org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package;
package org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References is
   type ColorCompositeSpriteIndexedAnimationFactory_Access is access all org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package.ColorCompositeSpriteIndexedAnimationFactory'Class;
   type ColorCompositeSpriteIndexedAnimationFactory_Access_Array is array (Natural range <>) of ColorCompositeSpriteIndexedAnimationFactory_Access;
   type ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access is access all ColorCompositeSpriteIndexedAnimationFactory_Access_Array;
   type ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array is array (Natural range <>) of ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access;
   type ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access is access all ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array;
   type ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access;
   end record;
   function Java_Box (Value : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ColorCompositeSpriteIndexedAnimationFactory_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access is (if Value /= null and then Value.all in ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Object'Class then ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Object'Class (Value.all).Value else null);
   type ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Object'Class then ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References;

with org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with org.allbinary.animation.Animation_Package; use org.allbinary.animation.Animation_Package;
with org.allbinary.animation.AnimationBehaviorFactory_Package; use org.allbinary.animation.AnimationBehaviorFactory_Package;
with org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package;
with org.allbinary.animation.image.BaseImageAnimationFactory_Package; use org.allbinary.animation.image.BaseImageAnimationFactory_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
limited with org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil_Package;
with org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil_Package_References;

package org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package is

   package Image_Package renames Standard.javax.microedition.lcdui.Image_Package;
   package Animation_Package renames Standard.org.allbinary.animation.Animation_Package;
   package AnimationBehaviorFactory_Package renames Standard.org.allbinary.animation.AnimationBehaviorFactory_Package;
   package ProceduralAnimationInterfaceFactoryInterface_Package renames Standard.org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package;
   package BaseImageAnimationFactory_Package renames Standard.org.allbinary.animation.image.BaseImageAnimationFactory_Package;
   package BasicColor_Package renames Standard.org.allbinary.graphics.color.BasicColor_Package;
   package AnimationFactorySpriteScaleUtil_Package renames Standard.org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil_Package;
   package Reference_Types is
   subtype AnimationFactorySpriteScaleUtil_Access is org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil_Package_References.AnimationFactorySpriteScaleUtil_Access;
   use type AnimationFactorySpriteScaleUtil_Access;
   subtype AnimationFactorySpriteScaleUtil_Access_Array is org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil_Package_References.AnimationFactorySpriteScaleUtil_Access_Array;
   use type AnimationFactorySpriteScaleUtil_Access_Array;
   subtype AnimationFactorySpriteScaleUtil_Access_Array_Access is org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil_Package_References.AnimationFactorySpriteScaleUtil_Access_Array_Access;
   use type AnimationFactorySpriteScaleUtil_Access_Array_Access;
   subtype AnimationFactorySpriteScaleUtil_Access_Array_Access_Array is org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil_Package_References.AnimationFactorySpriteScaleUtil_Access_Array_Access_Array;
   use type AnimationFactorySpriteScaleUtil_Access_Array_Access_Array;
   subtype AnimationFactorySpriteScaleUtil_Access_Array_Access_Array_Access is org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil_Package_References.AnimationFactorySpriteScaleUtil_Access_Array_Access_Array_Access;
   use type AnimationFactorySpriteScaleUtil_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype ColorCompositeSpriteIndexedAnimationFactory_Access is org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.ColorCompositeSpriteIndexedAnimationFactory_Access;
   function "=" (Left, Right : ColorCompositeSpriteIndexedAnimationFactory_Access) return Boolean renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References."=";
   subtype ColorCompositeSpriteIndexedAnimationFactory_Access_Array is org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.ColorCompositeSpriteIndexedAnimationFactory_Access_Array;
   function "=" (Left, Right : ColorCompositeSpriteIndexedAnimationFactory_Access_Array) return Boolean renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References."=";
   subtype ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access is org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access;
   function "=" (Left, Right : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access) return Boolean renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References."=";
   function Java_Box (Value : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.Java_Box;
   function Java_Unbox_ColorCompositeSpriteIndexedAnimationFactory_Access_Array (Value : access Java_Object'Class) return ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.Java_Unbox_ColorCompositeSpriteIndexedAnimationFactory_Access_Array;
   subtype ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array is org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array;
   function "=" (Left, Right : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References."=";
   subtype ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access is org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References."=";
   function Java_Box (Value : ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.Java_Box;
   function Java_Unbox_ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array (Value : access Java_Object'Class) return ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array_Access renames org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package_References.Java_Unbox_ColorCompositeSpriteIndexedAnimationFactory_Access_Array_Access_Array;

   type ColorCompositeSpriteIndexedAnimationFactory is new BaseImageAnimationFactory and ProceduralAnimationInterfaceFactoryInterface with record
      animationFactorySpriteScaleUtil : AnimationFactorySpriteScaleUtil_Access;
      basicColorArray : BasicColor_Access_Array_Access;
   end record;

   procedure Initialize (This : in out ColorCompositeSpriteIndexedAnimationFactory'Class; image_Param : access Image_Package.Image'Class; basicColorArray : BasicColor_Access_Array_Access; width : Integer; height : Integer; animationBehaviorFactory_Param : access AnimationBehaviorFactory_Package.AnimationBehaviorFactory'Class);
   function Create (image_Param : access Image_Package.Image'Class; basicColorArray : BasicColor_Access_Array_Access; width : Integer; height : Integer; animationBehaviorFactory_Param : access AnimationBehaviorFactory_Package.AnimationBehaviorFactory'Class) return ColorCompositeSpriteIndexedAnimationFactory_Access;
   function getInstance (This : in out ColorCompositeSpriteIndexedAnimationFactory; instanceId : Integer) return Animation_Access;
   procedure getInstance (This : in out ColorCompositeSpriteIndexedAnimationFactory; instanceId : Integer);
   function getInstanceAnimation (This : in out ColorCompositeSpriteIndexedAnimationFactory; animationInterface_Param : access Animation_Package.Animation'Class) return Animation_Access;
   procedure getInstanceAnimation (This : in out ColorCompositeSpriteIndexedAnimationFactory; animationInterface_Param : access Animation_Package.Animation'Class);

end org.allbinary.animation.image.sprite.ColorCompositeSpriteIndexedAnimationFactory_Package;


