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
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package;
with org.allbinary.graphics.IdentifierInterface_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.layer.event.LayerManagerEventHandler_Package;
with org.allbinary.layer.LayerManagerLoggingBase_Package;

package body org.allbinary.ai.ArtificialIntelligence_Package is

   procedure Initialize_Fields (This : in out ArtificialIntelligence'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return ArtificialIntelligence_Access is
   begin
        return ArtificialIntelligence_Package.instance;
   end getInstance;

   procedure Initialize (This : in out ArtificialIntelligence'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return ArtificialIntelligence_Access is
      This : constant ArtificialIntelligence_Access := new ArtificialIntelligence;
   begin
      ArtificialIntelligence_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure processAI (This : in out ArtificialIntelligence; layerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class) is
      layerManager : constant AllBinaryLayerManager_Access := AllBinaryLayerManager_Access (layerManager_Param);
   begin
        null;
   end processAI;

   function getId (This : in out ArtificialIntelligence) return Integer is
   begin
        return 1;
   end getId;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.ai.ArtificialIntelligence_Package");
   
   instance := ArtificialIntelligence_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.ai.ArtificialIntelligence_Package", Java_Static_Initializer_Error);

end org.allbinary.ai.ArtificialIntelligence_Package;


