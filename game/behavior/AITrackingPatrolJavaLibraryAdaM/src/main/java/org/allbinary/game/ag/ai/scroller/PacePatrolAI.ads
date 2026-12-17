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
limited with org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package;
package org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References is
   type PacePatrolAI_Access is access all org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package.PacePatrolAI'Class;
   type PacePatrolAI_Access_Array is array (Natural range <>) of PacePatrolAI_Access;
   type PacePatrolAI_Access_Array_Access is access all PacePatrolAI_Access_Array;
   type PacePatrolAI_Access_Array_Access_Array is array (Natural range <>) of PacePatrolAI_Access_Array_Access;
   type PacePatrolAI_Access_Array_Access_Array_Access is access all PacePatrolAI_Access_Array_Access_Array;
   type PacePatrolAI_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : PacePatrolAI_Access_Array_Access;
   end record;
   function Java_Box (Value : PacePatrolAI_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new PacePatrolAI_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_PacePatrolAI_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return PacePatrolAI_Access_Array_Access is (if Value /= null and then Value.all in PacePatrolAI_Access_Array_Object'Class then PacePatrolAI_Access_Array_Object'Class (Value.all).Value else null);
   type PacePatrolAI_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : PacePatrolAI_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : PacePatrolAI_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new PacePatrolAI_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_PacePatrolAI_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return PacePatrolAI_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in PacePatrolAI_Access_Array_Access_Array_Object'Class then PacePatrolAI_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References;

with org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
limited with org.allbinary.direction.Direction_Package;
with org.allbinary.direction.Direction_Package_References;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
limited with org.allbinary.game.tracking.TrackingEvent_Package;
with org.allbinary.game.tracking.TrackingEvent_Package_References;
with org.allbinary.game.tracking.TrackingEventListenerInterface_Package; use org.allbinary.game.tracking.TrackingEventListenerInterface_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package; use org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package; use org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package;

package org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package is

   package Direction_Package renames Standard.org.allbinary.direction.Direction_Package;
   package GameInput_Package renames Standard.org.allbinary.game.input.GameInput_Package;
   package TrackingEvent_Package renames Standard.org.allbinary.game.tracking.TrackingEvent_Package;
   package TrackingEventListenerInterface_Package renames Standard.org.allbinary.game.tracking.TrackingEventListenerInterface_Package;
   package AllBinaryLayer_Package renames Standard.org.allbinary.layer.AllBinaryLayer_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package AllBinaryEventObject_Package renames Standard.org.allbinary.logic.util.event.AllBinaryEventObject_Package;
   package ABHashtable_Package renames Standard.org.allbinary.util.ABHashtable_Package;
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
   end Reference_Types;
   use Reference_Types;


   subtype PacePatrolAI_Access is org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.PacePatrolAI_Access;
   function "=" (Left, Right : PacePatrolAI_Access) return Boolean renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References."=";
   subtype PacePatrolAI_Access_Array is org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.PacePatrolAI_Access_Array;
   function "=" (Left, Right : PacePatrolAI_Access_Array) return Boolean renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References."=";
   subtype PacePatrolAI_Access_Array_Access is org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.PacePatrolAI_Access_Array_Access;
   function "=" (Left, Right : PacePatrolAI_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References."=";
   function Java_Box (Value : PacePatrolAI_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.Java_Box;
   function Java_Unbox_PacePatrolAI_Access_Array (Value : access Java_Object'Class) return PacePatrolAI_Access_Array_Access renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.Java_Unbox_PacePatrolAI_Access_Array;
   subtype PacePatrolAI_Access_Array_Access_Array is org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.PacePatrolAI_Access_Array_Access_Array;
   function "=" (Left, Right : PacePatrolAI_Access_Array_Access_Array) return Boolean renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References."=";
   subtype PacePatrolAI_Access_Array_Access_Array_Access is org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.PacePatrolAI_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PacePatrolAI_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References."=";
   function Java_Box (Value : PacePatrolAI_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.Java_Box;
   function Java_Unbox_PacePatrolAI_Access_Array_Access_Array (Value : access Java_Object'Class) return PacePatrolAI_Access_Array_Access_Array_Access renames org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package_References.Java_Unbox_PacePatrolAI_Access_Array_Access_Array;

   type PacePatrolAI is new BasePatrolAI and TrackingEventListenerInterface with record
      trackingList : BasicArrayList_Access;
      firingDistance : Integer;
      isFollowLimitedByTerrain : Boolean;
   end record;

   procedure Initialize (This : in out PacePatrolAI'Class; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class);
   function Create (hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return PacePatrolAI_Access;
   procedure processAI (This : in out PacePatrolAI; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class);
   function setFiringDirectionForTargetIfInRange (This : in out PacePatrolAI) return Direction_Access;
   procedure disable (This : in out PacePatrolAI);
   procedure onEvent (This : in out PacePatrolAI; eventObject_Param : access AllBinaryEventObject_Package.AllBinaryEventObject'Class);
   procedure onMovement (This : in out PacePatrolAI; trackingEvent_Param : access TrackingEvent_Package.TrackingEvent'Class);
   function getFiringDistance (This : in out PacePatrolAI) return Integer;
   procedure setFiringDistance (This : in out PacePatrolAI; firingDistance : Integer);

end org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package;


