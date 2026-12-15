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


with org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package; use org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package;
with org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package; use org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package;
with org.allbinary.game.layer.weapon.SimpleWeaponLayer_Package; use org.allbinary.game.layer.weapon.SimpleWeaponLayer_Package;
with org.allbinary.game.multiplayer.layer.RemoteInfo_Package; use org.allbinary.game.multiplayer.layer.RemoteInfo_Package;
with org.allbinary.graphics.PointFactory_Package; use org.allbinary.graphics.PointFactory_Package;
with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.media.audio.SecondaryPlayerQueueFactory_Package; use org.allbinary.media.audio.SecondaryPlayerQueueFactory_Package;
with org.allbinary.physics.movement.NoMovementFactory_Package; use org.allbinary.physics.movement.NoMovementFactory_Package;
with org.allbinary.view.ViewPositionBase_Package; use org.allbinary.view.ViewPositionBase_Package;
with org.allbinary.view.event.ViewPositionEventHandler_Package; use org.allbinary.view.event.ViewPositionEventHandler_Package;
with org.allbinary.view.event.ViewPositionEventHandler_Package_References;
with org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package; use org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.animation.Animation_Package;
with org.allbinary.animation.AnimationInterfaceFactoryInterface_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package;
with org.allbinary.game.layer.resources.BasicGameResources_Package;
with org.allbinary.game.layer.CollidableCompositeLayer_Package;
with org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package;
with org.allbinary.media.audio.CompositeSound_Package;
with org.allbinary.logic.util.event.EventListenerInterface_Package;
with org.allbinary.game.resource.FeaturedResourceFactory_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package;
with org.allbinary.physics.movement.Movement_Package;
with org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer_Package;
with org.allbinary.media.audio.PlayerQueue_Package;
with org.allbinary.media.audio.Sound_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.view.event.ViewPositionEvent_Package;
with org.allbinary.game.layer.weapon.WeaponLayer_Package;
with org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package; pragma Elaborate (org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package);
with org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package; pragma Elaborate (org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package);
with org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package; pragma Elaborate (org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package);
with org.allbinary.game.layer.weapon.SimpleWeaponLayer_Package; pragma Elaborate (org.allbinary.game.layer.weapon.SimpleWeaponLayer_Package);
with org.allbinary.game.multiplayer.layer.RemoteInfo_Package; pragma Elaborate (org.allbinary.game.multiplayer.layer.RemoteInfo_Package);
with org.allbinary.graphics.PointFactory_Package; pragma Elaborate (org.allbinary.graphics.PointFactory_Package);
with org.allbinary.graphics.Rectangle_Package; pragma Elaborate (org.allbinary.graphics.Rectangle_Package);
with org.allbinary.media.audio.SecondaryPlayerQueueFactory_Package; pragma Elaborate (org.allbinary.media.audio.SecondaryPlayerQueueFactory_Package);
with org.allbinary.physics.movement.NoMovementFactory_Package; pragma Elaborate (org.allbinary.physics.movement.NoMovementFactory_Package);
with org.allbinary.view.event.ViewPositionEventHandler_Package; pragma Elaborate (org.allbinary.view.event.ViewPositionEventHandler_Package);

package body org.allbinary.game.ag.layer.weapon.mine.MineLayer_Package is

   package DropWeaponSound_Package renames Standard.org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package;
   package FeaturedAnimationInterfaceFactoryInterfaceFactory_Package renames Standard.org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package;
   package RemoteInfo_Package renames Standard.org.allbinary.game.multiplayer.layer.RemoteInfo_Package;
   package PointFactory_Package renames Standard.org.allbinary.graphics.PointFactory_Package;
   package Rectangle_Package renames Standard.org.allbinary.graphics.Rectangle_Package;
   package AllBinaryLayer_Package renames Standard.org.allbinary.layer.AllBinaryLayer_Package;
   package SecondaryPlayerQueueFactory_Package renames Standard.org.allbinary.media.audio.SecondaryPlayerQueueFactory_Package;
   package NoMovementFactory_Package renames Standard.org.allbinary.physics.movement.NoMovementFactory_Package;
   subtype ViewPositionEventHandler_Access is org.allbinary.view.event.ViewPositionEventHandler_Package_References.ViewPositionEventHandler_Access;
   function "=" (Left, Right : ViewPositionEventHandler_Access) return Boolean renames org.allbinary.view.event.ViewPositionEventHandler_Package_References."=";
   subtype ViewPositionEventHandler_Access_Array is org.allbinary.view.event.ViewPositionEventHandler_Package_References.ViewPositionEventHandler_Access_Array;
   function "=" (Left, Right : ViewPositionEventHandler_Access_Array) return Boolean renames org.allbinary.view.event.ViewPositionEventHandler_Package_References."=";
   subtype ViewPositionEventHandler_Access_Array_Access is org.allbinary.view.event.ViewPositionEventHandler_Package_References.ViewPositionEventHandler_Access_Array_Access;
   function "=" (Left, Right : ViewPositionEventHandler_Access_Array_Access) return Boolean renames org.allbinary.view.event.ViewPositionEventHandler_Package_References."=";
   subtype ViewPositionEventHandler_Access_Array_Access_Array is org.allbinary.view.event.ViewPositionEventHandler_Package_References.ViewPositionEventHandler_Access_Array_Access_Array;
   function "=" (Left, Right : ViewPositionEventHandler_Access_Array_Access_Array) return Boolean renames org.allbinary.view.event.ViewPositionEventHandler_Package_References."=";
   subtype ViewPositionEventHandler_Access_Array_Access_Array_Access is org.allbinary.view.event.ViewPositionEventHandler_Package_References.ViewPositionEventHandler_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ViewPositionEventHandler_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.view.event.ViewPositionEventHandler_Package_References."=";
   procedure Initialize_Fields (This : in out MineLayer'Class) is
   begin
      null;
      This.viewPositionEventHandler := ViewPositionEventHandler_Package.getInstance;
   end Initialize_Fields;


   procedure Initialize (This : in out MineLayer'Class; viewPosition_Param : access ViewPositionBase_Package.ViewPositionBase'Class) is
      viewPosition : constant ViewPositionBase_Access := ViewPositionBase_Access (viewPosition_Param);
   begin
        SimpleWeaponLayer_Package.Initialize (This, MineLayer_Package.NAME, RemoteInfo_Package.REMOTE_INFO, -(1), NoMovementFactory_Package.getInstance.getMovmentInstance, FeaturedAnimationInterfaceFactoryInterfaceFactory_Package.getInstance.get (MineWeaponResources_Package.getInstance.RESOURCE).getInstance (0), SimpleWeaponLayer_Package.createDestroyed, Rectangle_Package.Create (PointFactory_Package.getInstance.ZERO_ZERO, 10, 10), viewPosition);
        Initialize_Fields (This);
   end Initialize;

   function Create (viewPosition_Param : access ViewPositionBase_Package.ViewPositionBase'Class) return MineLayer_Access is
      This : constant MineLayer_Access := new MineLayer;
   begin
      MineLayer_Package.Initialize (This.all, viewPosition_Param);
      return This;
   end Create;

   procedure initXYZ (This : in out MineLayer; x : Integer; y : Integer; z : Integer) is
   begin
        MineLayer'Class (This).setPosition ((x) + (5), (y) + (5), z);
        This.viewPositionEventHandler.addListener (AllBinaryLayer_Access (MineLayer_Access'(This'Unchecked_Access)));
        SecondaryPlayerQueueFactory_Package.getInstance.add (DropWeaponSound_Package.getInstance);
   end initXYZ;

   procedure damage (This : in out MineLayer; damage : Integer; damageType : Integer) is
   begin
        This.totalDamage := (MineLayer'Class (This).getInitDamage) + (1);
   end damage;

   function getDamage (This : in out MineLayer; damageType : Integer) return Integer is
   begin
        SimpleWeaponLayer_Package.SimpleWeaponLayer (This).getDamage (damageType);
        return MineLayer'Class (This).getInitDamage;
   end getDamage;

   procedure setDestroyed (This : in out MineLayer; destroyed : Boolean) is
   begin
        SimpleWeaponLayer_Package.SimpleWeaponLayer (This).setDestroyed (destroyed);
        if MineLayer'Class (This).isDestroyed then
            This.viewPositionEventHandler.removeListener (MineLayer_Access'(This'Unchecked_Access));
        end if;
   end setDestroyed;

   procedure getDamage (This : in out MineLayer; damageType : Integer) is
      Java_Result : constant Integer := MineLayer'Class (This).getDamage (damageType => damageType);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getDamage;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.ag.layer.weapon.mine.MineLayer_Package");
   NAME := To_Unbounded_String ("MineLayer");
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.ag.layer.weapon.mine.MineLayer_Package", Java_Static_Initializer_Error);

end org.allbinary.game.ag.layer.weapon.mine.MineLayer_Package;


