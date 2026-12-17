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
with org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package; use org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.ai.ArtificialIntelligence_Package;
with org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package;
with org.allbinary.game.ai.BasicAI_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.direction.Direction_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package;
with org.allbinary.game.tracking.TrackingEvent_Package;
with org.allbinary.game.tracking.TrackingEventListenerInterface_Package;
with org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package; pragma Elaborate (org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package);
with org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package; pragma Elaborate (org.allbinary.game.ag.ai.scroller.PacePatrolAI_Package);
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; pragma Elaborate (org.allbinary.logic.math.SmallIntegerSingletonFactory_Package);

package body org.allbinary.game.ag.ai.scroller.PacePatrolAIFactory_Package is

   package SmallIntegerSingletonFactory_Package renames Standard.org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
   procedure Initialize_Fields (This : in out PacePatrolAIFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out PacePatrolAIFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return PacePatrolAIFactory_Access is
      This : constant PacePatrolAIFactory_Access := new PacePatrolAIFactory;
   begin
      PacePatrolAIFactory_Package.Initialize (This.all);
      return This;
   end Create;


   --  throws Exception
   function getInstance (This : in out PacePatrolAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return ArtificialIntelligenceInterface_Access is
      hashtable : constant ABHashtable_Access := ABHashtable_Access (hashtable_Param);
      ownerLayerInterface : constant AllBinaryLayer_Access := AllBinaryLayer_Access (ownerLayerInterface_Param);
      gameInput : constant GameInput_Access := GameInput_Access (gameInput_Param);
   begin
        hashtable.put (Java_Box (BasePatrolAI_Package.MAX_DISTANCE), Java_Box (SmallIntegerSingletonFactory_Package.getInstance.getAt (220)));
        return ArtificialIntelligenceInterface_Access (PacePatrolAI_Package.Create (hashtable, ownerLayerInterface, gameInput));
   end getInstance;

   procedure getInstance (This : in out PacePatrolAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) is
      Java_Result : constant ArtificialIntelligenceInterface_Access := PacePatrolAIFactory'Class (This).getInstance (hashtable_Param => hashtable_Param, ownerLayerInterface_Param => ownerLayerInterface_Param, gameInput_Param => gameInput_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstance;

end org.allbinary.game.ag.ai.scroller.PacePatrolAIFactory_Package;


