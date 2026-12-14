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
limited with org.allbinary.game.layer.weapon.DamageWeaponLayer_Package;
package org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References is
   type DamageWeaponLayer_Access is access all org.allbinary.game.layer.weapon.DamageWeaponLayer_Package.DamageWeaponLayer'Class;
   type DamageWeaponLayer_Access_Array is array (Natural range <>) of DamageWeaponLayer_Access;
   type DamageWeaponLayer_Access_Array_Access is access all DamageWeaponLayer_Access_Array;
   type DamageWeaponLayer_Access_Array_Access_Array is array (Natural range <>) of DamageWeaponLayer_Access_Array_Access;
   type DamageWeaponLayer_Access_Array_Access_Array_Access is access all DamageWeaponLayer_Access_Array_Access_Array;
   type DamageWeaponLayer_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : DamageWeaponLayer_Access_Array_Access;
   end record;
   function Java_Box (Value : DamageWeaponLayer_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new DamageWeaponLayer_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_DamageWeaponLayer_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return DamageWeaponLayer_Access_Array_Access is (if Value /= null and then Value.all in DamageWeaponLayer_Access_Array_Object'Class then DamageWeaponLayer_Access_Array_Object'Class (Value.all).Value else null);
   type DamageWeaponLayer_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : DamageWeaponLayer_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : DamageWeaponLayer_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new DamageWeaponLayer_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_DamageWeaponLayer_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return DamageWeaponLayer_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in DamageWeaponLayer_Access_Array_Access_Array_Object'Class then DamageWeaponLayer_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References;

with org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.animation.Animation_Package; use org.allbinary.animation.Animation_Package;
with org.allbinary.game.multiplayer.layer.RemoteInfo_Package; use org.allbinary.game.multiplayer.layer.RemoteInfo_Package;
with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.physics.movement.Movement_Package; use org.allbinary.physics.movement.Movement_Package;
with org.allbinary.view.ViewPositionBase_Package; use org.allbinary.view.ViewPositionBase_Package;
with org.allbinary.game.layer.weapon.WeaponLayer_Package; use org.allbinary.game.layer.weapon.WeaponLayer_Package;

package org.allbinary.game.layer.weapon.DamageWeaponLayer_Package is

   package Animation_Package renames Standard.org.allbinary.animation.Animation_Package;
   package RemoteInfo_Package renames Standard.org.allbinary.game.multiplayer.layer.RemoteInfo_Package;
   package Rectangle_Package renames Standard.org.allbinary.graphics.Rectangle_Package;
   package Movement_Package renames Standard.org.allbinary.physics.movement.Movement_Package;
   package ViewPositionBase_Package renames Standard.org.allbinary.view.ViewPositionBase_Package;
   package Reference_Types is
   end Reference_Types;
   use Reference_Types;


   subtype DamageWeaponLayer_Access is org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.DamageWeaponLayer_Access;
   function "=" (Left, Right : DamageWeaponLayer_Access) return Boolean renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References."=";
   subtype DamageWeaponLayer_Access_Array is org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.DamageWeaponLayer_Access_Array;
   function "=" (Left, Right : DamageWeaponLayer_Access_Array) return Boolean renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References."=";
   subtype DamageWeaponLayer_Access_Array_Access is org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.DamageWeaponLayer_Access_Array_Access;
   function "=" (Left, Right : DamageWeaponLayer_Access_Array_Access) return Boolean renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References."=";
   function Java_Box (Value : DamageWeaponLayer_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.Java_Box;
   function Java_Unbox_DamageWeaponLayer_Access_Array (Value : access Java_Object'Class) return DamageWeaponLayer_Access_Array_Access renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.Java_Unbox_DamageWeaponLayer_Access_Array;
   subtype DamageWeaponLayer_Access_Array_Access_Array is org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.DamageWeaponLayer_Access_Array_Access_Array;
   function "=" (Left, Right : DamageWeaponLayer_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References."=";
   subtype DamageWeaponLayer_Access_Array_Access_Array_Access is org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.DamageWeaponLayer_Access_Array_Access_Array_Access;
   function "=" (Left, Right : DamageWeaponLayer_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References."=";
   function Java_Box (Value : DamageWeaponLayer_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.Java_Box;
   function Java_Unbox_DamageWeaponLayer_Access_Array_Access_Array (Value : access Java_Object'Class) return DamageWeaponLayer_Access_Array_Access_Array_Access renames org.allbinary.game.layer.weapon.DamageWeaponLayer_Package_References.Java_Unbox_DamageWeaponLayer_Access_Array_Access_Array;

   type DamageWeaponLayer is new WeaponLayer with null record;

   procedure Initialize (This : in out DamageWeaponLayer'Class; name : Unbounded_String; remoteInfo_Param : access RemoteInfo_Package.RemoteInfo'Class; movement_Param : access Movement_Package.Movement'Class; animationInterface_Param : access Animation_Package.Animation'Class; destroyedAnimationInterface_Param : access Animation_Package.Animation'Class; rectangle_Param : access Rectangle_Package.Rectangle'Class; viewPosition_Param : access ViewPositionBase_Package.ViewPositionBase'Class; username : Unbounded_String; actorSessionId : Integer; id : Integer; multiPlayerType : Integer);
   function Create (name : Unbounded_String; remoteInfo_Param : access RemoteInfo_Package.RemoteInfo'Class; movement_Param : access Movement_Package.Movement'Class; animationInterface_Param : access Animation_Package.Animation'Class; destroyedAnimationInterface_Param : access Animation_Package.Animation'Class; rectangle_Param : access Rectangle_Package.Rectangle'Class; viewPosition_Param : access ViewPositionBase_Package.ViewPositionBase'Class; username : Unbounded_String; actorSessionId : Integer; id : Integer; multiPlayerType : Integer) return DamageWeaponLayer_Access;
   function getStaticType return Integer renames WeaponLayer_Package.getStaticType;

end org.allbinary.game.layer.weapon.DamageWeaponLayer_Package;


