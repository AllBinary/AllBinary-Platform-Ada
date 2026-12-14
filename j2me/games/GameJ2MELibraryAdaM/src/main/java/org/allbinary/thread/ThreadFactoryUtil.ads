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
limited with org.allbinary.thread.ThreadFactoryUtil_Package;
package org.allbinary.thread.ThreadFactoryUtil_Package_References is
   type ThreadFactoryUtil_Access is access all org.allbinary.thread.ThreadFactoryUtil_Package.ThreadFactoryUtil'Class;
   type ThreadFactoryUtil_Access_Array is array (Natural range <>) of ThreadFactoryUtil_Access;
   type ThreadFactoryUtil_Access_Array_Access is access all ThreadFactoryUtil_Access_Array;
   type ThreadFactoryUtil_Access_Array_Access_Array is array (Natural range <>) of ThreadFactoryUtil_Access_Array_Access;
   type ThreadFactoryUtil_Access_Array_Access_Array_Access is access all ThreadFactoryUtil_Access_Array_Access_Array;
   type ThreadFactoryUtil_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ThreadFactoryUtil_Access_Array_Access;
   end record;
   function Java_Box (Value : ThreadFactoryUtil_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ThreadFactoryUtil_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ThreadFactoryUtil_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ThreadFactoryUtil_Access_Array_Access is (if Value /= null and then Value.all in ThreadFactoryUtil_Access_Array_Object'Class then ThreadFactoryUtil_Access_Array_Object'Class (Value.all).Value else null);
   type ThreadFactoryUtil_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : ThreadFactoryUtil_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : ThreadFactoryUtil_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new ThreadFactoryUtil_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_ThreadFactoryUtil_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return ThreadFactoryUtil_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in ThreadFactoryUtil_Access_Array_Access_Array_Object'Class then ThreadFactoryUtil_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.thread.ThreadFactoryUtil_Package_References;

with org.allbinary.thread.ThreadFactoryUtil_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
limited with org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package;
with org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package_References;
limited with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with java.lang.Thread_Package; use java.lang.Thread_Package;
limited with org.allbinary.thread.ABRunnable_Package;
with org.allbinary.thread.ABRunnable_Package_References;
with java.lang.Runnable_Package; use java.lang.Runnable_Package;

package org.allbinary.thread.ThreadFactoryUtil_Package is

   package GameCanvasRunnableInterface_Package renames Standard.org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package;
   package LogUtil_Package renames Standard.org.allbinary.logic.communication.log.LogUtil_Package;
   package Thread_Package renames Standard.java.lang.Thread_Package;
   package Runnable_Package renames Standard.java.lang.Runnable_Package;
   package Reference_Types is
   subtype GameCanvasRunnableInterface_Access is org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package_References.GameCanvasRunnableInterface_Access;
   use type GameCanvasRunnableInterface_Access;
   subtype GameCanvasRunnableInterface_Access_Array is org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package_References.GameCanvasRunnableInterface_Access_Array;
   use type GameCanvasRunnableInterface_Access_Array;
   subtype GameCanvasRunnableInterface_Access_Array_Access is org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package_References.GameCanvasRunnableInterface_Access_Array_Access;
   use type GameCanvasRunnableInterface_Access_Array_Access;
   subtype GameCanvasRunnableInterface_Access_Array_Access_Array is org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package_References.GameCanvasRunnableInterface_Access_Array_Access_Array;
   use type GameCanvasRunnableInterface_Access_Array_Access_Array;
   subtype GameCanvasRunnableInterface_Access_Array_Access_Array_Access is org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package_References.GameCanvasRunnableInterface_Access_Array_Access_Array_Access;
   use type GameCanvasRunnableInterface_Access_Array_Access_Array_Access;
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   use type LogUtil_Access;
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   use type LogUtil_Access_Array;
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   use type LogUtil_Access_Array_Access;
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   use type LogUtil_Access_Array_Access_Array;
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   use type LogUtil_Access_Array_Access_Array_Access;
   subtype ABRunnable_Access is org.allbinary.thread.ABRunnable_Package_References.ABRunnable_Access;
   use type ABRunnable_Access;
   subtype ABRunnable_Access_Array is org.allbinary.thread.ABRunnable_Package_References.ABRunnable_Access_Array;
   use type ABRunnable_Access_Array;
   subtype ABRunnable_Access_Array_Access is org.allbinary.thread.ABRunnable_Package_References.ABRunnable_Access_Array_Access;
   use type ABRunnable_Access_Array_Access;
   subtype ABRunnable_Access_Array_Access_Array is org.allbinary.thread.ABRunnable_Package_References.ABRunnable_Access_Array_Access_Array;
   use type ABRunnable_Access_Array_Access_Array;
   subtype ABRunnable_Access_Array_Access_Array_Access is org.allbinary.thread.ABRunnable_Package_References.ABRunnable_Access_Array_Access_Array_Access;
   use type ABRunnable_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype ThreadFactoryUtil_Access is org.allbinary.thread.ThreadFactoryUtil_Package_References.ThreadFactoryUtil_Access;
   function "=" (Left, Right : ThreadFactoryUtil_Access) return Boolean renames org.allbinary.thread.ThreadFactoryUtil_Package_References."=";
   subtype ThreadFactoryUtil_Access_Array is org.allbinary.thread.ThreadFactoryUtil_Package_References.ThreadFactoryUtil_Access_Array;
   function "=" (Left, Right : ThreadFactoryUtil_Access_Array) return Boolean renames org.allbinary.thread.ThreadFactoryUtil_Package_References."=";
   subtype ThreadFactoryUtil_Access_Array_Access is org.allbinary.thread.ThreadFactoryUtil_Package_References.ThreadFactoryUtil_Access_Array_Access;
   function "=" (Left, Right : ThreadFactoryUtil_Access_Array_Access) return Boolean renames org.allbinary.thread.ThreadFactoryUtil_Package_References."=";
   function Java_Box (Value : ThreadFactoryUtil_Access_Array_Access) return Java_Object_Access renames org.allbinary.thread.ThreadFactoryUtil_Package_References.Java_Box;
   function Java_Unbox_ThreadFactoryUtil_Access_Array (Value : access Java_Object'Class) return ThreadFactoryUtil_Access_Array_Access renames org.allbinary.thread.ThreadFactoryUtil_Package_References.Java_Unbox_ThreadFactoryUtil_Access_Array;
   subtype ThreadFactoryUtil_Access_Array_Access_Array is org.allbinary.thread.ThreadFactoryUtil_Package_References.ThreadFactoryUtil_Access_Array_Access_Array;
   function "=" (Left, Right : ThreadFactoryUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.thread.ThreadFactoryUtil_Package_References."=";
   subtype ThreadFactoryUtil_Access_Array_Access_Array_Access is org.allbinary.thread.ThreadFactoryUtil_Package_References.ThreadFactoryUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ThreadFactoryUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.thread.ThreadFactoryUtil_Package_References."=";
   function Java_Box (Value : ThreadFactoryUtil_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.thread.ThreadFactoryUtil_Package_References.Java_Box;
   function Java_Unbox_ThreadFactoryUtil_Access_Array_Access_Array (Value : access Java_Object'Class) return ThreadFactoryUtil_Access_Array_Access_Array_Access renames org.allbinary.thread.ThreadFactoryUtil_Package_References.Java_Unbox_ThreadFactoryUtil_Access_Array_Access_Array;

   type ThreadFactoryUtil is new Java_Object with record
      logUtil : LogUtil_Access;
   end record;
   instance : ThreadFactoryUtil_Access := null;

   procedure Initialize (This : in out ThreadFactoryUtil'Class);
   function Create return ThreadFactoryUtil_Access;
   function getInstance return ThreadFactoryUtil_Access;
   function getInstanceGameCanvasRunnable (This : in out ThreadFactoryUtil; runnable_Param : access GameCanvasRunnableInterface_Package.GameCanvasRunnableInterface'Class) return Thread_Access;
   procedure getInstanceGameCanvasRunnable (This : in out ThreadFactoryUtil; runnable_Param : access GameCanvasRunnableInterface_Package.GameCanvasRunnableInterface'Class);
   function getInstanceForRunnable (This : in out ThreadFactoryUtil; runnable_Param : access ABRunnable_Package.ABRunnable'Class) return Thread_Access;
   procedure getInstanceForRunnable (This : in out ThreadFactoryUtil; runnable_Param : access ABRunnable_Package.ABRunnable'Class);
   function getInstanceType (This : in out ThreadFactoryUtil; runnable_Param : access Runnable_Package.Runnable'Class; type_Id : Integer) return Thread_Access;
   procedure getInstanceType (This : in out ThreadFactoryUtil; runnable_Param : access Runnable_Package.Runnable'Class; type_Id : Integer);
   procedure start (This : in out ThreadFactoryUtil; thread_Param : access Thread_Package.Thread'Class);

end org.allbinary.thread.ThreadFactoryUtil_Package;


