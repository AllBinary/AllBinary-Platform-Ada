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
limited with org.allbinary.game.score.displayable.HighScoreRunnable_Package;
package org.allbinary.game.score.displayable.HighScoreRunnable_Package_References is
   type HighScoreRunnable_Access is access all org.allbinary.game.score.displayable.HighScoreRunnable_Package.HighScoreRunnable'Class;
   type HighScoreRunnable_Access_Array is array (Natural range <>) of HighScoreRunnable_Access;
   type HighScoreRunnable_Access_Array_Access is access all HighScoreRunnable_Access_Array;
   type HighScoreRunnable_Access_Array_Access_Array is array (Natural range <>) of HighScoreRunnable_Access_Array_Access;
   type HighScoreRunnable_Access_Array_Access_Array_Access is access all HighScoreRunnable_Access_Array_Access_Array;
   type HighScoreRunnable_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : HighScoreRunnable_Access_Array_Access;
   end record;
   function Java_Box (Value : HighScoreRunnable_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new HighScoreRunnable_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_HighScoreRunnable_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return HighScoreRunnable_Access_Array_Access is (if Value /= null and then Value.all in HighScoreRunnable_Access_Array_Object'Class then HighScoreRunnable_Access_Array_Object'Class (Value.all).Value else null);
   type HighScoreRunnable_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : HighScoreRunnable_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : HighScoreRunnable_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new HighScoreRunnable_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_HighScoreRunnable_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return HighScoreRunnable_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in HighScoreRunnable_Access_Array_Access_Array_Object'Class then HighScoreRunnable_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.score.displayable.HighScoreRunnable_Package_References;

with org.allbinary.game.score.displayable.HighScoreRunnable_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.thread.ARunnable_Package; use org.allbinary.thread.ARunnable_Package;
limited with org.allbinary.game.score.displayable.HighScoresCanvas_Package;
with org.allbinary.game.score.displayable.HighScoresCanvas_Package_References;

package org.allbinary.game.score.displayable.HighScoreRunnable_Package is

   package ARunnable_Package renames Standard.org.allbinary.thread.ARunnable_Package;
   package Reference_Types is
   subtype HighScoresCanvas_Access is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access;
   use type HighScoresCanvas_Access;
   subtype HighScoresCanvas_Access_Array is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access_Array;
   use type HighScoresCanvas_Access_Array;
   subtype HighScoresCanvas_Access_Array_Access is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access_Array_Access;
   use type HighScoresCanvas_Access_Array_Access;
   subtype HighScoresCanvas_Access_Array_Access_Array is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access_Array_Access_Array;
   use type HighScoresCanvas_Access_Array_Access_Array;
   subtype HighScoresCanvas_Access_Array_Access_Array_Access is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access_Array_Access_Array_Access;
   use type HighScoresCanvas_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype HighScoreRunnable_Access is org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.HighScoreRunnable_Access;
   function "=" (Left, Right : HighScoreRunnable_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References."=";
   subtype HighScoreRunnable_Access_Array is org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.HighScoreRunnable_Access_Array;
   function "=" (Left, Right : HighScoreRunnable_Access_Array) return Boolean renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References."=";
   subtype HighScoreRunnable_Access_Array_Access is org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.HighScoreRunnable_Access_Array_Access;
   function "=" (Left, Right : HighScoreRunnable_Access_Array_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References."=";
   function Java_Box (Value : HighScoreRunnable_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.Java_Box;
   function Java_Unbox_HighScoreRunnable_Access_Array (Value : access Java_Object'Class) return HighScoreRunnable_Access_Array_Access renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.Java_Unbox_HighScoreRunnable_Access_Array;
   subtype HighScoreRunnable_Access_Array_Access_Array is org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.HighScoreRunnable_Access_Array_Access_Array;
   function "=" (Left, Right : HighScoreRunnable_Access_Array_Access_Array) return Boolean renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References."=";
   subtype HighScoreRunnable_Access_Array_Access_Array_Access is org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.HighScoreRunnable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : HighScoreRunnable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References."=";
   function Java_Box (Value : HighScoreRunnable_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.Java_Box;
   function Java_Unbox_HighScoreRunnable_Access_Array_Access_Array (Value : access Java_Object'Class) return HighScoreRunnable_Access_Array_Access_Array_Access renames org.allbinary.game.score.displayable.HighScoreRunnable_Package_References.Java_Unbox_HighScoreRunnable_Access_Array_Access_Array;

   type HighScoreRunnable is new ARunnable with record
      highScoresCanvas : HighScoresCanvas_Access;
   end record;

   procedure Initialize (This : in out HighScoreRunnable'Class; highScoresCanvas_Param : access HighScoresCanvas_Package.HighScoresCanvas'Class);
   function Create (highScoresCanvas_Param : access HighScoresCanvas_Package.HighScoresCanvas'Class) return HighScoreRunnable_Access;
   procedure run (This : in out HighScoreRunnable);

end org.allbinary.game.score.displayable.HighScoreRunnable_Package;


