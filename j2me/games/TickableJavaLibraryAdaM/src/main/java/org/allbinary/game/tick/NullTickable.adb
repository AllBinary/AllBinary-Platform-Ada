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


with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.layer.NamedInterface_Package;

package body org.allbinary.game.tick.NullTickable_Package is

   procedure Initialize_Fields (This : in out NullTickable'Class) is
   begin
      null;
      This.NAME := To_Unbounded_String ("NulLTickable");
   end Initialize_Fields;

   procedure Initialize (This : in out NullTickable'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullTickable_Access is
      This : constant NullTickable_Access := new NullTickable;
   begin
      NullTickable_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return NullTickable_Access is
   begin
        return NullTickable_Package.SINGLETON;
   end getInstance;

   --  throws Exception
   procedure processTick (This : in out NullTickable; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class) is
      allBinaryLayerManager : constant AllBinaryLayerManager_Access := AllBinaryLayerManager_Access (allBinaryLayerManager_Param);
   begin
        null;
   end processTick;

   function getName (This : in out NullTickable) return Unbounded_String is
   begin
        return This.NAME;
   end getName;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.tick.NullTickable_Package");
   SINGLETON := NullTickable_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.tick.NullTickable_Package", Java_Static_Initializer_Error);

end org.allbinary.game.tick.NullTickable_Package;


