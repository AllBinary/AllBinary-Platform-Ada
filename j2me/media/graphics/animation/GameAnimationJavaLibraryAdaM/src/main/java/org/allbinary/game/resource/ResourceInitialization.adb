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


with org.allbinary.init.Init_Package; use org.allbinary.init.Init_Package;
with org.allbinary.init.Init_Package; pragma Elaborate (org.allbinary.init.Init_Package);

package body org.allbinary.game.resource.ResourceInitialization_Package is

   procedure Initialize_Fields (This : in out ResourceInitialization'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out ResourceInitialization'Class) is
   begin
      Init_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return ResourceInitialization_Access is
      This : constant ResourceInitialization_Access := new ResourceInitialization;
   begin
      ResourceInitialization_Package.Initialize (This.all);
      return This;
   end Create;


end org.allbinary.game.resource.ResourceInitialization_Package;


