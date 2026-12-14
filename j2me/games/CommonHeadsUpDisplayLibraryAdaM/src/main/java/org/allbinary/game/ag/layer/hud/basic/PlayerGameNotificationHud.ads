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
limited with org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package;
package org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References is
   type PlayerGameNotificationHud_Access is access all org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package.PlayerGameNotificationHud'Class;
   type PlayerGameNotificationHud_Access_Array is array (Natural range <>) of PlayerGameNotificationHud_Access;
   type PlayerGameNotificationHud_Access_Array_Access is access all PlayerGameNotificationHud_Access_Array;
   type PlayerGameNotificationHud_Access_Array_Access_Array is array (Natural range <>) of PlayerGameNotificationHud_Access_Array_Access;
   type PlayerGameNotificationHud_Access_Array_Access_Array_Access is access all PlayerGameNotificationHud_Access_Array_Access_Array;
   type PlayerGameNotificationHud_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : PlayerGameNotificationHud_Access_Array_Access;
   end record;
   function Java_Box (Value : PlayerGameNotificationHud_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new PlayerGameNotificationHud_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_PlayerGameNotificationHud_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return PlayerGameNotificationHud_Access_Array_Access is (if Value /= null and then Value.all in PlayerGameNotificationHud_Access_Array_Object'Class then PlayerGameNotificationHud_Access_Array_Object'Class (Value.all).Value else null);
   type PlayerGameNotificationHud_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : PlayerGameNotificationHud_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : PlayerGameNotificationHud_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new PlayerGameNotificationHud_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_PlayerGameNotificationHud_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return PlayerGameNotificationHud_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in PlayerGameNotificationHud_Access_Array_Access_Array_Object'Class then PlayerGameNotificationHud_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References;

with org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
limited with org.allbinary.canvas.Processor_Package;
with org.allbinary.canvas.Processor_Package_References;
limited with org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package;
with org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package_References;
with org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud_Package; use org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud_Package;
limited with org.allbinary.graphics.CustomGPoint_Package;
with org.allbinary.graphics.CustomGPoint_Package_References;
with org.allbinary.graphics.GPoint_Package; use org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package; use org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package; use org.allbinary.graphics.font.UpdateMyFontInterface_Package;
limited with org.allbinary.time.GameTickTimeDelayHelper_Package;
with org.allbinary.time.GameTickTimeDelayHelper_Package_References;
limited with org.allbinary.time.TimeDelayHelper_Package;
with org.allbinary.time.TimeDelayHelper_Package_References;
limited with org.allbinary.util.CircularIndexUtil_Package;
with org.allbinary.util.CircularIndexUtil_Package_References;

package org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package Processor_Package renames Standard.org.allbinary.canvas.Processor_Package;
   package GameNotification_Package renames Standard.org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package;
   package GameNotificationHud_Package renames Standard.org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud_Package;
   package CustomGPoint_Package renames Standard.org.allbinary.graphics.CustomGPoint_Package;
   package GPoint_Package renames Standard.org.allbinary.graphics.GPoint_Package;
   package BasicColor_Package renames Standard.org.allbinary.graphics.color.BasicColor_Package;
   package DisplayInfoSingleton_Package renames Standard.org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
   package UpdateMyFontInterface_Package renames Standard.org.allbinary.graphics.font.UpdateMyFontInterface_Package;
   package GameTickTimeDelayHelper_Package renames Standard.org.allbinary.time.GameTickTimeDelayHelper_Package;
   package TimeDelayHelper_Package renames Standard.org.allbinary.time.TimeDelayHelper_Package;
   package CircularIndexUtil_Package renames Standard.org.allbinary.util.CircularIndexUtil_Package;
   package Reference_Types is
   subtype Processor_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access;
   use type Processor_Access;
   subtype Processor_Access_Array is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array;
   use type Processor_Access_Array;
   subtype Processor_Access_Array_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access;
   use type Processor_Access_Array_Access;
   subtype Processor_Access_Array_Access_Array is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access_Array;
   use type Processor_Access_Array_Access_Array;
   subtype Processor_Access_Array_Access_Array_Access is org.allbinary.canvas.Processor_Package_References.Processor_Access_Array_Access_Array_Access;
   use type Processor_Access_Array_Access_Array_Access;
   subtype GameNotification_Access is org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package_References.GameNotification_Access;
   use type GameNotification_Access;
   subtype GameNotification_Access_Array is org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package_References.GameNotification_Access_Array;
   use type GameNotification_Access_Array;
   subtype GameNotification_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package_References.GameNotification_Access_Array_Access;
   use type GameNotification_Access_Array_Access;
   subtype GameNotification_Access_Array_Access_Array is org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package_References.GameNotification_Access_Array_Access_Array;
   use type GameNotification_Access_Array_Access_Array;
   subtype GameNotification_Access_Array_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package_References.GameNotification_Access_Array_Access_Array_Access;
   use type GameNotification_Access_Array_Access_Array_Access;
   subtype CustomGPoint_Access is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access;
   use type CustomGPoint_Access;
   subtype CustomGPoint_Access_Array is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access_Array;
   use type CustomGPoint_Access_Array;
   subtype CustomGPoint_Access_Array_Access is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access_Array_Access;
   use type CustomGPoint_Access_Array_Access;
   subtype CustomGPoint_Access_Array_Access_Array is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access_Array_Access_Array;
   use type CustomGPoint_Access_Array_Access_Array;
   subtype CustomGPoint_Access_Array_Access_Array_Access is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access_Array_Access_Array_Access;
   use type CustomGPoint_Access_Array_Access_Array_Access;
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
   subtype CircularIndexUtil_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access;
   use type CircularIndexUtil_Access;
   subtype CircularIndexUtil_Access_Array is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array;
   use type CircularIndexUtil_Access_Array;
   subtype CircularIndexUtil_Access_Array_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access;
   use type CircularIndexUtil_Access_Array_Access;
   subtype CircularIndexUtil_Access_Array_Access_Array is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access_Array;
   use type CircularIndexUtil_Access_Array_Access_Array;
   subtype CircularIndexUtil_Access_Array_Access_Array_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access_Array_Access;
   use type CircularIndexUtil_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype PlayerGameNotificationHud_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access;
   function "=" (Left, Right : PlayerGameNotificationHud_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   subtype PlayerGameNotificationHud_Access_Array is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array;
   function "=" (Left, Right : PlayerGameNotificationHud_Access_Array) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   subtype PlayerGameNotificationHud_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access;
   function "=" (Left, Right : PlayerGameNotificationHud_Access_Array_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   function Java_Box (Value : PlayerGameNotificationHud_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.Java_Box;
   function Java_Unbox_PlayerGameNotificationHud_Access_Array (Value : access Java_Object'Class) return PlayerGameNotificationHud_Access_Array_Access renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.Java_Unbox_PlayerGameNotificationHud_Access_Array;
   subtype PlayerGameNotificationHud_Access_Array_Access_Array is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access_Array;
   function "=" (Left, Right : PlayerGameNotificationHud_Access_Array_Access_Array) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   subtype PlayerGameNotificationHud_Access_Array_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PlayerGameNotificationHud_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   function Java_Box (Value : PlayerGameNotificationHud_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.Java_Box;
   function Java_Unbox_PlayerGameNotificationHud_Access_Array_Access_Array (Value : access Java_Object'Class) return PlayerGameNotificationHud_Access_Array_Access_Array_Access renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.Java_Unbox_PlayerGameNotificationHud_Access_Array_Access_Array;

   type PlayerGameNotificationHud is new GameNotificationHud and UpdateMyFontInterface with record
      gameTickTimeDelayHelper : GameTickTimeDelayHelper_Access;
      EMPTY_STRING : Unbounded_String;
      PlayerGameNotificationHud_Field_displayInfo : DisplayInfoSingleton_Access;
      timeDelayHelper : TimeDelayHelper_Access;
      circularIndexUtil : CircularIndexUtil_Access;
      gameNotification : GameNotification_Access;
      permanentGameNotification : GameNotification_Access;
      setAndRemoveProcessor : Processor_Access;
      nextUnremoveableProcessor : Processor_Access;
      processor : Processor_Access;
      PERMANENT_GAME_NOTIFICATION : Unbounded_String;
      lastString : Unbounded_String;
      string_Id : Unbounded_String;
      point : CustomGPoint_Access;
      width : Integer;
   end record;

   procedure Initialize (This : in out PlayerGameNotificationHud'Class; location : Integer; direction : Integer; bufferZone : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class);
   function Create (location : Integer; direction : Integer; bufferZone : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class) return PlayerGameNotificationHud_Access;
   procedure updateMeasurement (This : in out PlayerGameNotificationHud; graphics_Param : access Graphics_Package.Graphics'Class);
   function getPoint (This : in out PlayerGameNotificationHud; x : Integer; y : Integer) return GPoint_Access;
   procedure getPoint (This : in out PlayerGameNotificationHud; x : Integer; y : Integer);
   procedure add (This : in out PlayerGameNotificationHud; string_Id : Unbounded_String; seconds : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class; permanent : Boolean);
   procedure processTick (This : in out PlayerGameNotificationHud);
   procedure setAndRemove (This : in out PlayerGameNotificationHud);
   procedure setAndRemoveProcess (This : in out PlayerGameNotificationHud);
   procedure setNextUnremoveable (This : in out PlayerGameNotificationHud);
   procedure setNextUnremoveableProcess (This : in out PlayerGameNotificationHud);
   procedure clear (This : in out PlayerGameNotificationHud);
   procedure paint (This : in out PlayerGameNotificationHud; graphics_Param : access Graphics_Package.Graphics'Class);

end org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package;


