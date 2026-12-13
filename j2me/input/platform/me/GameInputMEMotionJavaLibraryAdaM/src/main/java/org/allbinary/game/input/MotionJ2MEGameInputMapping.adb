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


with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package; use org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with org.allbinary.game.input.MotionJ2MEDefaultGameInputMapping_Package; use org.allbinary.game.input.MotionJ2MEDefaultGameInputMapping_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package;
with org.allbinary.game.input.MotionJ2MEDefaultGameInputMapping_Package;
with org.allbinary.game.input.mapping.PersistentInputMapping_Package;
with org.allbinary.game.input.J2MEGameInputMapping_Package; pragma Elaborate (org.allbinary.game.input.J2MEGameInputMapping_Package);
with org.allbinary.game.input.MotionJ2MEDefaultGameInputMapping_Package; pragma Elaborate (org.allbinary.game.input.MotionJ2MEDefaultGameInputMapping_Package);

package body org.allbinary.game.input.MotionJ2MEGameInputMapping_Package is

   procedure Initialize_Fields (This : in out MotionJ2MEGameInputMapping'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out MotionJ2MEGameInputMapping'Class) is
   begin
      J2MEGameInputMapping_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return MotionJ2MEGameInputMapping_Access is
      This : constant MotionJ2MEGameInputMapping_Access := new MotionJ2MEGameInputMapping;
   begin
      MotionJ2MEGameInputMapping_Package.Initialize (This.all);
      return This;
   end Create;


   function getDefault (This : in out MotionJ2MEGameInputMapping) return InputToGameKeyMapping_Access is
   begin
        return MotionJ2MEDefaultGameInputMapping_Package.Create.getInputMapping;
   end getDefault;

end org.allbinary.game.input.MotionJ2MEGameInputMapping_Package;


