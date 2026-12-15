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
limited with org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package;
package org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References is
   type DiveAndDirectionalTrackingAI_Access is access all org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package.DiveAndDirectionalTrackingAI'Class;
   type DiveAndDirectionalTrackingAI_Access_Array is array (Natural range <>) of DiveAndDirectionalTrackingAI_Access;
   type DiveAndDirectionalTrackingAI_Access_Array_Access is access all DiveAndDirectionalTrackingAI_Access_Array;
   type DiveAndDirectionalTrackingAI_Access_Array_Access_Array is array (Natural range <>) of DiveAndDirectionalTrackingAI_Access_Array_Access;
   type DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access is access all DiveAndDirectionalTrackingAI_Access_Array_Access_Array;
   type DiveAndDirectionalTrackingAI_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : DiveAndDirectionalTrackingAI_Access_Array_Access;
   end record;
   function Java_Box (Value : DiveAndDirectionalTrackingAI_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new DiveAndDirectionalTrackingAI_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_DiveAndDirectionalTrackingAI_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return DiveAndDirectionalTrackingAI_Access_Array_Access is (if Value /= null and then Value.all in DiveAndDirectionalTrackingAI_Access_Array_Object'Class then DiveAndDirectionalTrackingAI_Access_Array_Object'Class (Value.all).Value else null);
   type DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_DiveAndDirectionalTrackingAI_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Object'Class then DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References;

with org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.ai.ArtificialIntelligenceInterface_Package; use org.allbinary.ai.ArtificialIntelligenceInterface_Package;
limited with org.allbinary.direction.Direction_Package;
with org.allbinary.direction.Direction_Package_References;
limited with org.allbinary.direction.DirectionFactory_Package;
with org.allbinary.direction.DirectionFactory_Package_References;
limited with org.allbinary.direction.DirectionalInterface_Package;
with org.allbinary.direction.DirectionalInterface_Package_References;
with org.allbinary.game.ai.BasicAI_Package; use org.allbinary.game.ai.BasicAI_Package;
limited with org.allbinary.game.combat.destroy.event.DestroyedEvent_Package;
with org.allbinary.game.combat.destroy.event.DestroyedEvent_Package_References;
with org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface_Package; use org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
limited with org.allbinary.game.physics.velocity.BasicVelocityProperties_Package;
with org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References;
limited with org.allbinary.game.tracking.TrackingEvent_Package;
with org.allbinary.game.tracking.TrackingEvent_Package_References;
with org.allbinary.game.tracking.TrackingEventListenerInterface_Package; use org.allbinary.game.tracking.TrackingEventListenerInterface_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
limited with org.allbinary.logic.math.MathUtil_Package;
with org.allbinary.logic.math.MathUtil_Package_References;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package; use org.allbinary.logic.util.event.AllBinaryEventObject_Package;
limited with org.allbinary.logic.util.visitor.Visitor_Package;
with org.allbinary.logic.util.visitor.Visitor_Package_References;
limited with org.allbinary.time.GameTickTimeDelayHelper_Package;
with org.allbinary.time.GameTickTimeDelayHelper_Package_References;
limited with org.allbinary.time.TimeDelayHelper_Package;
with org.allbinary.time.TimeDelayHelper_Package_References;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;

package org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package is

   package ArtificialIntelligenceInterface_Package renames Standard.org.allbinary.ai.ArtificialIntelligenceInterface_Package;
   package Direction_Package renames Standard.org.allbinary.direction.Direction_Package;
   package DirectionFactory_Package renames Standard.org.allbinary.direction.DirectionFactory_Package;
   package DirectionalInterface_Package renames Standard.org.allbinary.direction.DirectionalInterface_Package;
   package BasicAI_Package renames Standard.org.allbinary.game.ai.BasicAI_Package;
   package DestroyedEvent_Package renames Standard.org.allbinary.game.combat.destroy.event.DestroyedEvent_Package;
   package DestroyedEventListenerInterface_Package renames Standard.org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface_Package;
   package GameInput_Package renames Standard.org.allbinary.game.input.GameInput_Package;
   package BasicVelocityProperties_Package renames Standard.org.allbinary.game.physics.velocity.BasicVelocityProperties_Package;
   package TrackingEvent_Package renames Standard.org.allbinary.game.tracking.TrackingEvent_Package;
   package TrackingEventListenerInterface_Package renames Standard.org.allbinary.game.tracking.TrackingEventListenerInterface_Package;
   package AllBinaryLayer_Package renames Standard.org.allbinary.layer.AllBinaryLayer_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package MathUtil_Package renames Standard.org.allbinary.logic.math.MathUtil_Package;
   package AllBinaryEventObject_Package renames Standard.org.allbinary.logic.util.event.AllBinaryEventObject_Package;
   package Visitor_Package renames Standard.org.allbinary.logic.util.visitor.Visitor_Package;
   package GameTickTimeDelayHelper_Package renames Standard.org.allbinary.time.GameTickTimeDelayHelper_Package;
   package TimeDelayHelper_Package renames Standard.org.allbinary.time.TimeDelayHelper_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype Direction_Access is org.allbinary.direction.Direction_Package_References.Direction_Access;
   use type Direction_Access;
   subtype Direction_Access_Array is org.allbinary.direction.Direction_Package_References.Direction_Access_Array;
   use type Direction_Access_Array;
   subtype Direction_Access_Array_Access is org.allbinary.direction.Direction_Package_References.Direction_Access_Array_Access;
   use type Direction_Access_Array_Access;
   subtype Direction_Access_Array_Access_Array is org.allbinary.direction.Direction_Package_References.Direction_Access_Array_Access_Array;
   use type Direction_Access_Array_Access_Array;
   subtype Direction_Access_Array_Access_Array_Access is org.allbinary.direction.Direction_Package_References.Direction_Access_Array_Access_Array_Access;
   use type Direction_Access_Array_Access_Array_Access;
   subtype DirectionFactory_Access is org.allbinary.direction.DirectionFactory_Package_References.DirectionFactory_Access;
   use type DirectionFactory_Access;
   subtype DirectionFactory_Access_Array is org.allbinary.direction.DirectionFactory_Package_References.DirectionFactory_Access_Array;
   use type DirectionFactory_Access_Array;
   subtype DirectionFactory_Access_Array_Access is org.allbinary.direction.DirectionFactory_Package_References.DirectionFactory_Access_Array_Access;
   use type DirectionFactory_Access_Array_Access;
   subtype DirectionFactory_Access_Array_Access_Array is org.allbinary.direction.DirectionFactory_Package_References.DirectionFactory_Access_Array_Access_Array;
   use type DirectionFactory_Access_Array_Access_Array;
   subtype DirectionFactory_Access_Array_Access_Array_Access is org.allbinary.direction.DirectionFactory_Package_References.DirectionFactory_Access_Array_Access_Array_Access;
   use type DirectionFactory_Access_Array_Access_Array_Access;
   subtype DirectionalInterface_Access is org.allbinary.direction.DirectionalInterface_Package_References.DirectionalInterface_Access;
   use type DirectionalInterface_Access;
   subtype DirectionalInterface_Access_Array is org.allbinary.direction.DirectionalInterface_Package_References.DirectionalInterface_Access_Array;
   use type DirectionalInterface_Access_Array;
   subtype DirectionalInterface_Access_Array_Access is org.allbinary.direction.DirectionalInterface_Package_References.DirectionalInterface_Access_Array_Access;
   use type DirectionalInterface_Access_Array_Access;
   subtype DirectionalInterface_Access_Array_Access_Array is org.allbinary.direction.DirectionalInterface_Package_References.DirectionalInterface_Access_Array_Access_Array;
   use type DirectionalInterface_Access_Array_Access_Array;
   subtype DirectionalInterface_Access_Array_Access_Array_Access is org.allbinary.direction.DirectionalInterface_Package_References.DirectionalInterface_Access_Array_Access_Array_Access;
   use type DirectionalInterface_Access_Array_Access_Array_Access;
   subtype DestroyedEvent_Access is org.allbinary.game.combat.destroy.event.DestroyedEvent_Package_References.DestroyedEvent_Access;
   use type DestroyedEvent_Access;
   subtype DestroyedEvent_Access_Array is org.allbinary.game.combat.destroy.event.DestroyedEvent_Package_References.DestroyedEvent_Access_Array;
   use type DestroyedEvent_Access_Array;
   subtype DestroyedEvent_Access_Array_Access is org.allbinary.game.combat.destroy.event.DestroyedEvent_Package_References.DestroyedEvent_Access_Array_Access;
   use type DestroyedEvent_Access_Array_Access;
   subtype DestroyedEvent_Access_Array_Access_Array is org.allbinary.game.combat.destroy.event.DestroyedEvent_Package_References.DestroyedEvent_Access_Array_Access_Array;
   use type DestroyedEvent_Access_Array_Access_Array;
   subtype DestroyedEvent_Access_Array_Access_Array_Access is org.allbinary.game.combat.destroy.event.DestroyedEvent_Package_References.DestroyedEvent_Access_Array_Access_Array_Access;
   use type DestroyedEvent_Access_Array_Access_Array_Access;
   subtype BasicVelocityProperties_Access is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access;
   use type BasicVelocityProperties_Access;
   subtype BasicVelocityProperties_Access_Array is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access_Array;
   use type BasicVelocityProperties_Access_Array;
   subtype BasicVelocityProperties_Access_Array_Access is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access_Array_Access;
   use type BasicVelocityProperties_Access_Array_Access;
   subtype BasicVelocityProperties_Access_Array_Access_Array is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access_Array_Access_Array;
   use type BasicVelocityProperties_Access_Array_Access_Array;
   subtype BasicVelocityProperties_Access_Array_Access_Array_Access is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access_Array_Access_Array_Access;
   use type BasicVelocityProperties_Access_Array_Access_Array_Access;
   subtype TrackingEvent_Access is org.allbinary.game.tracking.TrackingEvent_Package_References.TrackingEvent_Access;
   use type TrackingEvent_Access;
   subtype TrackingEvent_Access_Array is org.allbinary.game.tracking.TrackingEvent_Package_References.TrackingEvent_Access_Array;
   use type TrackingEvent_Access_Array;
   subtype TrackingEvent_Access_Array_Access is org.allbinary.game.tracking.TrackingEvent_Package_References.TrackingEvent_Access_Array_Access;
   use type TrackingEvent_Access_Array_Access;
   subtype TrackingEvent_Access_Array_Access_Array is org.allbinary.game.tracking.TrackingEvent_Package_References.TrackingEvent_Access_Array_Access_Array;
   use type TrackingEvent_Access_Array_Access_Array;
   subtype TrackingEvent_Access_Array_Access_Array_Access is org.allbinary.game.tracking.TrackingEvent_Package_References.TrackingEvent_Access_Array_Access_Array_Access;
   use type TrackingEvent_Access_Array_Access_Array_Access;
   subtype MathUtil_Access is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access;
   use type MathUtil_Access;
   subtype MathUtil_Access_Array is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access_Array;
   use type MathUtil_Access_Array;
   subtype MathUtil_Access_Array_Access is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access_Array_Access;
   use type MathUtil_Access_Array_Access;
   subtype MathUtil_Access_Array_Access_Array is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access_Array_Access_Array;
   use type MathUtil_Access_Array_Access_Array;
   subtype MathUtil_Access_Array_Access_Array_Access is org.allbinary.logic.math.MathUtil_Package_References.MathUtil_Access_Array_Access_Array_Access;
   use type MathUtil_Access_Array_Access_Array_Access;
   subtype Visitor_Access is org.allbinary.logic.util.visitor.Visitor_Package_References.Visitor_Access;
   use type Visitor_Access;
   subtype Visitor_Access_Array is org.allbinary.logic.util.visitor.Visitor_Package_References.Visitor_Access_Array;
   use type Visitor_Access_Array;
   subtype Visitor_Access_Array_Access is org.allbinary.logic.util.visitor.Visitor_Package_References.Visitor_Access_Array_Access;
   use type Visitor_Access_Array_Access;
   subtype Visitor_Access_Array_Access_Array is org.allbinary.logic.util.visitor.Visitor_Package_References.Visitor_Access_Array_Access_Array;
   use type Visitor_Access_Array_Access_Array;
   subtype Visitor_Access_Array_Access_Array_Access is org.allbinary.logic.util.visitor.Visitor_Package_References.Visitor_Access_Array_Access_Array_Access;
   use type Visitor_Access_Array_Access_Array_Access;
   subtype GameTickTimeDelayHelper_Access is org.allbinary.time.GameTickTimeDelayHelper_Package_References.GameTickTimeDelayHelper_Access;
   use type GameTickTimeDelayHelper_Access;
   subtype GameTickTimeDelayHelper_Access_Array is org.allbinary.time.GameTickTimeDelayHelper_Package_References.GameTickTimeDelayHelper_Access_Array;
   use type GameTickTimeDelayHelper_Access_Array;
   subtype GameTickTimeDelayHelper_Access_Array_Access is org.allbinary.time.GameTickTimeDelayHelper_Package_References.GameTickTimeDelayHelper_Access_Array_Access;
   use type GameTickTimeDelayHelper_Access_Array_Access;
   subtype GameTickTimeDelayHelper_Access_Array_Access_Array is org.allbinary.time.GameTickTimeDelayHelper_Package_References.GameTickTimeDelayHelper_Access_Array_Access_Array;
   use type GameTickTimeDelayHelper_Access_Array_Access_Array;
   subtype GameTickTimeDelayHelper_Access_Array_Access_Array_Access is org.allbinary.time.GameTickTimeDelayHelper_Package_References.GameTickTimeDelayHelper_Access_Array_Access_Array_Access;
   use type GameTickTimeDelayHelper_Access_Array_Access_Array_Access;
   subtype TimeDelayHelper_Access is org.allbinary.time.TimeDelayHelper_Package_References.TimeDelayHelper_Access;
   use type TimeDelayHelper_Access;
   subtype TimeDelayHelper_Access_Array is org.allbinary.time.TimeDelayHelper_Package_References.TimeDelayHelper_Access_Array;
   use type TimeDelayHelper_Access_Array;
   subtype TimeDelayHelper_Access_Array_Access is org.allbinary.time.TimeDelayHelper_Package_References.TimeDelayHelper_Access_Array_Access;
   use type TimeDelayHelper_Access_Array_Access;
   subtype TimeDelayHelper_Access_Array_Access_Array is org.allbinary.time.TimeDelayHelper_Package_References.TimeDelayHelper_Access_Array_Access_Array;
   use type TimeDelayHelper_Access_Array_Access_Array;
   subtype TimeDelayHelper_Access_Array_Access_Array_Access is org.allbinary.time.TimeDelayHelper_Package_References.TimeDelayHelper_Access_Array_Access_Array_Access;
   use type TimeDelayHelper_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype DiveAndDirectionalTrackingAI_Access is org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.DiveAndDirectionalTrackingAI_Access;
   function "=" (Left, Right : DiveAndDirectionalTrackingAI_Access) return Boolean renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References."=";
   subtype DiveAndDirectionalTrackingAI_Access_Array is org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.DiveAndDirectionalTrackingAI_Access_Array;
   function "=" (Left, Right : DiveAndDirectionalTrackingAI_Access_Array) return Boolean renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References."=";
   subtype DiveAndDirectionalTrackingAI_Access_Array_Access is org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.DiveAndDirectionalTrackingAI_Access_Array_Access;
   function "=" (Left, Right : DiveAndDirectionalTrackingAI_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References."=";
   function Java_Box (Value : DiveAndDirectionalTrackingAI_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.Java_Box;
   function Java_Unbox_DiveAndDirectionalTrackingAI_Access_Array (Value : access Java_Object'Class) return DiveAndDirectionalTrackingAI_Access_Array_Access renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.Java_Unbox_DiveAndDirectionalTrackingAI_Access_Array;
   subtype DiveAndDirectionalTrackingAI_Access_Array_Access_Array is org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.DiveAndDirectionalTrackingAI_Access_Array_Access_Array;
   function "=" (Left, Right : DiveAndDirectionalTrackingAI_Access_Array_Access_Array) return Boolean renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References."=";
   subtype DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access is org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access;
   function "=" (Left, Right : DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References."=";
   function Java_Box (Value : DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.Java_Box;
   function Java_Unbox_DiveAndDirectionalTrackingAI_Access_Array_Access_Array (Value : access Java_Object'Class) return DiveAndDirectionalTrackingAI_Access_Array_Access_Array_Access renames org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package_References.Java_Unbox_DiveAndDirectionalTrackingAI_Access_Array_Access_Array;

   type DiveAndDirectionalTrackingAI is new BasicAI and TrackingEventListenerInterface and DestroyedEventListenerInterface with record
      mathUtil : MathUtil_Access;
      directionFactory : DirectionFactory_Access;
      gameTickTimeDelayHelper : GameTickTimeDelayHelper_Access;
      timeDelayHelper : TimeDelayHelper_Access;
      list : BasicArrayList_Access;
      directionalInterface : DirectionalInterface_Access;
      velocityInterface : BasicVelocityProperties_Access;
      directionToKeyMap : Integer_Array_Access;
      initialDropped : Boolean;
      diveP : Boolean;
      directionOfTarget : Direction_Access;
      MIN_DISTANCE : Integer;
      lastTrackingLayerInterface : AllBinaryLayer_Access;
      artificialIntelligenceInterface : ArtificialIntelligenceInterface_Access;
      aiVistor : Visitor_Access;
      lastDirection : Direction_Access;
   end record;

   procedure Initialize (This : in out DiveAndDirectionalTrackingAI'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; artificialIntelligenceInterface_Param : access ArtificialIntelligenceInterface_Package.ArtificialIntelligenceInterface'Class; gameInput_Param : access GameInput_Package.GameInput'Class; visitor_Param : access Visitor_Package.Visitor'Class);
   function Create (ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; artificialIntelligenceInterface_Param : access ArtificialIntelligenceInterface_Package.ArtificialIntelligenceInterface'Class; gameInput_Param : access GameInput_Package.GameInput'Class; visitor_Param : access Visitor_Package.Visitor'Class) return DiveAndDirectionalTrackingAI_Access;
   procedure processAI (This : in out DiveAndDirectionalTrackingAI; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class);
   procedure init (This : in out DiveAndDirectionalTrackingAI);
   procedure target (This : in out DiveAndDirectionalTrackingAI; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class);
   procedure verticalTargeting (This : in out DiveAndDirectionalTrackingAI; x : Integer);
   procedure horizontalTargeting (This : in out DiveAndDirectionalTrackingAI; y : Integer);
   procedure setDive (This : in out DiveAndDirectionalTrackingAI);
   procedure moveRight (This : in out DiveAndDirectionalTrackingAI);
   procedure moveLeft (This : in out DiveAndDirectionalTrackingAI);
   procedure moveDown (This : in out DiveAndDirectionalTrackingAI);
   procedure moveUp (This : in out DiveAndDirectionalTrackingAI);
   procedure dive (This : in out DiveAndDirectionalTrackingAI);
   procedure attack (This : in out DiveAndDirectionalTrackingAI);
   procedure drop (This : in out DiveAndDirectionalTrackingAI);
   function isBeyondTarget (This : in out DiveAndDirectionalTrackingAI) return Boolean;
   procedure onEvent (This : in out DiveAndDirectionalTrackingAI; eventObject_Param : access AllBinaryEventObject_Package.AllBinaryEventObject'Class);
   procedure onMovement (This : in out DiveAndDirectionalTrackingAI; trackingEvent_Param : access TrackingEvent_Package.TrackingEvent'Class);
   procedure onDestroyed (This : in out DiveAndDirectionalTrackingAI; destroyedEvent_Param : access DestroyedEvent_Package.DestroyedEvent'Class);
   procedure setLastDirection (This : in out DiveAndDirectionalTrackingAI; lastDirection_Param : access Direction_Package.Direction'Class);
   procedure setLastKey (This : in out DiveAndDirectionalTrackingAI; lastKey : Integer);
   function getLastDirection (This : in out DiveAndDirectionalTrackingAI) return Direction_Access;
   function toString (This : in out DiveAndDirectionalTrackingAI) return Unbounded_String;

end org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI_Package;


