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
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package; use org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.game.input.J2MEKeyFactory_Package; use org.allbinary.game.input.J2MEKeyFactory_Package;
with org.allbinary.game.input.GameKeyFactory_Package; use org.allbinary.game.input.GameKeyFactory_Package;
with org.allbinary.game.input.Input_Package; use org.allbinary.game.input.Input_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.input.GameKey_Package;
with org.allbinary.game.input.GameKeyFactory_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package;
with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with org.allbinary.game.input.J2MEKeyFactory_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.game.configuration.persistance.GamePersistanceStrings_Package; pragma Elaborate (org.allbinary.game.configuration.persistance.GamePersistanceStrings_Package);
with org.allbinary.game.input.GameKeyFactory_Package; pragma Elaborate (org.allbinary.game.input.GameKeyFactory_Package);
with org.allbinary.game.input.J2MEKeyFactory_Package; pragma Elaborate (org.allbinary.game.input.J2MEKeyFactory_Package);
with org.allbinary.game.input.mapping.PersistentInputMapping_Package; pragma Elaborate (org.allbinary.game.input.mapping.PersistentInputMapping_Package);

package body org.allbinary.game.input.J2MEGameInputMapping_Package is

   package GamePersistanceStrings_Package renames Standard.org.allbinary.game.configuration.persistance.GamePersistanceStrings_Package;
   procedure Initialize_Fields (This : in out J2MEGameInputMapping'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out J2MEGameInputMapping'Class) is
   begin
        PersistentInputMapping_Package.Initialize (This, GamePersistanceStrings_Package.getInstance.SAVED_INPUT_CONFIGURATION_RECORD_ID);
   end Initialize;

   function Create return J2MEGameInputMapping_Access is
      This : constant J2MEGameInputMapping_Access := new J2MEGameInputMapping;
   begin
      J2MEGameInputMapping_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure init (This : in out J2MEGameInputMapping; abeClientInformation_Param : access AbeClientInformationInterface_Package.AbeClientInformationInterface'Class) is
      abeClientInformation : constant AbeClientInformationInterface_Access := AbeClientInformationInterface_Access (abeClientInformation_Param);
   begin
        This.logUtil.putF (This.commonStrings.START, J2MEGameInputMapping_Access'(This'Unchecked_Access), This.commonStrings.INIT);
        J2MEKeyFactory_Package.getInstance.init;
        PersistentInputMapping_Package.PersistentInputMapping (This).init (abeClientInformation);
        if ((J2MEGameInputMapping'Class (This).getTotalMapped) = (0)) or else (J2MEGameInputMapping'Class (This).isDefaultNew) then
            J2MEGameInputMapping'Class (This).getInputMapping.addMapping (J2MEGameInputMapping'Class (This).getDefault);
            J2MEGameInputMapping'Class (This).save (abeClientInformation);
        end if;
   end init;

   function isDelete (This : in out J2MEGameInputMapping; input_Param : access Input_Package.Input'Class) return Boolean is
      input : constant Input_Access := Input_Access (input_Param);
   begin
        if (Java_Object_Access (input)) = (Java_Object_Access (GameKeyFactory_Package.getInstance.GAME_D)) then
            return True;
        else
            return False;
        end if;
   end isDelete;

   function isSystemInput (This : in out J2MEGameInputMapping; input_Param : access Input_Package.Input'Class) return Boolean is
      input : constant Input_Access := Input_Access (input_Param);
   begin
        return False;
   end isSystemInput;

   procedure isDelete (This : in out J2MEGameInputMapping; input_Param : access Input_Package.Input'Class) is
      Java_Result : constant Boolean := J2MEGameInputMapping'Class (This).isDelete (input_Param => input_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isDelete;

   procedure isSystemInput (This : in out J2MEGameInputMapping; input_Param : access Input_Package.Input'Class) is
      Java_Result : constant Boolean := J2MEGameInputMapping'Class (This).isSystemInput (input_Param => input_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isSystemInput;

end org.allbinary.game.input.J2MEGameInputMapping_Package;


