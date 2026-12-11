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


with org.allbinary.graphics.GPoint_Package;
with org.allbinary.view.ViewPositionBase_Package;
with org.allbinary.view.CenterStaticViewPositionFactory_Package; pragma Elaborate (org.allbinary.view.CenterStaticViewPositionFactory_Package);

package body org.allbinary.view.CenterViewPositionFactory_Package is

   procedure Initialize_Fields (This : in out CenterViewPositionFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out CenterViewPositionFactory'Class) is
   begin
      CenterStaticViewPositionFactory_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return CenterViewPositionFactory_Access is
      This : constant CenterViewPositionFactory_Access := new CenterViewPositionFactory;
   begin
      CenterViewPositionFactory_Package.Initialize (This.all);
      return This;
   end Create;


end org.allbinary.view.CenterViewPositionFactory_Package;


