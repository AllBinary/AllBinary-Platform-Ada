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


with org.allbinary.game.health.HealthInterfaceCompositeInterface_Package; use org.allbinary.game.health.HealthInterfaceCompositeInterface_Package;
with org.allbinary.game.layer.CollidableCompositeLayer_Package; use org.allbinary.game.layer.CollidableCompositeLayer_Package;
with org.allbinary.game.layer.CollidableCompositeLayer_Package_References;
with org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package; use org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package;
with org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package; use org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package;
with org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References;
with org.allbinary.game.part.PartInterface_Package; use org.allbinary.game.part.PartInterface_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.game.layer.pickup.PickupProcessorInterface_Package; use org.allbinary.game.layer.pickup.PickupProcessorInterface_Package;
with org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References;
with org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface_Package; use org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package; use org.allbinary.game.layer.pickup.PickedUpLayerType_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References;
with org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package; use org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package;
with org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package; use org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package;
with org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References;
with org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package; use org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References;
with org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory_Package; use org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory_Package;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.game.displayable.canvas.AllBinaryGameCanvas_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.game.layer.AllBinaryGameLayerManager_Package;
with org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory_Package;
with org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package;
with org.allbinary.game.combat.damage.DamageableInterface_Package;
with org.allbinary.game.combat.destroy.DestroyableInterface_Package;
with org.allbinary.game.combat.destroy.event.DestroyedEvent_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.identification.Group_Package;
with org.allbinary.game.health.Health_Package;
with org.allbinary.game.health.HealthInterface_Package;
with org.allbinary.game.health.HealthListenerInterface_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.layer.NamedInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryBase_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package;
with org.allbinary.game.layer.pickup.PickupCompositeInterface_Package;
with org.allbinary.game.layer.pickup.PickupProcessorInterface_Package;
with org.allbinary.canvas.Processor_Package;
with org.allbinary.graphics.Rectangle_Package;
with org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.game.layer.special.SpecialGameInputInterface_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.view.ViewPositionBase_Package;
with org.allbinary.game.layer.CollidableCompositeLayer_Package; pragma Elaborate (org.allbinary.game.layer.CollidableCompositeLayer_Package);
with org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package; pragma Elaborate (org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package);
with org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package; pragma Elaborate (org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.communication.log.PreLogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.PreLogUtil_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.game.layer.pickup.PickupBehavior_Package is

   package HealthInterfaceCompositeInterface_Package renames Standard.org.allbinary.game.health.HealthInterfaceCompositeInterface_Package;
   package CollidableDestroyableDamageableLayer_Package renames Standard.org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package;
   package PartInterface_Package renames Standard.org.allbinary.game.part.PartInterface_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype CollidableCompositeLayer_Access is org.allbinary.game.layer.CollidableCompositeLayer_Package_References.CollidableCompositeLayer_Access;
   function "=" (Left, Right : CollidableCompositeLayer_Access) return Boolean renames org.allbinary.game.layer.CollidableCompositeLayer_Package_References."=";
   subtype CollidableCompositeLayer_Access_Array is org.allbinary.game.layer.CollidableCompositeLayer_Package_References.CollidableCompositeLayer_Access_Array;
   function "=" (Left, Right : CollidableCompositeLayer_Access_Array) return Boolean renames org.allbinary.game.layer.CollidableCompositeLayer_Package_References."=";
   subtype CollidableCompositeLayer_Access_Array_Access is org.allbinary.game.layer.CollidableCompositeLayer_Package_References.CollidableCompositeLayer_Access_Array_Access;
   function "=" (Left, Right : CollidableCompositeLayer_Access_Array_Access) return Boolean renames org.allbinary.game.layer.CollidableCompositeLayer_Package_References."=";
   subtype CollidableCompositeLayer_Access_Array_Access_Array is org.allbinary.game.layer.CollidableCompositeLayer_Package_References.CollidableCompositeLayer_Access_Array_Access_Array;
   function "=" (Left, Right : CollidableCompositeLayer_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.CollidableCompositeLayer_Package_References."=";
   subtype CollidableCompositeLayer_Access_Array_Access_Array_Access is org.allbinary.game.layer.CollidableCompositeLayer_Package_References.CollidableCompositeLayer_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CollidableCompositeLayer_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.CollidableCompositeLayer_Package_References."=";
   subtype CountedLayerInterfaceFactoryPart_Access is org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References.CountedLayerInterfaceFactoryPart_Access;
   function "=" (Left, Right : CountedLayerInterfaceFactoryPart_Access) return Boolean renames org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References."=";
   subtype CountedLayerInterfaceFactoryPart_Access_Array is org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References.CountedLayerInterfaceFactoryPart_Access_Array;
   function "=" (Left, Right : CountedLayerInterfaceFactoryPart_Access_Array) return Boolean renames org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References."=";
   subtype CountedLayerInterfaceFactoryPart_Access_Array_Access is org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References.CountedLayerInterfaceFactoryPart_Access_Array_Access;
   function "=" (Left, Right : CountedLayerInterfaceFactoryPart_Access_Array_Access) return Boolean renames org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References."=";
   subtype CountedLayerInterfaceFactoryPart_Access_Array_Access_Array is org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References.CountedLayerInterfaceFactoryPart_Access_Array_Access_Array;
   function "=" (Left, Right : CountedLayerInterfaceFactoryPart_Access_Array_Access_Array) return Boolean renames org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References."=";
   subtype CountedLayerInterfaceFactoryPart_Access_Array_Access_Array_Access is org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References.CountedLayerInterfaceFactoryPart_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CountedLayerInterfaceFactoryPart_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package_References."=";
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype PickupProcessorInterface_Access is org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References.PickupProcessorInterface_Access;
   function "=" (Left, Right : PickupProcessorInterface_Access) return Boolean renames org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References."=";
   subtype PickupProcessorInterface_Access_Array is org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References.PickupProcessorInterface_Access_Array;
   function "=" (Left, Right : PickupProcessorInterface_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References."=";
   subtype PickupProcessorInterface_Access_Array_Access is org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References.PickupProcessorInterface_Access_Array_Access;
   function "=" (Left, Right : PickupProcessorInterface_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References."=";
   subtype PickupProcessorInterface_Access_Array_Access_Array is org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References.PickupProcessorInterface_Access_Array_Access_Array;
   function "=" (Left, Right : PickupProcessorInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References."=";
   subtype PickupProcessorInterface_Access_Array_Access_Array_Access is org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References.PickupProcessorInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PickupProcessorInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.PickupProcessorInterface_Package_References."=";
   subtype PickedUpLayerType_Access is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access;
   function "=" (Left, Right : PickedUpLayerType_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype PickedUpLayerType_Access_Array is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access_Array;
   function "=" (Left, Right : PickedUpLayerType_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype PickedUpLayerType_Access_Array_Access is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access_Array_Access;
   function "=" (Left, Right : PickedUpLayerType_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype PickedUpLayerType_Access_Array_Access_Array is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access_Array_Access_Array;
   function "=" (Left, Right : PickedUpLayerType_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype PickedUpLayerType_Access_Array_Access_Array_Access is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PickedUpLayerType_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype CountedPickedUpLayerInterfaceFactoryInterface_Access is org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References.CountedPickedUpLayerInterfaceFactoryInterface_Access;
   function "=" (Left, Right : CountedPickedUpLayerInterfaceFactoryInterface_Access) return Boolean renames org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References."=";
   subtype CountedPickedUpLayerInterfaceFactoryInterface_Access_Array is org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References.CountedPickedUpLayerInterfaceFactoryInterface_Access_Array;
   function "=" (Left, Right : CountedPickedUpLayerInterfaceFactoryInterface_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References."=";
   subtype CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access is org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References.CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access;
   function "=" (Left, Right : CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References."=";
   subtype CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access_Array is org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References.CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access_Array;
   function "=" (Left, Right : CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References."=";
   subtype CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access_Array_Access is org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References.CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CountedPickedUpLayerInterfaceFactoryInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package_References."=";
   subtype PickedUpLayerInterface_Access is org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References.PickedUpLayerInterface_Access;
   function "=" (Left, Right : PickedUpLayerInterface_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References."=";
   subtype PickedUpLayerInterface_Access_Array is org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References.PickedUpLayerInterface_Access_Array;
   function "=" (Left, Right : PickedUpLayerInterface_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References."=";
   subtype PickedUpLayerInterface_Access_Array_Access is org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References.PickedUpLayerInterface_Access_Array_Access;
   function "=" (Left, Right : PickedUpLayerInterface_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References."=";
   subtype PickedUpLayerInterface_Access_Array_Access_Array is org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References.PickedUpLayerInterface_Access_Array_Access_Array;
   function "=" (Left, Right : PickedUpLayerInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References."=";
   subtype PickedUpLayerInterface_Access_Array_Access_Array_Access is org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References.PickedUpLayerInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PickedUpLayerInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package_References."=";
   procedure Initialize_Fields (This : in out PickupBehavior'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      
      
   end Initialize_Fields;


   function getNullInstance return PickupBehavior_Access is
   begin
        if (Java_Object_Access (PickupBehavior_Package.NULL_PICKUP_BEHAVIOR)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            PickupBehavior_Package.NULL_PICKUP_BEHAVIOR := Java_Object_Access (PickupBehavior_Package.Create (CollidableCompositeLayer_Package.getNullInstance, 0));
        end if;
        return PickupBehavior_Access (PickupBehavior_Package.NULL_PICKUP_BEHAVIOR);
   end getNullInstance;

   procedure Initialize (This : in out PickupBehavior'Class; ownerLayerInterface_Param : access CollidableCompositeLayer_Package.CollidableCompositeLayer'Class; countedIndex : Integer) is
      ownerLayerInterface : constant CollidableCompositeLayer_Access := CollidableCompositeLayer_Access (ownerLayerInterface_Param);
   begin
      Initialize_Fields (This);
        This.ownerLayerInterface := ownerLayerInterface;
        This.countedIndex := countedIndex;
   end Initialize;

   function Create (ownerLayerInterface_Param : access CollidableCompositeLayer_Package.CollidableCompositeLayer'Class; countedIndex : Integer) return PickupBehavior_Access is
      This : constant PickupBehavior_Access := new PickupBehavior;
   begin
      PickupBehavior_Package.Initialize (This.all, ownerLayerInterface_Param, countedIndex);
      return This;
   end Create;

   procedure doPickup (This : in out PickupBehavior; pickupProcessorInterface_Param : access PickupProcessorInterface_Package.PickupProcessorInterface'Class) is
      pickupProcessorInterface : constant PickupProcessorInterface_Access := PickupProcessorInterface_Access (pickupProcessorInterface_Param);
      healthInterfaceCompositeInterface : HealthInterfaceCompositeInterface_Access;
      commonStrings : CommonStrings_Access;
   begin
        begin
            healthInterfaceCompositeInterface := HealthInterfaceCompositeInterface_Access (This.ownerLayerInterface);
            if healthInterfaceCompositeInterface.getHealthInterface.isAlive then
                pickupProcessorInterface.process (This.ownerLayerInterface);
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            This.logUtil.put (commonStrings.EXCEPTION_Id, PickupBehavior_Access'(This'Unchecked_Access), To_Unbounded_String ("doPickup"), e);
                end;
        end;
   end doPickup;

   procedure doPickupLayer (This : in out PickupBehavior; pickupLayerInterface_Param : access PickedUpLayerInterface_Package.PickedUpLayerInterface'Class) is
      pickupLayerInterface : constant PickedUpLayerInterface_Access := PickedUpLayerInterface_Access (pickupLayerInterface_Param);
      pickedUpLayerInterfaceFactoryInterface : PickedUpLayerInterfaceFactoryInterface_Access;
      pickedUpLayerType : PickedUpLayerType_Access;
      pickedUpLayerTypeFactory : PickedUpLayerTypeFactory_Access;
      pickupProcessorInterface : PickupProcessorInterface_Access;
      collidableDestroyableDamageableLayer : CollidableDestroyableDamageableLayer_Access;
      commonStrings : CommonStrings_Access;
   begin
        begin
            pickedUpLayerInterfaceFactoryInterface := PickedUpLayerInterfaceFactoryInterface_Access (pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface);
            pickedUpLayerType := pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType;
            pickedUpLayerTypeFactory := PickedUpLayerTypeFactory_Package.getInstance;
            if ((((Java_Object_Access (pickedUpLayerType)) = (Java_Object_Access (pickedUpLayerTypeFactory.BEAM))) or else ((Java_Object_Access (pickedUpLayerType)) = (Java_Object_Access (pickedUpLayerTypeFactory.MINE)))) or else ((Java_Object_Access (pickedUpLayerType)) = (Java_Object_Access (pickedUpLayerTypeFactory.PROJECTILE)))) or else ((Java_Object_Access (pickedUpLayerType)) = (Java_Object_Access (pickedUpLayerTypeFactory.ENHANCEMENT))) then
                PickupBehavior'Class (This).add (CountedPickedUpLayerInterfaceFactoryInterface_Access (pickedUpLayerInterfaceFactoryInterface));
            elsif (Java_Object_Access (pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType)) = (Java_Object_Access (pickedUpLayerTypeFactory.PART)) then
                collidableDestroyableDamageableLayer := CollidableDestroyableDamageableLayer_Access (This.ownerLayerInterface);
                collidableDestroyableDamageableLayer.addPart (pickedUpLayerInterfaceFactoryInterface);
            elsif (Java_Object_Access (pickedUpLayerType)) = (Java_Object_Access (pickedUpLayerTypeFactory.NONE)) then
                null;
            else
                pickupProcessorInterface := PickupProcessorInterface_Access (pickedUpLayerInterfaceFactoryInterface);
                PickupBehavior'Class (This).doPickup (pickupProcessorInterface);
            end if;
            pickupLayerInterface.setPickedUp;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            PreLogUtil_Package.putOE (commonStrings.EXCEPTION_Id, PickupBehavior_Access'(This'Unchecked_Access), To_Unbounded_String ("doPickup"), e);
                end;
        end;
   end doPickupLayer;

   procedure add (This : in out PickupBehavior; countedPickedUpLayerInterfaceFactoryInterface_Param : access CountedPickedUpLayerInterfaceFactoryInterface_Package.CountedPickedUpLayerInterfaceFactoryInterface'Class) is
      countedPickedUpLayerInterfaceFactoryInterface : constant CountedPickedUpLayerInterfaceFactoryInterface_Access := CountedPickedUpLayerInterfaceFactoryInterface_Access (countedPickedUpLayerInterfaceFactoryInterface_Param);
      partIndex : Integer;
   begin
        partIndex := (countedPickedUpLayerInterfaceFactoryInterface.getId) + (This.countedIndex);
        PickupBehavior'Class (This).addAt (countedPickedUpLayerInterfaceFactoryInterface, partIndex);
   end add;

   procedure addAt (This : in out PickupBehavior; countedPickedUpLayerInterfaceFactoryInterface_Param : access CountedPickedUpLayerInterfaceFactoryInterface_Package.CountedPickedUpLayerInterfaceFactoryInterface'Class; partIndex : Integer) is
      countedPickedUpLayerInterfaceFactoryInterface : constant CountedPickedUpLayerInterfaceFactoryInterface_Access := CountedPickedUpLayerInterfaceFactoryInterface_Access (countedPickedUpLayerInterfaceFactoryInterface_Param);
      collidableDestroyableDamageableLayer : CollidableDestroyableDamageableLayer_Access;
      countedLayerInterfaceFactory : CountedLayerInterfaceFactoryPart_Access;
   begin
        collidableDestroyableDamageableLayer := CollidableDestroyableDamageableLayer_Access (This.ownerLayerInterface);
        countedLayerInterfaceFactory := CountedLayerInterfaceFactoryPart_Access (collidableDestroyableDamageableLayer.getPartInterfaceArray (partIndex));
        countedLayerInterfaceFactory.setTotal ((countedLayerInterfaceFactory.getTotal) + (countedPickedUpLayerInterfaceFactoryInterface.getTotal));
   end addAt;

   function getFirstAvailableCountedLayerInterfaceFactory (This : in out PickupBehavior; pickedUpLayerTypeArray : PickedUpLayerType_Access_Array_Access) return CountedLayerInterfaceFactoryPart_Access is
      collidableDestroyableDamageableLayer : CollidableDestroyableDamageableLayer_Access;
      partInterfaceArray : PartInterface_Access_Array_Access;
      size : Integer;
      nextCountedLayerInterfaceFactory : CountedLayerInterfaceFactoryPart_Access;
      countedPickedUpLayerInterfaceFactory : CountedPickedUpLayerInterfaceFactory_Access;
      index2 : Integer;
      index : Integer;
   begin
        collidableDestroyableDamageableLayer := CollidableDestroyableDamageableLayer_Access (This.ownerLayerInterface);
        partInterfaceArray := collidableDestroyableDamageableLayer.getPartInterfaceArray;
        size := partInterfaceArray'Length;
        nextCountedLayerInterfaceFactory := null;
        countedPickedUpLayerInterfaceFactory := null;
        for index in This.countedIndex .. (size) - 1 loop
            nextCountedLayerInterfaceFactory := CountedLayerInterfaceFactoryPart_Access (collidableDestroyableDamageableLayer.getPartInterfaceArray (index));
            countedPickedUpLayerInterfaceFactory := nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory;
            index2 := pickedUpLayerTypeArray'Length;
            while (Java_Pre_Decrement (index2)) >= (0) loop
                if (Java_Object_Access (countedPickedUpLayerInterfaceFactory.getPickedUpLayerType)) = (Java_Object_Access (pickedUpLayerTypeArray (index2))) then
                    if (nextCountedLayerInterfaceFactory.getTotal) > (0) then
                        return nextCountedLayerInterfaceFactory;
                    end if;
                end if;
            end loop;
        end loop;
        return CountedLayerInterfaceFactoryPart_Access (CountedLayerInterfaceFactoryPart_Package.NULL_COUNTED_LAYER_INTERFACE_FACTORY);
   end getFirstAvailableCountedLayerInterfaceFactory;

   --  throws Exception
   function getCountedLayerInterfaceFactoryForSlot (This : in out PickupBehavior; slotIndex : Integer) return CountedLayerInterfaceFactoryPart_Access is
      currentSlot : Integer;
      collidableDestroyableDamageableLayer : CollidableDestroyableDamageableLayer_Access;
      partInterfaceArray : PartInterface_Access_Array_Access;
      size : Integer;
      nextCountedLayerInterfaceFactory : CountedLayerInterfaceFactoryPart_Access;
      index : Integer;
   begin
        currentSlot := 0;
        collidableDestroyableDamageableLayer := CollidableDestroyableDamageableLayer_Access (This.ownerLayerInterface);
        partInterfaceArray := collidableDestroyableDamageableLayer.getPartInterfaceArray;
        size := partInterfaceArray'Length;
        nextCountedLayerInterfaceFactory := null;
        for index in This.countedIndex .. (size) - 1 loop
            nextCountedLayerInterfaceFactory := CountedLayerInterfaceFactoryPart_Access (collidableDestroyableDamageableLayer.getPartInterfaceArray (index));
            if (nextCountedLayerInterfaceFactory.getTotal) > (0) then
                if (currentSlot) = (slotIndex) then
                    return nextCountedLayerInterfaceFactory;
                else
                    currentSlot := currentSlot + 1;
                end if;
            end if;
        end loop;
        return CountedLayerInterfaceFactoryPart_Access (CountedLayerInterfaceFactoryPart_Package.NULL_COUNTED_LAYER_INTERFACE_FACTORY);
   end getCountedLayerInterfaceFactoryForSlot;

   function getCountedIndex (This : in out PickupBehavior) return Integer is
   begin
        return This.countedIndex;
   end getCountedIndex;

   procedure getFirstAvailableCountedLayerInterfaceFactory (This : in out PickupBehavior; pickedUpLayerTypeArray : PickedUpLayerType_Access_Array_Access) is
      Java_Result : constant CountedLayerInterfaceFactoryPart_Access := PickupBehavior'Class (This).getFirstAvailableCountedLayerInterfaceFactory (pickedUpLayerTypeArray => pickedUpLayerTypeArray);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getFirstAvailableCountedLayerInterfaceFactory;

   procedure getCountedLayerInterfaceFactoryForSlot (This : in out PickupBehavior; slotIndex : Integer) is
      Java_Result : constant CountedLayerInterfaceFactoryPart_Access := PickupBehavior'Class (This).getCountedLayerInterfaceFactoryForSlot (slotIndex => slotIndex);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getCountedLayerInterfaceFactoryForSlot;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.layer.pickup.PickupBehavior_Package");
   NULL_PICKUP_BEHAVIOR := NullUtil_Package.getInstance.NULL_OBJECT;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.layer.pickup.PickupBehavior_Package", Java_Static_Initializer_Error);

end org.allbinary.game.layer.pickup.PickupBehavior_Package;


