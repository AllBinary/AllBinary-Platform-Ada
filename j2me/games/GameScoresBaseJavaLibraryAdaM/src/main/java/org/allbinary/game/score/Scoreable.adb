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


with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; use org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; pragma Elaborate (org.allbinary.logic.math.SmallIntegerSingletonFactory_Package);

package body org.allbinary.game.score.Scoreable_Package is

   package SmallIntegerSingletonFactory_Package renames Standard.org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
   procedure Initialize_Fields (This : in out Scoreable'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out Scoreable'Class; points : Integer) is
   begin
      Initialize_Fields (This);
        This.points := points;
   end Initialize;

   function Create (points : Integer) return Scoreable_Access is
      This : constant Scoreable_Access := new Scoreable;
   begin
      Scoreable_Package.Initialize (This.all, points);
      return This;
   end Create;

   procedure addPoints (This : in out Scoreable; points : Integer) is
   begin
        This.points := (This.points) + (points);
   end addPoints;

   procedure removePoints (This : in out Scoreable; points : Integer) is
   begin
        This.points := (This.points) - (points);
   end removePoints;

   procedure setPoints (This : in out Scoreable; points : Integer) is
   begin
        This.points := points;
   end setPoints;

   function getPoints (This : in out Scoreable) return Integer is
   begin
        return This.points;
   end getPoints;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.score.Scoreable_Package");
   ID := SmallIntegerSingletonFactory_Package.getInstance.getAt (3);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.score.Scoreable_Package", Java_Static_Initializer_Error);

end org.allbinary.game.score.Scoreable_Package;


