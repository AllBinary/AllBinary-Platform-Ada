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


with javax.microedition.lcdui.Canvas_Package; use javax.microedition.lcdui.Canvas_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
with org.allbinary.game.rand.MyRandomFactory_Package; use org.allbinary.game.rand.MyRandomFactory_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.ai.ArtificialIntelligence_Package;
with org.allbinary.game.ai.BasicAI_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with javax.microedition.lcdui.Canvas_Package; pragma Elaborate (javax.microedition.lcdui.Canvas_Package);
with org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package; pragma Elaborate (org.allbinary.game.ag.ai.scroller.BasePatrolAI_Package);
with org.allbinary.game.rand.MyRandomFactory_Package; pragma Elaborate (org.allbinary.game.rand.MyRandomFactory_Package);

package body org.allbinary.game.ag.ai.scroller.RandomPatrolAI_Package is

   package Canvas_Package renames Standard.javax.microedition.lcdui.Canvas_Package;
   package MyRandomFactory_Package renames Standard.org.allbinary.game.rand.MyRandomFactory_Package;
   procedure Initialize_Fields (This : in out RandomPatrolAI'Class) is
   begin
      null;
      This.changedDirection := True;
   end Initialize_Fields;


   procedure Initialize (This : in out RandomPatrolAI'Class; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) is
      hashtable : constant ABHashtable_Access := ABHashtable_Access (hashtable_Param);
      ownerLayerInterface : constant AllBinaryLayer_Access := AllBinaryLayer_Access (ownerLayerInterface_Param);
      gameInput : constant GameInput_Access := GameInput_Access (gameInput_Param);
   begin
        BasePatrolAI_Package.Initialize (This, hashtable, ownerLayerInterface, gameInput);
        Initialize_Fields (This);
        RandomPatrolAI'Class (This).updateRandomDistance;
   end Initialize;

   function Create (hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return RandomPatrolAI_Access is
      This : constant RandomPatrolAI_Access := new RandomPatrolAI;
   begin
      RandomPatrolAI_Package.Initialize (This.all, hashtable_Param, ownerLayerInterface_Param, gameInput_Param);
      return This;
   end Create;

   procedure updateRandomDistance (This : in out RandomPatrolAI) is
   begin
        This.currentDistance := MyRandomFactory_Package.getInstance.getAbsoluteNextInt (Integer (This.maxDistance));
   end updateRandomDistance;

   --  throws Exception
   procedure processAI (This : in out RandomPatrolAI; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class) is
      allBinaryLayerManager : constant AllBinaryLayerManager_Access := AllBinaryLayerManager_Access (allBinaryLayerManager_Param);
   begin
        BasePatrolAI_Package.BasePatrolAI (This).update;
        BasePatrolAI_Package.BasePatrolAI (This).processKeyAI (This.keyDirection);
        if This.changedDirection then
            BasePatrolAI_Package.BasePatrolAI (This).processKeyAI (Canvas_Package.KEY_NUM1);
            RandomPatrolAI'Class (This).updateRandomDistance;
            This.changedDirection := False;
        end if;
   end processAI;

   procedure nextDirection (This : in out RandomPatrolAI) is
   begin
        BasePatrolAI_Package.BasePatrolAI (This).nextDirection;
        This.changedDirection := True;
   end nextDirection;

end org.allbinary.game.ag.ai.scroller.RandomPatrolAI_Package;


