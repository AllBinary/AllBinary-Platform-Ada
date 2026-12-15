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
limited with org.allbinary.game.ag.ai.BoundBounceAI_Package;
package org.allbinary.game.ag.ai.BoundBounceAI_Package_References is
   type BoundBounceAI_Access is access all org.allbinary.game.ag.ai.BoundBounceAI_Package.BoundBounceAI'Class;
   type BoundBounceAI_Access_Array is array (Natural range <>) of BoundBounceAI_Access;
   type BoundBounceAI_Access_Array_Access is access all BoundBounceAI_Access_Array;
   type BoundBounceAI_Access_Array_Access_Array is array (Natural range <>) of BoundBounceAI_Access_Array_Access;
   type BoundBounceAI_Access_Array_Access_Array_Access is access all BoundBounceAI_Access_Array_Access_Array;
   type BoundBounceAI_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : BoundBounceAI_Access_Array_Access;
   end record;
   function Java_Box (Value : BoundBounceAI_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new BoundBounceAI_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_BoundBounceAI_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return BoundBounceAI_Access_Array_Access is (if Value /= null and then Value.all in BoundBounceAI_Access_Array_Object'Class then BoundBounceAI_Access_Array_Object'Class (Value.all).Value else null);
   type BoundBounceAI_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : BoundBounceAI_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : BoundBounceAI_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new BoundBounceAI_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_BoundBounceAI_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return BoundBounceAI_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in BoundBounceAI_Access_Array_Access_Array_Object'Class then BoundBounceAI_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.ag.ai.BoundBounceAI_Package_References;

with org.allbinary.game.ag.ai.BoundBounceAI_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
limited with org.allbinary.bounds.BoundsVisitorInterface_Package;
with org.allbinary.bounds.BoundsVisitorInterface_Package_References;
limited with org.allbinary.bounds.LayerBounds_Package;
with org.allbinary.bounds.LayerBounds_Package_References;
with org.allbinary.game.ai.BasicAI_Package; use org.allbinary.game.ai.BasicAI_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;

package org.allbinary.game.ag.ai.BoundBounceAI_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package BoundsVisitorInterface_Package renames Standard.org.allbinary.bounds.BoundsVisitorInterface_Package;
   package LayerBounds_Package renames Standard.org.allbinary.bounds.LayerBounds_Package;
   package BasicAI_Package renames Standard.org.allbinary.game.ai.BasicAI_Package;
   package GameInput_Package renames Standard.org.allbinary.game.input.GameInput_Package;
   package AllBinaryLayer_Package renames Standard.org.allbinary.layer.AllBinaryLayer_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package Reference_Types is
   subtype BoundsVisitorInterface_Access is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access;
   use type BoundsVisitorInterface_Access;
   subtype BoundsVisitorInterface_Access_Array is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access_Array;
   use type BoundsVisitorInterface_Access_Array;
   subtype BoundsVisitorInterface_Access_Array_Access is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access_Array_Access;
   use type BoundsVisitorInterface_Access_Array_Access;
   subtype BoundsVisitorInterface_Access_Array_Access_Array is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access_Array_Access_Array;
   use type BoundsVisitorInterface_Access_Array_Access_Array;
   subtype BoundsVisitorInterface_Access_Array_Access_Array_Access is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access_Array_Access_Array_Access;
   use type BoundsVisitorInterface_Access_Array_Access_Array_Access;
   subtype LayerBounds_Access is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access;
   use type LayerBounds_Access;
   subtype LayerBounds_Access_Array is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access_Array;
   use type LayerBounds_Access_Array;
   subtype LayerBounds_Access_Array_Access is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access_Array_Access;
   use type LayerBounds_Access_Array_Access;
   subtype LayerBounds_Access_Array_Access_Array is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access_Array_Access_Array;
   use type LayerBounds_Access_Array_Access_Array;
   subtype LayerBounds_Access_Array_Access_Array_Access is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access_Array_Access_Array_Access;
   use type LayerBounds_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype BoundBounceAI_Access is org.allbinary.game.ag.ai.BoundBounceAI_Package_References.BoundBounceAI_Access;
   function "=" (Left, Right : BoundBounceAI_Access) return Boolean renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References."=";
   subtype BoundBounceAI_Access_Array is org.allbinary.game.ag.ai.BoundBounceAI_Package_References.BoundBounceAI_Access_Array;
   function "=" (Left, Right : BoundBounceAI_Access_Array) return Boolean renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References."=";
   subtype BoundBounceAI_Access_Array_Access is org.allbinary.game.ag.ai.BoundBounceAI_Package_References.BoundBounceAI_Access_Array_Access;
   function "=" (Left, Right : BoundBounceAI_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References."=";
   function Java_Box (Value : BoundBounceAI_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References.Java_Box;
   function Java_Unbox_BoundBounceAI_Access_Array (Value : access Java_Object'Class) return BoundBounceAI_Access_Array_Access renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References.Java_Unbox_BoundBounceAI_Access_Array;
   subtype BoundBounceAI_Access_Array_Access_Array is org.allbinary.game.ag.ai.BoundBounceAI_Package_References.BoundBounceAI_Access_Array_Access_Array;
   function "=" (Left, Right : BoundBounceAI_Access_Array_Access_Array) return Boolean renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References."=";
   subtype BoundBounceAI_Access_Array_Access_Array_Access is org.allbinary.game.ag.ai.BoundBounceAI_Package_References.BoundBounceAI_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BoundBounceAI_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References."=";
   function Java_Box (Value : BoundBounceAI_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References.Java_Box;
   function Java_Unbox_BoundBounceAI_Access_Array_Access_Array (Value : access Java_Object'Class) return BoundBounceAI_Access_Array_Access_Array_Access renames org.allbinary.game.ag.ai.BoundBounceAI_Package_References.Java_Unbox_BoundBounceAI_Access_Array_Access_Array;

   type BoundBounceAI is new BasicAI with record
      currentRelativeAngle : Integer;
      layerBounds : LayerBounds_Access;
      boundsVisitorInterface : BoundsVisitorInterface_Access;
   end record;

   procedure Initialize (This : in out BoundBounceAI'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class; layerBounds_Param : access LayerBounds_Package.LayerBounds'Class; boundsVisitorInterface_Param : access BoundsVisitorInterface_Package.BoundsVisitorInterface'Class);
   function Create (ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class; layerBounds_Param : access LayerBounds_Package.LayerBounds'Class; boundsVisitorInterface_Param : access BoundsVisitorInterface_Package.BoundsVisitorInterface'Class) return BoundBounceAI_Access;
   procedure paint (This : in out BoundBounceAI; graphics_Param : access Graphics_Package.Graphics'Class);
   procedure processAI (This : in out BoundBounceAI; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class);

end org.allbinary.game.ag.ai.BoundBounceAI_Package;


