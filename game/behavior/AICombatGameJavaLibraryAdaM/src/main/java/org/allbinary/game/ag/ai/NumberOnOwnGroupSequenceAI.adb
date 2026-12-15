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
with org.allbinary.game.ag.ai.sequence.SequenceAI_Package; use org.allbinary.game.ag.ai.sequence.SequenceAI_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
with org.allbinary.game.layer.identification.GroupLayerManagerListener_Package; use org.allbinary.game.layer.identification.GroupLayerManagerListener_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.game.ag.ai.ArrayAI_Package;
with org.allbinary.ai.ArtificialIntelligence_Package;
with org.allbinary.game.ai.BasicAI_Package;
with org.allbinary.game.identification.GroupInterfaceCompositeInterface_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.layer.event.LayerManagerEventListener_Package;
with org.allbinary.game.ag.ai.sequence.SequenceAI_Package; pragma Elaborate (org.allbinary.game.ag.ai.sequence.SequenceAI_Package);
with org.allbinary.game.layer.identification.GroupLayerManagerListener_Package; pragma Elaborate (org.allbinary.game.layer.identification.GroupLayerManagerListener_Package);

package body org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI_Package is

   package GroupLayerManagerListener_Package renames Standard.org.allbinary.game.layer.identification.GroupLayerManagerListener_Package;
   procedure Initialize_Fields (This : in out NumberOnOwnGroupSequenceAI'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out NumberOnOwnGroupSequenceAI'Class; numberOnSameTeam : Integer_Array_Access; artificialIntelligenceInterface : ArtificialIntelligenceInterface_Access_Array_Access; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) is
      ownerLayerInterface : constant AllBinaryLayer_Access := AllBinaryLayer_Access (ownerLayerInterface_Param);
      gameInput : constant GameInput_Access := GameInput_Access (gameInput_Param);
   begin
        SequenceAI_Package.Initialize (This, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
        Initialize_Fields (This);
        This.numberOnSameTeam := numberOnSameTeam;
   end Initialize;

   function Create (numberOnSameTeam : Integer_Array_Access; artificialIntelligenceInterface : ArtificialIntelligenceInterface_Access_Array_Access; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return NumberOnOwnGroupSequenceAI_Access is
      This : constant NumberOnOwnGroupSequenceAI_Access := new NumberOnOwnGroupSequenceAI;
   begin
      NumberOnOwnGroupSequenceAI_Package.Initialize (This.all, numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface_Param, gameInput_Param);
      return This;
   end Create;

   --  throws Exception
   procedure processAI (This : in out NumberOnOwnGroupSequenceAI; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class) is
      allBinaryLayerManager : constant AllBinaryLayerManager_Access := AllBinaryLayerManager_Access (allBinaryLayerManager_Param);
      layerInterface : AllBinaryLayer_Access;
      index : Integer;
      size : Integer;
   begin
        layerInterface := NumberOnOwnGroupSequenceAI'Class (This).getOwnerLayerInterface;
        index := NumberOnOwnGroupSequenceAI'Class (This).getIndex;
        if (This.numberOnSameTeam'Length) > (index) then
            size := GroupLayerManagerListener_Package.getInstance.getGroupSizeFromInterface (layerInterface);
            if (Integer (This.numberOnSameTeam (index))) > (size) then
                NumberOnOwnGroupSequenceAI'Class (This).next;
            end if;
        end if;
        SequenceAI_Package.SequenceAI (This).processAI (allBinaryLayerManager);
   end processAI;

end org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAI_Package;


