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
limited with org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package;
package org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References is
   type HorizontalRotationManeuverAIFactory_Access is access all org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package.HorizontalRotationManeuverAIFactory'Class;
   type HorizontalRotationManeuverAIFactory_Access_Array is array (Natural range <>) of HorizontalRotationManeuverAIFactory_Access;
   type HorizontalRotationManeuverAIFactory_Access_Array_Access is access all HorizontalRotationManeuverAIFactory_Access_Array;
   type HorizontalRotationManeuverAIFactory_Access_Array_Access_Array is array (Natural range <>) of HorizontalRotationManeuverAIFactory_Access_Array_Access;
   type HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access is access all HorizontalRotationManeuverAIFactory_Access_Array_Access_Array;
   type HorizontalRotationManeuverAIFactory_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : HorizontalRotationManeuverAIFactory_Access_Array_Access;
   end record;
   function Java_Box (Value : HorizontalRotationManeuverAIFactory_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new HorizontalRotationManeuverAIFactory_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_HorizontalRotationManeuverAIFactory_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return HorizontalRotationManeuverAIFactory_Access_Array_Access is (if Value /= null and then Value.all in HorizontalRotationManeuverAIFactory_Access_Array_Object'Class then HorizontalRotationManeuverAIFactory_Access_Array_Object'Class (Value.all).Value else null);
   type HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_HorizontalRotationManeuverAIFactory_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Object'Class then HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References;

with org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.ai.ArtificialIntelligenceInterface_Package; use org.allbinary.ai.ArtificialIntelligenceInterface_Package;
with org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface_Package; use org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;

package org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package is

   package ArtificialIntelligenceInterface_Package renames Standard.org.allbinary.ai.ArtificialIntelligenceInterface_Package;
   package ArtificialIntelligenceInterfaceFactoryInterface_Package renames Standard.org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface_Package;
   package GameInput_Package renames Standard.org.allbinary.game.input.GameInput_Package;
   package AllBinaryLayer_Package renames Standard.org.allbinary.layer.AllBinaryLayer_Package;
   package ABHashtable_Package renames Standard.org.allbinary.util.ABHashtable_Package;
   package Reference_Types is
   end Reference_Types;
   use Reference_Types;


   subtype HorizontalRotationManeuverAIFactory_Access is org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.HorizontalRotationManeuverAIFactory_Access;
   function "=" (Left, Right : HorizontalRotationManeuverAIFactory_Access) return Boolean renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References."=";
   subtype HorizontalRotationManeuverAIFactory_Access_Array is org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.HorizontalRotationManeuverAIFactory_Access_Array;
   function "=" (Left, Right : HorizontalRotationManeuverAIFactory_Access_Array) return Boolean renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References."=";
   subtype HorizontalRotationManeuverAIFactory_Access_Array_Access is org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.HorizontalRotationManeuverAIFactory_Access_Array_Access;
   function "=" (Left, Right : HorizontalRotationManeuverAIFactory_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References."=";
   function Java_Box (Value : HorizontalRotationManeuverAIFactory_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.Java_Box;
   function Java_Unbox_HorizontalRotationManeuverAIFactory_Access_Array (Value : access Java_Object'Class) return HorizontalRotationManeuverAIFactory_Access_Array_Access renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.Java_Unbox_HorizontalRotationManeuverAIFactory_Access_Array;
   subtype HorizontalRotationManeuverAIFactory_Access_Array_Access_Array is org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.HorizontalRotationManeuverAIFactory_Access_Array_Access_Array;
   function "=" (Left, Right : HorizontalRotationManeuverAIFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References."=";
   subtype HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access is org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References."=";
   function Java_Box (Value : HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.Java_Box;
   function Java_Unbox_HorizontalRotationManeuverAIFactory_Access_Array_Access_Array (Value : access Java_Object'Class) return HorizontalRotationManeuverAIFactory_Access_Array_Access_Array_Access renames org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package_References.Java_Unbox_HorizontalRotationManeuverAIFactory_Access_Array_Access_Array;

   type HorizontalRotationManeuverAIFactory is new Java_Object and ArtificialIntelligenceInterfaceFactoryInterface with null record;

   procedure Initialize (This : in out HorizontalRotationManeuverAIFactory'Class);
   function Create return HorizontalRotationManeuverAIFactory_Access;
   function getInstance (This : in out HorizontalRotationManeuverAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return ArtificialIntelligenceInterface_Access;
   procedure getInstance (This : in out HorizontalRotationManeuverAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class);

end org.allbinary.game.ag.ai.HorizontalRotationManeuverAIFactory_Package;


