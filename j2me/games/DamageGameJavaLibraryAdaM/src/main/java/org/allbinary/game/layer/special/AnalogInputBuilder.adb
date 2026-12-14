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


with javax.microedition.lcdui.Canvas_Package; use javax.microedition.lcdui.Canvas_Package;
with org.allbinary.game.input.GameInputProcessor_Package; use org.allbinary.game.input.GameInputProcessor_Package;
with org.allbinary.game.input.GameInputProcessor_Package_References;
with org.allbinary.game.layer.special.SpecialUpGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialUpGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialDownGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialDownGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialRightGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialRightGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialLeftGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialLeftGameInputProcessor_Package;
with org.allbinary.game.layer.special.Special1GameInputProcessor_Package; use org.allbinary.game.layer.special.Special1GameInputProcessor_Package;
with org.allbinary.game.layer.special.Special3GameInputProcessor_Package; use org.allbinary.game.layer.special.Special3GameInputProcessor_Package;
with org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package; use org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package;
with org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References;
with org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor_Package; use org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor_Package;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.game.displayable.canvas.AllBinaryGameCanvas_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.game.layer.AllBinaryGameLayerManager_Package;
with org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.graphics.displayable.CanvasStrings_Package;
with org.allbinary.game.layer.CollidableCompositeLayer_Package;
with org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package;
with org.allbinary.game.part.CountedLayerInterfaceFactoryPart_Package;
with org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface_Package;
with org.allbinary.game.combat.damage.DamageableInterface_Package;
with org.allbinary.game.combat.destroy.DestroyableInterface_Package;
with org.allbinary.game.combat.destroy.event.DestroyedEvent_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.identification.Group_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.layer.NamedInterface_Package;
with org.allbinary.game.part.PartInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package;
with org.allbinary.game.layer.pickup.PickupBehavior_Package;
with org.allbinary.game.layer.pickup.PickupBehaviorInterface_Package;
with org.allbinary.game.layer.pickup.PickupCompositeInterface_Package;
with org.allbinary.game.layer.pickup.PickupProcessorInterface_Package;
with org.allbinary.canvas.Processor_Package;
with org.allbinary.graphics.Rectangle_Package;
with org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.game.layer.special.Special1GameInputProcessor_Package;
with org.allbinary.game.layer.special.Special3GameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialDownGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialGameInputInterface_Package;
with org.allbinary.game.layer.special.SpecialGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialLeftGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialRightGameInputProcessor_Package;
with org.allbinary.game.layer.special.SpecialUpGameInputProcessor_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.view.ViewPositionBase_Package;
with javax.microedition.lcdui.Canvas_Package; pragma Elaborate (javax.microedition.lcdui.Canvas_Package);
with org.allbinary.game.layer.special.Special1GameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.Special1GameInputProcessor_Package);
with org.allbinary.game.layer.special.Special3GameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.Special3GameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialDownGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialDownGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialLeftGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialLeftGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialRightGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialRightGameInputProcessor_Package);
with org.allbinary.game.layer.special.SpecialUpGameInputProcessor_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialUpGameInputProcessor_Package);

package body org.allbinary.game.layer.special.AnalogInputBuilder_Package is

   package Canvas_Package renames Standard.javax.microedition.lcdui.Canvas_Package;
   subtype GameInputProcessor_Access is org.allbinary.game.input.GameInputProcessor_Package_References.GameInputProcessor_Access;
   function "=" (Left, Right : GameInputProcessor_Access) return Boolean renames org.allbinary.game.input.GameInputProcessor_Package_References."=";
   subtype GameInputProcessor_Access_Array is org.allbinary.game.input.GameInputProcessor_Package_References.GameInputProcessor_Access_Array;
   function "=" (Left, Right : GameInputProcessor_Access_Array) return Boolean renames org.allbinary.game.input.GameInputProcessor_Package_References."=";
   subtype GameInputProcessor_Access_Array_Access is org.allbinary.game.input.GameInputProcessor_Package_References.GameInputProcessor_Access_Array_Access;
   function "=" (Left, Right : GameInputProcessor_Access_Array_Access) return Boolean renames org.allbinary.game.input.GameInputProcessor_Package_References."=";
   subtype GameInputProcessor_Access_Array_Access_Array is org.allbinary.game.input.GameInputProcessor_Package_References.GameInputProcessor_Access_Array_Access_Array;
   function "=" (Left, Right : GameInputProcessor_Access_Array_Access_Array) return Boolean renames org.allbinary.game.input.GameInputProcessor_Package_References."=";
   subtype GameInputProcessor_Access_Array_Access_Array_Access is org.allbinary.game.input.GameInputProcessor_Package_References.GameInputProcessor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GameInputProcessor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.input.GameInputProcessor_Package_References."=";
   subtype CollidableDestroyableDamageableLayer_Access is org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References.CollidableDestroyableDamageableLayer_Access;
   function "=" (Left, Right : CollidableDestroyableDamageableLayer_Access) return Boolean renames org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References."=";
   subtype CollidableDestroyableDamageableLayer_Access_Array is org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References.CollidableDestroyableDamageableLayer_Access_Array;
   function "=" (Left, Right : CollidableDestroyableDamageableLayer_Access_Array) return Boolean renames org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References."=";
   subtype CollidableDestroyableDamageableLayer_Access_Array_Access is org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References.CollidableDestroyableDamageableLayer_Access_Array_Access;
   function "=" (Left, Right : CollidableDestroyableDamageableLayer_Access_Array_Access) return Boolean renames org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References."=";
   subtype CollidableDestroyableDamageableLayer_Access_Array_Access_Array is org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References.CollidableDestroyableDamageableLayer_Access_Array_Access_Array;
   function "=" (Left, Right : CollidableDestroyableDamageableLayer_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References."=";
   subtype CollidableDestroyableDamageableLayer_Access_Array_Access_Array_Access is org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References.CollidableDestroyableDamageableLayer_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CollidableDestroyableDamageableLayer_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package_References."=";
   procedure Initialize_Fields (This : in out AnalogInputBuilder'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out AnalogInputBuilder'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return AnalogInputBuilder_Access is
      This : constant AnalogInputBuilder_Access := new AnalogInputBuilder;
   begin
      AnalogInputBuilder_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return AnalogInputBuilder_Access is
   begin
        return AnalogInputBuilder_Package.instance;
   end getInstance;

   procedure disable (This : in out AnalogInputBuilder; inputProcessorArray : GameInputProcessor_Access_Array_Access; collidableDestroyableDamageableLayer_Param : access CollidableDestroyableDamageableLayer_Package.CollidableDestroyableDamageableLayer'Class) is
      collidableDestroyableDamageableLayer : constant CollidableDestroyableDamageableLayer_Access := CollidableDestroyableDamageableLayer_Access (collidableDestroyableDamageableLayer_Param);
   begin
        inputProcessorArray (Canvas_Package.UP) := GameInputProcessor_Access (SpecialUpGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.DOWN) := GameInputProcessor_Access (SpecialDownGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.RIGHT) := GameInputProcessor_Access (SpecialRightGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.LEFT) := GameInputProcessor_Access (SpecialLeftGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.KEY_NUM0) := GameInputProcessor_Access (Special1GameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.KEY_NUM5) := GameInputProcessor_Access (Special3GameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
   end disable;

   procedure enable (This : in out AnalogInputBuilder; inputProcessorArray : GameInputProcessor_Access_Array_Access; collidableDestroyableDamageableLayer_Param : access CollidableDestroyableDamageableLayer_Package.CollidableDestroyableDamageableLayer'Class) is
      collidableDestroyableDamageableLayer : constant CollidableDestroyableDamageableLayer_Access := CollidableDestroyableDamageableLayer_Access (collidableDestroyableDamageableLayer_Param);
   begin
        inputProcessorArray (Canvas_Package.UP) := GameInputProcessor_Access (SpecialAnalogUpGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.DOWN) := GameInputProcessor_Access (SpecialAnalogDownGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.RIGHT) := GameInputProcessor_Access (SpecialAnalogRightGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.LEFT) := GameInputProcessor_Access (SpecialAnalogLeftGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.KEY_NUM0) := GameInputProcessor_Access (SpecialAnalogLeftTriggerGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
        inputProcessorArray (Canvas_Package.KEY_NUM5) := GameInputProcessor_Access (SpecialAnalogRightTriggerGameInputProcessor_Package.Create (collidableDestroyableDamageableLayer));
   end enable;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.layer.special.AnalogInputBuilder_Package");
   instance := AnalogInputBuilder_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.layer.special.AnalogInputBuilder_Package", Java_Static_Initializer_Error);

end org.allbinary.game.layer.special.AnalogInputBuilder_Package;


