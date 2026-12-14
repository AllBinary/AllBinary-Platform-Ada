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


with org.allbinary.layer.LayerManager_Package; use org.allbinary.layer.LayerManager_Package;
with org.allbinary.layer.LayerManagerNoDebug_Package; use org.allbinary.layer.LayerManagerNoDebug_Package;
with org.allbinary.layer.LayerManagerLoggingBase_Package;
with org.allbinary.layer.LayerManager_Package; pragma Elaborate (org.allbinary.layer.LayerManager_Package);
with org.allbinary.layer.LayerManagerNoDebug_Package; pragma Elaborate (org.allbinary.layer.LayerManagerNoDebug_Package);

package body org.allbinary.game.tick.TickableLayerManager_Package is

   package LayerManagerNoDebug_Package renames Standard.org.allbinary.layer.LayerManagerNoDebug_Package;
   procedure Initialize_Fields (This : in out TickableLayerManager'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out TickableLayerManager'Class) is
   begin
        LayerManager_Package.Initialize (This, LayerManagerNoDebug_Package.getInstance);
   end Initialize;

   function Create return TickableLayerManager_Access is
      This : constant TickableLayerManager_Access := new TickableLayerManager;
   begin
      TickableLayerManager_Package.Initialize (This.all);
      return This;
   end Create;

end org.allbinary.game.tick.TickableLayerManager_Package;


