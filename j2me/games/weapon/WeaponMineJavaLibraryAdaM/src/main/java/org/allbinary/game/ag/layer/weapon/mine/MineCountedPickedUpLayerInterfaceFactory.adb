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


with org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package; use org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package;
with org.allbinary.game.combat.weapon.WeaponProperties_Package; use org.allbinary.game.combat.weapon.WeaponProperties_Package;
with org.allbinary.game.combat.weapon.WeaponProperties_Package_References;
with org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory_Package; use org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory_Package;
with org.allbinary.game.layer.pickup.IconLayerFactory_Package; use org.allbinary.game.layer.pickup.IconLayerFactory_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface_Package; use org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package; use org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package;
with org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package; use org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package;
with org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References;
with org.allbinary.game.score.ScoreableInterface_Package; use org.allbinary.game.score.ScoreableInterface_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; use org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool_Package; use org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool_Package;
with org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package; use org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.layer.AllBinaryLayerCircularPool_Package;
with org.allbinary.logic.util.cache.AllBinaryObjectFactoryInterface_Package;
with org.allbinary.animation.Animation_Package;
with org.allbinary.animation.AnimationInterfaceFactoryInterface_Package;
with org.allbinary.logic.util.cache.BaseCircularPool_Package;
with org.allbinary.game.layer.resources.BasicGameResources_Package;
with org.allbinary.game.layer.CollidableCompositeLayer_Package;
with org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package;
with org.allbinary.game.resource.FeaturedResourceFactory_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.game.layer.pickup.IconLayer_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool_Package;
with org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package;
with org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryBase_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package;
with org.allbinary.game.combat.weapon.SimpleWeaponProperties_Package;
with org.allbinary.view.ViewPositionBase_Package;
with org.allbinary.view.ViewPositionFactoryInterface_Package;
with org.allbinary.game.layer.weapon.WeaponLayer_Package;
with org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package; pragma Elaborate (org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package);
with org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package; pragma Elaborate (org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources_Package);
with org.allbinary.game.combat.weapon.WeaponProperties_Package; pragma Elaborate (org.allbinary.game.combat.weapon.WeaponProperties_Package);
with org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory_Package; pragma Elaborate (org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory_Package);
with org.allbinary.game.layer.pickup.IconLayerFactory_Package; pragma Elaborate (org.allbinary.game.layer.pickup.IconLayerFactory_Package);
with org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package; pragma Elaborate (org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package);
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; pragma Elaborate (org.allbinary.logic.math.SmallIntegerSingletonFactory_Package);

package body org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory_Package is

   pragma Suppress (Elaboration_Check);

   package FeaturedAnimationInterfaceFactoryInterfaceFactory_Package renames Standard.org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package;
   package IconLayerFactory_Package renames Standard.org.allbinary.game.layer.pickup.IconLayerFactory_Package;
   package PickedUpLayerTypeFactory_Package renames Standard.org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package;
   package ScoreableInterface_Package renames Standard.org.allbinary.game.score.ScoreableInterface_Package;
   subtype WeaponProperties_Access is org.allbinary.game.combat.weapon.WeaponProperties_Package_References.WeaponProperties_Access;
   function "=" (Left, Right : WeaponProperties_Access) return Boolean renames org.allbinary.game.combat.weapon.WeaponProperties_Package_References."=";
   subtype WeaponProperties_Access_Array is org.allbinary.game.combat.weapon.WeaponProperties_Package_References.WeaponProperties_Access_Array;
   function "=" (Left, Right : WeaponProperties_Access_Array) return Boolean renames org.allbinary.game.combat.weapon.WeaponProperties_Package_References."=";
   subtype WeaponProperties_Access_Array_Access is org.allbinary.game.combat.weapon.WeaponProperties_Package_References.WeaponProperties_Access_Array_Access;
   function "=" (Left, Right : WeaponProperties_Access_Array_Access) return Boolean renames org.allbinary.game.combat.weapon.WeaponProperties_Package_References."=";
   subtype WeaponProperties_Access_Array_Access_Array is org.allbinary.game.combat.weapon.WeaponProperties_Package_References.WeaponProperties_Access_Array_Access_Array;
   function "=" (Left, Right : WeaponProperties_Access_Array_Access_Array) return Boolean renames org.allbinary.game.combat.weapon.WeaponProperties_Package_References."=";
   subtype WeaponProperties_Access_Array_Access_Array_Access is org.allbinary.game.combat.weapon.WeaponProperties_Package_References.WeaponProperties_Access_Array_Access_Array_Access;
   function "=" (Left, Right : WeaponProperties_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.combat.weapon.WeaponProperties_Package_References."=";
   subtype WeaponLayerCircularPool_Access is org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References.WeaponLayerCircularPool_Access;
   function "=" (Left, Right : WeaponLayerCircularPool_Access) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References."=";
   subtype WeaponLayerCircularPool_Access_Array is org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References.WeaponLayerCircularPool_Access_Array;
   function "=" (Left, Right : WeaponLayerCircularPool_Access_Array) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References."=";
   subtype WeaponLayerCircularPool_Access_Array_Access is org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References.WeaponLayerCircularPool_Access_Array_Access;
   function "=" (Left, Right : WeaponLayerCircularPool_Access_Array_Access) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References."=";
   subtype WeaponLayerCircularPool_Access_Array_Access_Array is org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References.WeaponLayerCircularPool_Access_Array_Access_Array;
   function "=" (Left, Right : WeaponLayerCircularPool_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References."=";
   subtype WeaponLayerCircularPool_Access_Array_Access_Array_Access is org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References.WeaponLayerCircularPool_Access_Array_Access_Array_Access;
   function "=" (Left, Right : WeaponLayerCircularPool_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.weapon.WeaponLayerCircularPool_Package_References."=";
   subtype SmallIntegerSingletonFactory_Access is org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References.SmallIntegerSingletonFactory_Access;
   function "=" (Left, Right : SmallIntegerSingletonFactory_Access) return Boolean renames org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References."=";
   subtype SmallIntegerSingletonFactory_Access_Array is org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References.SmallIntegerSingletonFactory_Access_Array;
   function "=" (Left, Right : SmallIntegerSingletonFactory_Access_Array) return Boolean renames org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References."=";
   subtype SmallIntegerSingletonFactory_Access_Array_Access is org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References.SmallIntegerSingletonFactory_Access_Array_Access;
   function "=" (Left, Right : SmallIntegerSingletonFactory_Access_Array_Access) return Boolean renames org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References."=";
   subtype SmallIntegerSingletonFactory_Access_Array_Access_Array is org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References.SmallIntegerSingletonFactory_Access_Array_Access_Array;
   function "=" (Left, Right : SmallIntegerSingletonFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References."=";
   subtype SmallIntegerSingletonFactory_Access_Array_Access_Array_Access is org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References.SmallIntegerSingletonFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SmallIntegerSingletonFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.math.SmallIntegerSingletonFactory_Package_References."=";
   procedure Initialize_Fields (This : in out MineCountedPickedUpLayerInterfaceFactory'Class) is
   begin
      null;
      This.weaponLayerCircularStaticPool := MineLayerCircularStaticPool_Package.getInstance;
      This.weaponProperties := WeaponProperties_Package.Create (-(1), -(1), 0, 8000, Java_To_Short (Long_Long_Integer (10)));
      This.smallIntegerSingletonFactory := SmallIntegerSingletonFactory_Package.getInstance;
   end Initialize_Fields;


   --  throws Exception
   procedure init is
   begin
        MineCountedPickedUpLayerInterfaceFactory_Package.pickedUpLayerInterfaceFactoryInterface := PickedUpLayerInterfaceFactoryInterface_Access (MineCountedPickedUpLayerInterfaceFactory_Package.Create);
   end init;

   procedure Initialize (This : in out MineCountedPickedUpLayerInterfaceFactory'Class) is
   begin
        CountedPickedUpLayerInterfaceFactory_Package.Initialize (This, PickedUpLayerTypeFactory_Package.getInstance.MINE, IconLayerFactory_Package.getInstance (FeaturedAnimationInterfaceFactoryInterfaceFactory_Package.getInstance.get (MineWeaponResources_Package.getInstance.DROP_ICON_RESOURCE).getInstance (0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory_Package.getInstance.get (MineWeaponResources_Package.getInstance.DROP_RESOURCE).getInstance (0));
        Initialize_Fields (This);
   end Initialize;

   function Create return MineCountedPickedUpLayerInterfaceFactory_Access is
      This : constant MineCountedPickedUpLayerInterfaceFactory_Access := new MineCountedPickedUpLayerInterfaceFactory;
   begin
      MineCountedPickedUpLayerInterfaceFactory_Package.Initialize (This.all);
      return This;
   end Create;

   function getInstance return PickedUpLayerInterfaceFactoryInterface_Access is
   begin
        return MineCountedPickedUpLayerInterfaceFactory_Package.pickedUpLayerInterfaceFactoryInterface;
   end getInstance;

   function getTotal (This : in out MineCountedPickedUpLayerInterfaceFactory) return Integer is
   begin
        return 3;
   end getTotal;

   --  throws Exception
   function getNextInstance (This : in out MineCountedPickedUpLayerInterfaceFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; x : Integer; y : Integer; z : Integer) return AllBinaryLayer_Access is
      hashtable : constant ABHashtable_Access := ABHashtable_Access (hashtable_Param);
      sourceLayerInterface : AllBinaryLayer_Access;
      angle : Integer;
      scoreableInterface : ScoreableInterface_Access;
   begin
        sourceLayerInterface := AllBinaryLayer_Access (hashtable.get (Java_Box (This.smallIntegerSingletonFactory.getAt (0))));
        angle := Java_Unbox_Integer (hashtable.get (Java_Box (This.smallIntegerSingletonFactory.getAt (1))));
        scoreableInterface := ScoreableInterface_Access (sourceLayerInterface);
        return AllBinaryLayer_Access (This.weaponLayerCircularStaticPool.getInstanceWeaponLayer (sourceLayerInterface, x, y, z, Integer (angle), 0, This.weaponProperties, scoreableInterface));
   end getNextInstance;

   procedure getNextInstance (This : in out MineCountedPickedUpLayerInterfaceFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; x : Integer; y : Integer; z : Integer) is
      Java_Result : constant AllBinaryLayer_Access := MineCountedPickedUpLayerInterfaceFactory'Class (This).getNextInstance (hashtable_Param => hashtable_Param, x => x, y => y, z => z);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getNextInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory_Package");
   pickedUpLayerInterfaceFactoryInterface := PickedUpLayerInterfaceFactoryInterface_Access (CountedPickedUpLayerInterfaceFactory_Package.NULL_COUNTED_PICKUP_LAYER_FACTORY);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory_Package;


