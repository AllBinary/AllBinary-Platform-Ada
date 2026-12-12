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


with org.allbinary.game.configuration.persistance.GamePersistanceStrings_Package; use org.allbinary.game.configuration.persistance.GamePersistanceStrings_Package;
with org.allbinary.game.input.mapping.PersistentInputMapping_Package; use org.allbinary.game.input.mapping.PersistentInputMapping_Package;
with org.allbinary.input.motion.button.BasicTouchInputFactory_Package; use org.allbinary.input.motion.button.BasicTouchInputFactory_Package;
with org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package; use org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package;
with org.allbinary.input.motion.gesture.TrackballMotionGestureFactory_Package; use org.allbinary.input.motion.gesture.TrackballMotionGestureFactory_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package; use org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.game.input.PCKeyFactory_Package; use org.allbinary.game.input.PCKeyFactory_Package;
with org.allbinary.game.input.Input_Package; use org.allbinary.game.input.Input_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.input.GameKey_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package;
with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.game.input.PCGameKey_Package;
with org.allbinary.game.input.PCKeyFactory_Package;
with org.allbinary.game.configuration.persistance.GamePersistanceStrings_Package; pragma Elaborate (org.allbinary.game.configuration.persistance.GamePersistanceStrings_Package);
with org.allbinary.game.input.PCKeyFactory_Package; pragma Elaborate (org.allbinary.game.input.PCKeyFactory_Package);
with org.allbinary.game.input.mapping.PersistentInputMapping_Package; pragma Elaborate (org.allbinary.game.input.mapping.PersistentInputMapping_Package);
with org.allbinary.input.motion.button.BasicTouchInputFactory_Package; pragma Elaborate (org.allbinary.input.motion.button.BasicTouchInputFactory_Package);
with org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package; pragma Elaborate (org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package);
with org.allbinary.input.motion.gesture.TrackballMotionGestureFactory_Package; pragma Elaborate (org.allbinary.input.motion.gesture.TrackballMotionGestureFactory_Package);

package body org.allbinary.game.input.PCGameInputMapping_Package is

   package GamePersistanceStrings_Package renames Standard.org.allbinary.game.configuration.persistance.GamePersistanceStrings_Package;
   package BasicTouchInputFactory_Package renames Standard.org.allbinary.input.motion.button.BasicTouchInputFactory_Package;
   package TouchMotionGestureFactory_Package renames Standard.org.allbinary.input.motion.gesture.TouchMotionGestureFactory_Package;
   package TrackballMotionGestureFactory_Package renames Standard.org.allbinary.input.motion.gesture.TrackballMotionGestureFactory_Package;
   procedure Initialize_Fields (This : in out PCGameInputMapping'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out PCGameInputMapping'Class) is
   begin
        PersistentInputMapping_Package.Initialize (This, GamePersistanceStrings_Package.getInstance.SAVED_INPUT_CONFIGURATION_RECORD_ID);
   end Initialize;

   function Create return PCGameInputMapping_Access is
      This : constant PCGameInputMapping_Access := new PCGameInputMapping;
   begin
      PCGameInputMapping_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure init (This : in out PCGameInputMapping; abeClientInformation_Param : access AbeClientInformationInterface_Package.AbeClientInformationInterface'Class) is
      abeClientInformation : constant AbeClientInformationInterface_Access := AbeClientInformationInterface_Access (abeClientInformation_Param);
   begin
        This.logUtil.putF (This.commonStrings.START, PCGameInputMapping_Access'(This'Unchecked_Access), This.commonStrings.INIT);
        declare Java_Result renames PCKeyFactory_Package.getInstance; pragma Unreferenced (Java_Result); begin null; end;
        declare Java_Result renames TouchMotionGestureFactory_Package.getInstance; pragma Unreferenced (Java_Result); begin null; end;
        declare Java_Result renames TrackballMotionGestureFactory_Package.getInstance; pragma Unreferenced (Java_Result); begin null; end;
        declare Java_Result renames BasicTouchInputFactory_Package.getInstance; pragma Unreferenced (Java_Result); begin null; end;
        PersistentInputMapping_Package.PersistentInputMapping (This).init (abeClientInformation);
        if ((PCGameInputMapping'Class (This).getTotalMapped) = (0)) or else (PCGameInputMapping'Class (This).isDefaultNew) then
            PCGameInputMapping'Class (This).getInputMapping.addMapping (PCGameInputMapping'Class (This).getDefault);
            PCGameInputMapping'Class (This).save (abeClientInformation);
        end if;
   end init;

   function isDelete (This : in out PCGameInputMapping; input_Param : access Input_Package.Input'Class) return Boolean is
      input : constant Input_Access := Input_Access (input_Param);
   begin
        if (Java_Object_Access (input)) = (Java_Object_Access (PCKeyFactory_Package.getInstance.DEL)) then
            return True;
        else
            return False;
        end if;
   end isDelete;

   function isSystemInput (This : in out PCGameInputMapping; input_Param : access Input_Package.Input'Class) return Boolean is
      input : constant Input_Access := Input_Access (input_Param);
   begin
        return False;
   end isSystemInput;

   procedure isDelete (This : in out PCGameInputMapping; input_Param : access Input_Package.Input'Class) is
      Java_Result : constant Boolean := PCGameInputMapping'Class (This).isDelete (input_Param => input_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isDelete;

   procedure isSystemInput (This : in out PCGameInputMapping; input_Param : access Input_Package.Input'Class) is
      Java_Result : constant Boolean := PCGameInputMapping'Class (This).isSystemInput (input_Param => input_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isSystemInput;

end org.allbinary.game.input.PCGameInputMapping_Package;


