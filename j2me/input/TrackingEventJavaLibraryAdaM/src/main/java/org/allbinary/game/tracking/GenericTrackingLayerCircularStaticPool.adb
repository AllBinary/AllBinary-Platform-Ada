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


with org.allbinary.layer.AllBinaryLayerCircularPool_Package; use org.allbinary.layer.AllBinaryLayerCircularPool_Package;
with org.allbinary.logic.util.cache.BaseCircularPool_Package;
with org.allbinary.layer.AllBinaryLayerCircularPool_Package; pragma Elaborate (org.allbinary.layer.AllBinaryLayerCircularPool_Package);

package body org.allbinary.game.tracking.GenericTrackingLayerCircularStaticPool_Package is

   procedure Initialize_Fields (This : in out GenericTrackingLayerCircularStaticPool'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out GenericTrackingLayerCircularStaticPool'Class) is
   begin
      AllBinaryLayerCircularPool_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return GenericTrackingLayerCircularStaticPool_Access is
      This : constant GenericTrackingLayerCircularStaticPool_Access := new GenericTrackingLayerCircularStaticPool;
   begin
      GenericTrackingLayerCircularStaticPool_Package.Initialize (This.all);
      return This;
   end Create;

   function getInstance return GenericTrackingLayerCircularStaticPool_Access is
   begin
        return GenericTrackingLayerCircularStaticPool_Package.SINGLETON;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.tracking.GenericTrackingLayerCircularStaticPool_Package");
   SINGLETON := GenericTrackingLayerCircularStaticPool_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.tracking.GenericTrackingLayerCircularStaticPool_Package", Java_Static_Initializer_Error);

end org.allbinary.game.tracking.GenericTrackingLayerCircularStaticPool_Package;


