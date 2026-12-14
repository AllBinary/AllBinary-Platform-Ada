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
limited with org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package;
package org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References is
   type SaveHighScoreRunnable_Access is access all org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package.SaveHighScoreRunnable'Class;
   type SaveHighScoreRunnable_Access_Array is array (Natural range <>) of SaveHighScoreRunnable_Access;
   type SaveHighScoreRunnable_Access_Array_Access is access all SaveHighScoreRunnable_Access_Array;
   type SaveHighScoreRunnable_Access_Array_Access_Array is array (Natural range <>) of SaveHighScoreRunnable_Access_Array_Access;
   type SaveHighScoreRunnable_Access_Array_Access_Array_Access is access all SaveHighScoreRunnable_Access_Array_Access_Array;
   type SaveHighScoreRunnable_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SaveHighScoreRunnable_Access_Array_Access;
   end record;
   function Java_Box (Value : SaveHighScoreRunnable_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SaveHighScoreRunnable_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SaveHighScoreRunnable_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SaveHighScoreRunnable_Access_Array_Access is (if Value /= null and then Value.all in SaveHighScoreRunnable_Access_Array_Object'Class then SaveHighScoreRunnable_Access_Array_Object'Class (Value.all).Value else null);
   type SaveHighScoreRunnable_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : SaveHighScoreRunnable_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : SaveHighScoreRunnable_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new SaveHighScoreRunnable_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_SaveHighScoreRunnable_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return SaveHighScoreRunnable_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in SaveHighScoreRunnable_Access_Array_Access_Array_Object'Class then SaveHighScoreRunnable_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References;

with org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
limited with org.allbinary.game.score.displayable.HighScoreTextBox_Package;
with org.allbinary.game.score.displayable.HighScoreTextBox_Package_References;
limited with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References;
with java.lang.Runnable_Package; use java.lang.Runnable_Package;

package org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package is

   package HighScoreTextBox_Package renames Standard.org.allbinary.game.score.displayable.HighScoreTextBox_Package;
   package ProgressCanvas_Package renames Standard.org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;
   package Runnable_Package renames Standard.java.lang.Runnable_Package;
   package Reference_Types is
   subtype HighScoreTextBox_Access is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access;
   use type HighScoreTextBox_Access;
   subtype HighScoreTextBox_Access_Array is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access_Array;
   use type HighScoreTextBox_Access_Array;
   subtype HighScoreTextBox_Access_Array_Access is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access_Array_Access;
   use type HighScoreTextBox_Access_Array_Access;
   subtype HighScoreTextBox_Access_Array_Access_Array is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access_Array_Access_Array;
   use type HighScoreTextBox_Access_Array_Access_Array;
   subtype HighScoreTextBox_Access_Array_Access_Array_Access is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access_Array_Access_Array_Access;
   use type HighScoreTextBox_Access_Array_Access_Array_Access;
   subtype ProgressCanvas_Access is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access;
   use type ProgressCanvas_Access;
   subtype ProgressCanvas_Access_Array is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access_Array;
   use type ProgressCanvas_Access_Array;
   subtype ProgressCanvas_Access_Array_Access is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access_Array_Access;
   use type ProgressCanvas_Access_Array_Access;
   subtype ProgressCanvas_Access_Array_Access_Array is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access_Array_Access_Array;
   use type ProgressCanvas_Access_Array_Access_Array;
   subtype ProgressCanvas_Access_Array_Access_Array_Access is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access_Array_Access_Array_Access;
   use type ProgressCanvas_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype SaveHighScoreRunnable_Access is org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.SaveHighScoreRunnable_Access;
   function "=" (Left, Right : SaveHighScoreRunnable_Access) return Boolean renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References."=";
   subtype SaveHighScoreRunnable_Access_Array is org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.SaveHighScoreRunnable_Access_Array;
   function "=" (Left, Right : SaveHighScoreRunnable_Access_Array) return Boolean renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References."=";
   subtype SaveHighScoreRunnable_Access_Array_Access is org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.SaveHighScoreRunnable_Access_Array_Access;
   function "=" (Left, Right : SaveHighScoreRunnable_Access_Array_Access) return Boolean renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References."=";
   function Java_Box (Value : SaveHighScoreRunnable_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.Java_Box;
   function Java_Unbox_SaveHighScoreRunnable_Access_Array (Value : access Java_Object'Class) return SaveHighScoreRunnable_Access_Array_Access renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.Java_Unbox_SaveHighScoreRunnable_Access_Array;
   subtype SaveHighScoreRunnable_Access_Array_Access_Array is org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.SaveHighScoreRunnable_Access_Array_Access_Array;
   function "=" (Left, Right : SaveHighScoreRunnable_Access_Array_Access_Array) return Boolean renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References."=";
   subtype SaveHighScoreRunnable_Access_Array_Access_Array_Access is org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.SaveHighScoreRunnable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SaveHighScoreRunnable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References."=";
   function Java_Box (Value : SaveHighScoreRunnable_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.Java_Box;
   function Java_Unbox_SaveHighScoreRunnable_Access_Array_Access_Array (Value : access Java_Object'Class) return SaveHighScoreRunnable_Access_Array_Access_Array_Access renames org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package_References.Java_Unbox_SaveHighScoreRunnable_Access_Array_Access_Array;

   type SaveHighScoreRunnable is new Java_Object and Runnable with record
      progressCanvas : ProgressCanvas_Access;
      isLast : Boolean;
      textBox : HighScoreTextBox_Access;
   end record;

   procedure Initialize (This : in out SaveHighScoreRunnable'Class; isLast : Boolean; textBox_Param : access HighScoreTextBox_Package.HighScoreTextBox'Class);
   function Create (isLast : Boolean; textBox_Param : access HighScoreTextBox_Package.HighScoreTextBox'Class) return SaveHighScoreRunnable_Access;
   procedure run (This : in out SaveHighScoreRunnable);

end org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package;


