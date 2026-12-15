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


with org.allbinary.ai.ArtificialIntelligenceInterface_Package; use org.allbinary.ai.ArtificialIntelligenceInterface_Package;
with org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface_Package; use org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.game.ag.ai.NullAI_Package; use org.allbinary.game.ag.ai.NullAI_Package;
with org.allbinary.game.ag.ai.NullAI_Package_References;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.ai.ArtificialIntelligence_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.game.ag.ai.NullAI_Package;
with org.allbinary.game.ag.ai.NullAI_Package; pragma Elaborate (org.allbinary.game.ag.ai.NullAI_Package);

package body org.allbinary.game.ag.ai.NullAIFactory_Package is

   subtype NullAI_Access is org.allbinary.game.ag.ai.NullAI_Package_References.NullAI_Access;
   function "=" (Left, Right : NullAI_Access) return Boolean renames org.allbinary.game.ag.ai.NullAI_Package_References."=";
   subtype NullAI_Access_Array is org.allbinary.game.ag.ai.NullAI_Package_References.NullAI_Access_Array;
   function "=" (Left, Right : NullAI_Access_Array) return Boolean renames org.allbinary.game.ag.ai.NullAI_Package_References."=";
   subtype NullAI_Access_Array_Access is org.allbinary.game.ag.ai.NullAI_Package_References.NullAI_Access_Array_Access;
   function "=" (Left, Right : NullAI_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.NullAI_Package_References."=";
   subtype NullAI_Access_Array_Access_Array is org.allbinary.game.ag.ai.NullAI_Package_References.NullAI_Access_Array_Access_Array;
   function "=" (Left, Right : NullAI_Access_Array_Access_Array) return Boolean renames org.allbinary.game.ag.ai.NullAI_Package_References."=";
   subtype NullAI_Access_Array_Access_Array_Access is org.allbinary.game.ag.ai.NullAI_Package_References.NullAI_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NullAI_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.ag.ai.NullAI_Package_References."=";
   procedure Initialize_Fields (This : in out NullAIFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullAIFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullAIFactory_Access is
      This : constant NullAIFactory_Access := new NullAIFactory;
   begin
      NullAIFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance (This : in out NullAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return ArtificialIntelligenceInterface_Access is
      hashtable : constant ABHashtable_Access := ABHashtable_Access (hashtable_Param);
      ownerLayerInterface : constant AllBinaryLayer_Access := AllBinaryLayer_Access (ownerLayerInterface_Param);
      gameInput : constant GameInput_Access := GameInput_Access (gameInput_Param);
   begin
        return ArtificialIntelligenceInterface_Access (NullAIFactory_Package.NULL_AI);
   end getInstance;

   function getInstance return ArtificialIntelligenceInterface_Access is
   begin
        return ArtificialIntelligenceInterface_Access (NullAIFactory_Package.NULL_AI);
   end getInstance;

   procedure getInstance (This : in out NullAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) is
      Java_Result : constant ArtificialIntelligenceInterface_Access := NullAIFactory'Class (This).getInstance (hashtable_Param => hashtable_Param, ownerLayerInterface_Param => ownerLayerInterface_Param, gameInput_Param => gameInput_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.ag.ai.NullAIFactory_Package");
   NULL_AI := NullAI_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.ag.ai.NullAIFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.ag.ai.NullAIFactory_Package;


