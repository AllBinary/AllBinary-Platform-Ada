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
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; use org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package; use org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package;
with org.allbinary.game.ag.ai.scroller.TerrainPatrolAI_Package; use org.allbinary.game.ag.ai.scroller.TerrainPatrolAI_Package;
with org.allbinary.math.Angle_Package;
with org.allbinary.ai.ArtificialIntelligence_Package;
with org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package;
with org.allbinary.game.ai.BasicAI_Package;
with org.allbinary.game.terrain.BasicTerrainInfo_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package;
with org.allbinary.game.terrain.TerrainEventListener_Package;
with org.allbinary.game.ag.ai.scroller.TerrainPatrolAI_Package;
with org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package; pragma Elaborate (org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package);
with org.allbinary.game.ag.ai.scroller.TerrainPatrolAI_Package; pragma Elaborate (org.allbinary.game.ag.ai.scroller.TerrainPatrolAI_Package);
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; pragma Elaborate (org.allbinary.logic.math.SmallIntegerSingletonFactory_Package);

package body org.allbinary.game.ag.ai.scroller.TerrainPatrolAIFactory_Package is

   package SmallIntegerSingletonFactory_Package renames Standard.org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
   procedure Initialize_Fields (This : in out TerrainPatrolAIFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out TerrainPatrolAIFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return TerrainPatrolAIFactory_Access is
      This : constant TerrainPatrolAIFactory_Access := new TerrainPatrolAIFactory;
   begin
      TerrainPatrolAIFactory_Package.Initialize (This.all);
      return This;
   end Create;


   --  throws Exception
   function getInstance (This : in out TerrainPatrolAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return ArtificialIntelligenceInterface_Access is
      hashtable : constant ABHashtable_Access := ABHashtable_Access (hashtable_Param);
      ownerLayerInterface : constant AllBinaryLayer_Access := AllBinaryLayer_Access (ownerLayerInterface_Param);
      gameInput : constant GameInput_Access := GameInput_Access (gameInput_Param);
   begin
        hashtable.put (Java_Box (BasePatrolAI_Package.MAX_DISTANCE), Java_Box (SmallIntegerSingletonFactory_Package.getInstance.getAt (220)));
        return ArtificialIntelligenceInterface_Access (TerrainPatrolAI_Package.Create (hashtable, ownerLayerInterface, gameInput));
   end getInstance;

   procedure getInstance (This : in out TerrainPatrolAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) is
      Java_Result : constant ArtificialIntelligenceInterface_Access := TerrainPatrolAIFactory'Class (This).getInstance (hashtable_Param => hashtable_Param, ownerLayerInterface_Param => ownerLayerInterface_Param, gameInput_Param => gameInput_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstance;

end org.allbinary.game.ag.ai.scroller.TerrainPatrolAIFactory_Package;


