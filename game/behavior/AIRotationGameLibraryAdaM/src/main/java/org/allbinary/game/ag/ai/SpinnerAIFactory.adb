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
with org.allbinary.ai.ArtificialIntelligenceInterface_Package; use org.allbinary.ai.ArtificialIntelligenceInterface_Package;
with org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface_Package; use org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.game.ag.ai.SpinnerAI_Package; use org.allbinary.game.ag.ai.SpinnerAI_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.ai.ArtificialIntelligence_Package;
with org.allbinary.game.ai.BasicAI_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.game.ag.ai.SpinnerAI_Package;
with javax.microedition.lcdui.Canvas_Package; pragma Elaborate (javax.microedition.lcdui.Canvas_Package);
with org.allbinary.game.ag.ai.SpinnerAI_Package; pragma Elaborate (org.allbinary.game.ag.ai.SpinnerAI_Package);

package body org.allbinary.game.ag.ai.SpinnerAIFactory_Package is

   package Canvas_Package renames Standard.javax.microedition.lcdui.Canvas_Package;
   procedure Initialize_Fields (This : in out SpinnerAIFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out SpinnerAIFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return SpinnerAIFactory_Access is
      This : constant SpinnerAIFactory_Access := new SpinnerAIFactory;
   begin
      SpinnerAIFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance (This : in out SpinnerAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return ArtificialIntelligenceInterface_Access is
      hashtable : constant ABHashtable_Access := ABHashtable_Access (hashtable_Param);
      ownerLayerInterface : constant AllBinaryLayer_Access := AllBinaryLayer_Access (ownerLayerInterface_Param);
      gameInput : constant GameInput_Access := GameInput_Access (gameInput_Param);
      direction : Integer_Array_Access;
   begin
        direction := new Integer_Array'(0 => Canvas_Package.LEFT);
        return ArtificialIntelligenceInterface_Access (SpinnerAI_Package.Create (direction, ownerLayerInterface, gameInput));
   end getInstance;

   procedure getInstance (This : in out SpinnerAIFactory; hashtable_Param : access ABHashtable_Package.ABHashtable'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) is
      Java_Result : constant ArtificialIntelligenceInterface_Access := SpinnerAIFactory'Class (This).getInstance (hashtable_Param => hashtable_Param, ownerLayerInterface_Param => ownerLayerInterface_Param, gameInput_Param => gameInput_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstance;

end org.allbinary.game.ag.ai.SpinnerAIFactory_Package;


