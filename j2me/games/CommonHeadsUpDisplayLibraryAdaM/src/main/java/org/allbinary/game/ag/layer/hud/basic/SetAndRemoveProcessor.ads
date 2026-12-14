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
limited with org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package;
package org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References is
   type SetAndRemoveProcessor_Access is access all org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package.SetAndRemoveProcessor'Class;
   type SetAndRemoveProcessor_Access_Array is array (Natural range <>) of SetAndRemoveProcessor_Access;
   type SetAndRemoveProcessor_Access_Array_Access is access all SetAndRemoveProcessor_Access_Array;
   type SetAndRemoveProcessor_Access_Array_Access_Array is array (Natural range <>) of SetAndRemoveProcessor_Access_Array_Access;
   type SetAndRemoveProcessor_Access_Array_Access_Array_Access is access all SetAndRemoveProcessor_Access_Array_Access_Array;
   type SetAndRemoveProcessor_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SetAndRemoveProcessor_Access_Array_Access;
   end record;
   function Java_Box (Value : SetAndRemoveProcessor_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SetAndRemoveProcessor_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SetAndRemoveProcessor_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SetAndRemoveProcessor_Access_Array_Access is (if Value /= null and then Value.all in SetAndRemoveProcessor_Access_Array_Object'Class then SetAndRemoveProcessor_Access_Array_Object'Class (Value.all).Value else null);
   type SetAndRemoveProcessor_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SetAndRemoveProcessor_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : SetAndRemoveProcessor_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SetAndRemoveProcessor_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SetAndRemoveProcessor_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SetAndRemoveProcessor_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in SetAndRemoveProcessor_Access_Array_Access_Array_Object'Class then SetAndRemoveProcessor_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References;

with org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.canvas.Processor_Package; use org.allbinary.canvas.Processor_Package;
limited with org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package;
with org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References;

package org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package is

   package Processor_Package renames Standard.org.allbinary.canvas.Processor_Package;
   package Reference_Types is
   subtype PlayerGameNotificationHud_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access;
   use type PlayerGameNotificationHud_Access;
   subtype PlayerGameNotificationHud_Access_Array is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array;
   use type PlayerGameNotificationHud_Access_Array;
   subtype PlayerGameNotificationHud_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access;
   use type PlayerGameNotificationHud_Access_Array_Access;
   subtype PlayerGameNotificationHud_Access_Array_Access_Array is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access_Array;
   use type PlayerGameNotificationHud_Access_Array_Access_Array;
   subtype PlayerGameNotificationHud_Access_Array_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access_Array_Access;
   use type PlayerGameNotificationHud_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype SetAndRemoveProcessor_Access is org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.SetAndRemoveProcessor_Access;
   function "=" (Left, Right : SetAndRemoveProcessor_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References."=";
   subtype SetAndRemoveProcessor_Access_Array is org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.SetAndRemoveProcessor_Access_Array;
   function "=" (Left, Right : SetAndRemoveProcessor_Access_Array) return Boolean renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References."=";
   subtype SetAndRemoveProcessor_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.SetAndRemoveProcessor_Access_Array_Access;
   function "=" (Left, Right : SetAndRemoveProcessor_Access_Array_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References."=";
   function Java_Box (Value : SetAndRemoveProcessor_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.Java_Box;
   function Java_Unbox_SetAndRemoveProcessor_Access_Array (Value : access Java_Object'Class) return SetAndRemoveProcessor_Access_Array_Access renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.Java_Unbox_SetAndRemoveProcessor_Access_Array;
   subtype SetAndRemoveProcessor_Access_Array_Access_Array is org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.SetAndRemoveProcessor_Access_Array_Access_Array;
   function "=" (Left, Right : SetAndRemoveProcessor_Access_Array_Access_Array) return Boolean renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References."=";
   subtype SetAndRemoveProcessor_Access_Array_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.SetAndRemoveProcessor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SetAndRemoveProcessor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References."=";
   function Java_Box (Value : SetAndRemoveProcessor_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.Java_Box;
   function Java_Unbox_SetAndRemoveProcessor_Access_Array_Access_Array (Value : access Java_Object'Class) return SetAndRemoveProcessor_Access_Array_Access_Array_Access renames org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package_References.Java_Unbox_SetAndRemoveProcessor_Access_Array_Access_Array;

   type SetAndRemoveProcessor is new Processor with record
      updateMeasurementProcessor : PlayerGameNotificationHud_Access;
   end record;

   procedure Initialize (This : in out SetAndRemoveProcessor'Class; updateMeasurementProcessor_Param : access PlayerGameNotificationHud_Package.PlayerGameNotificationHud'Class);
   function Create (updateMeasurementProcessor_Param : access PlayerGameNotificationHud_Package.PlayerGameNotificationHud'Class) return SetAndRemoveProcessor_Access;
   procedure process (This : in out SetAndRemoveProcessor);

end org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor_Package;


