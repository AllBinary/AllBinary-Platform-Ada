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


with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.game.score.HighScores_Package; use org.allbinary.game.score.HighScores_Package;
with org.allbinary.game.score.HighScores_Package_References;
with org.allbinary.game.score.HighScores_Package;
with org.allbinary.game.score.HighScores_Package; pragma Elaborate (org.allbinary.game.score.HighScores_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory_Package is

   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype HighScores_Access is org.allbinary.game.score.HighScores_Package_References.HighScores_Access;
   function "=" (Left, Right : HighScores_Access) return Boolean renames org.allbinary.game.score.HighScores_Package_References."=";
   subtype HighScores_Access_Array is org.allbinary.game.score.HighScores_Package_References.HighScores_Access_Array;
   function "=" (Left, Right : HighScores_Access_Array) return Boolean renames org.allbinary.game.score.HighScores_Package_References."=";
   subtype HighScores_Access_Array_Access is org.allbinary.game.score.HighScores_Package_References.HighScores_Access_Array_Access;
   function "=" (Left, Right : HighScores_Access_Array_Access) return Boolean renames org.allbinary.game.score.HighScores_Package_References."=";
   subtype HighScores_Access_Array_Access_Array is org.allbinary.game.score.HighScores_Package_References.HighScores_Access_Array_Access_Array;
   function "=" (Left, Right : HighScores_Access_Array_Access_Array) return Boolean renames org.allbinary.game.score.HighScores_Package_References."=";
   subtype HighScores_Access_Array_Access_Array_Access is org.allbinary.game.score.HighScores_Package_References.HighScores_Access_Array_Access_Array_Access;
   function "=" (Left, Right : HighScores_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.score.HighScores_Package_References."=";
   procedure Initialize_Fields (This : in out RemoteErrorHighScoresSingletonFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out RemoteErrorHighScoresSingletonFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return RemoteErrorHighScoresSingletonFactory_Access is
      This : constant RemoteErrorHighScoresSingletonFactory_Access := new RemoteErrorHighScoresSingletonFactory;
   begin
      RemoteErrorHighScoresSingletonFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return HighScores_Access is
   begin
        return RemoteErrorHighScoresSingletonFactory_Package.SINGLETON;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory_Package");
   SINGLETON := HighScores_Package.Create (CommonStrings_Package.getInstance.LOADING, To_Unbounded_String ("Remote High Scores Did Not Load"), CommonStrings_Package.getInstance.PERIODS);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory_Package;


