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


with org.allbinary.game.init.BaseGameInitialization_Package; use org.allbinary.game.init.BaseGameInitialization_Package;
with org.allbinary.game.init.GameInitializationInterface_Package; use org.allbinary.game.init.GameInitializationInterface_Package;
with org.allbinary.game.init.GameInitializationInterface_Package_References;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.game.init.BaseGameInitialization_Package;
with javax.microedition.lcdui.CommandListener_Package;
with org.allbinary.game.init.GameInitializationInterface_Package;
with org.allbinary.init.Init_Package;
with org.allbinary.game.resource.ResourceInitialization_Package;
with org.allbinary.game.init.BaseGameInitialization_Package; pragma Elaborate (org.allbinary.game.init.BaseGameInitialization_Package);

package body org.allbinary.game.init.BasicBuildGameInitializerFactory_Package is

   subtype GameInitializationInterface_Access is org.allbinary.game.init.GameInitializationInterface_Package_References.GameInitializationInterface_Access;
   function "=" (Left, Right : GameInitializationInterface_Access) return Boolean renames org.allbinary.game.init.GameInitializationInterface_Package_References."=";
   subtype GameInitializationInterface_Access_Array is org.allbinary.game.init.GameInitializationInterface_Package_References.GameInitializationInterface_Access_Array;
   function "=" (Left, Right : GameInitializationInterface_Access_Array) return Boolean renames org.allbinary.game.init.GameInitializationInterface_Package_References."=";
   subtype GameInitializationInterface_Access_Array_Access is org.allbinary.game.init.GameInitializationInterface_Package_References.GameInitializationInterface_Access_Array_Access;
   function "=" (Left, Right : GameInitializationInterface_Access_Array_Access) return Boolean renames org.allbinary.game.init.GameInitializationInterface_Package_References."=";
   subtype GameInitializationInterface_Access_Array_Access_Array is org.allbinary.game.init.GameInitializationInterface_Package_References.GameInitializationInterface_Access_Array_Access_Array;
   function "=" (Left, Right : GameInitializationInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.game.init.GameInitializationInterface_Package_References."=";
   subtype GameInitializationInterface_Access_Array_Access_Array_Access is org.allbinary.game.init.GameInitializationInterface_Package_References.GameInitializationInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GameInitializationInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.init.GameInitializationInterface_Package_References."=";
   procedure Initialize_Fields (This : in out BasicBuildGameInitializerFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out BasicBuildGameInitializerFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return BasicBuildGameInitializerFactory_Access is
      This : constant BasicBuildGameInitializerFactory_Access := new BasicBuildGameInitializerFactory;
   begin
      BasicBuildGameInitializerFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance (This : in out BasicBuildGameInitializerFactory) return GameInitializationInterface_Access is
   begin
        return GameInitializationInterface_Access (BaseGameInitialization_Package.NULL_BASE_GAME_INITIALIZATION);
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.init.BasicBuildGameInitializerFactory_Package");
   NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY := BasicBuildGameInitializerFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.init.BasicBuildGameInitializerFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.init.BasicBuildGameInitializerFactory_Package;


