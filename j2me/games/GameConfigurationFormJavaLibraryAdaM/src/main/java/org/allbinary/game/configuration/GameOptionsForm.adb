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


with javax.microedition.lcdui.Choice_Package; use javax.microedition.lcdui.Choice_Package;
with javax.microedition.lcdui.Command_Package; use javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.CommandListener_Package; use javax.microedition.lcdui.CommandListener_Package;
with javax.microedition.lcdui.Item_Package; use javax.microedition.lcdui.Item_Package;
with javax.microedition.lcdui.TextField_Package; use javax.microedition.lcdui.TextField_Package;
with org.allbinary.MIDPUtil_Package; use org.allbinary.MIDPUtil_Package;
with org.allbinary.MIDPUtil_Package_References;
with org.allbinary.game.commands.GameCommandsFactory_Package; use org.allbinary.game.commands.GameCommandsFactory_Package;
with org.allbinary.game.configuration.feature.GameFeatureChoiceGroups_Package; use org.allbinary.game.configuration.feature.GameFeatureChoiceGroups_Package;
with org.allbinary.game.configuration.feature.GameFeatureFormUtil_Package; use org.allbinary.game.configuration.feature.GameFeatureFormUtil_Package;
with org.allbinary.game.configuration.feature.GameFeatureItemCommandListener_Package; use org.allbinary.game.configuration.feature.GameFeatureItemCommandListener_Package;
with org.allbinary.game.configuration.feature.GameFeatureItemStateListener_Package; use org.allbinary.game.configuration.feature.GameFeatureItemStateListener_Package;
with org.allbinary.game.configuration.feature.SensorFeatureFactory_Package; use org.allbinary.game.configuration.feature.SensorFeatureFactory_Package;
with org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton_Package; use org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton_Package;
with org.allbinary.game.configuration.persistance.KeyValuePersistance_Package; use org.allbinary.game.configuration.persistance.KeyValuePersistance_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.displayable.command.MyCommandsFactory_Package; use org.allbinary.graphics.displayable.command.MyCommandsFactory_Package;
with org.allbinary.graphics.displayable.screen.CommandForm_Package; use org.allbinary.graphics.displayable.screen.CommandForm_Package;
with org.allbinary.input.gyro.OrientationData_Package; use org.allbinary.input.gyro.OrientationData_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package; use org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.HashtableUtil_Package; use org.allbinary.util.HashtableUtil_Package;
with org.allbinary.logic.StdUtil_Package; use org.allbinary.logic.StdUtil_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.game.configuration.GameConfigurationTextInput_Package; use org.allbinary.game.configuration.GameConfigurationTextInput_Package;
with org.allbinary.game.configuration.GameConfigurationSingleton_Package; use org.allbinary.game.configuration.GameConfigurationSingleton_Package;
with org.allbinary.game.configuration.GameConfiguration_Package; use org.allbinary.game.configuration.GameConfiguration_Package;
with org.allbinary.game.configuration.GameConfigurationGauge_Package; use org.allbinary.game.configuration.GameConfigurationGauge_Package;
with org.allbinary.game.configuration.GameConfigurationUtil_Package; use org.allbinary.game.configuration.GameConfigurationUtil_Package;
with org.allbinary.game.configuration.GameConfigurationCentral_Package; use org.allbinary.game.configuration.GameConfigurationCentral_Package;
with org.allbinary.util.ABStack_Package;
with org.allbinary.game.configuration.persistance.BasicPersitance_Package;
with javax.microedition.lcdui.ChoiceGroup_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.configuration.feature.Feature_Package;
with javax.microedition.lcdui.Form_Package;
with org.allbinary.game.configuration.GameConfiguration_Package;
with org.allbinary.game.configuration.GameConfigurationCentral_Package;
with org.allbinary.game.configuration.GameConfigurationGauge_Package;
with org.allbinary.game.configuration.GameConfigurationSingleton_Package;
with org.allbinary.game.configuration.GameConfigurationTextInput_Package;
with org.allbinary.game.configuration.GameConfigurationUtil_Package;
with org.allbinary.game.configuration.feature.GameFeature_Package;
with javax.microedition.lcdui.Gauge_Package;
with javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.ItemCommandListener_Package;
with javax.microedition.lcdui.ItemStateListener_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with javax.microedition.lcdui.Screen_Package;
with org.allbinary.game.configuration.feature.SensorFeature_Package;
with javax.microedition.lcdui.StringComponent_Package;
with org.allbinary.logic.string_Id.StringUtil_Package;
with javax.microedition.lcdui.Choice_Package; pragma Elaborate (javax.microedition.lcdui.Choice_Package);
with javax.microedition.lcdui.TextField_Package; pragma Elaborate (javax.microedition.lcdui.TextField_Package);
with org.allbinary.MIDPUtil_Package; pragma Elaborate (org.allbinary.MIDPUtil_Package);
with org.allbinary.game.commands.GameCommandsFactory_Package; pragma Elaborate (org.allbinary.game.commands.GameCommandsFactory_Package);
with org.allbinary.game.configuration.GameConfigurationCentral_Package; pragma Elaborate (org.allbinary.game.configuration.GameConfigurationCentral_Package);
with org.allbinary.game.configuration.GameConfigurationGauge_Package; pragma Elaborate (org.allbinary.game.configuration.GameConfigurationGauge_Package);
with org.allbinary.game.configuration.GameConfigurationSingleton_Package; pragma Elaborate (org.allbinary.game.configuration.GameConfigurationSingleton_Package);
with org.allbinary.game.configuration.GameConfigurationTextInput_Package; pragma Elaborate (org.allbinary.game.configuration.GameConfigurationTextInput_Package);
with org.allbinary.game.configuration.GameConfigurationUtil_Package; pragma Elaborate (org.allbinary.game.configuration.GameConfigurationUtil_Package);
with org.allbinary.game.configuration.feature.GameFeatureChoiceGroups_Package; pragma Elaborate (org.allbinary.game.configuration.feature.GameFeatureChoiceGroups_Package);
with org.allbinary.game.configuration.feature.GameFeatureFormUtil_Package; pragma Elaborate (org.allbinary.game.configuration.feature.GameFeatureFormUtil_Package);
with org.allbinary.game.configuration.feature.GameFeatureItemCommandListener_Package; pragma Elaborate (org.allbinary.game.configuration.feature.GameFeatureItemCommandListener_Package);
with org.allbinary.game.configuration.feature.GameFeatureItemStateListener_Package; pragma Elaborate (org.allbinary.game.configuration.feature.GameFeatureItemStateListener_Package);
with org.allbinary.game.configuration.feature.SensorFeatureFactory_Package; pragma Elaborate (org.allbinary.game.configuration.feature.SensorFeatureFactory_Package);
with org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton_Package; pragma Elaborate (org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton_Package);
with org.allbinary.graphics.displayable.command.MyCommandsFactory_Package; pragma Elaborate (org.allbinary.graphics.displayable.command.MyCommandsFactory_Package);
with org.allbinary.graphics.displayable.screen.CommandForm_Package; pragma Elaborate (org.allbinary.graphics.displayable.screen.CommandForm_Package);
with org.allbinary.input.gyro.OrientationData_Package; pragma Elaborate (org.allbinary.input.gyro.OrientationData_Package);
with org.allbinary.logic.StdUtil_Package; pragma Elaborate (org.allbinary.logic.StdUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.util.HashtableUtil_Package; pragma Elaborate (org.allbinary.util.HashtableUtil_Package);

package body org.allbinary.game.configuration.GameOptionsForm_Package is

   package Choice_Package renames Standard.javax.microedition.lcdui.Choice_Package;
   package Command_Package renames Standard.javax.microedition.lcdui.Command_Package;
   package Item_Package renames Standard.javax.microedition.lcdui.Item_Package;
   package TextField_Package renames Standard.javax.microedition.lcdui.TextField_Package;
   package GameCommandsFactory_Package renames Standard.org.allbinary.game.commands.GameCommandsFactory_Package;
   package GameFeatureChoiceGroups_Package renames Standard.org.allbinary.game.configuration.feature.GameFeatureChoiceGroups_Package;
   package GameFeatureFormUtil_Package renames Standard.org.allbinary.game.configuration.feature.GameFeatureFormUtil_Package;
   package GameFeatureItemCommandListener_Package renames Standard.org.allbinary.game.configuration.feature.GameFeatureItemCommandListener_Package;
   package GameFeatureItemStateListener_Package renames Standard.org.allbinary.game.configuration.feature.GameFeatureItemStateListener_Package;
   package SensorFeatureFactory_Package renames Standard.org.allbinary.game.configuration.feature.SensorFeatureFactory_Package;
   package GameConfigurationPersistanceSingleton_Package renames Standard.org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton_Package;
   package KeyValuePersistance_Package renames Standard.org.allbinary.game.configuration.persistance.KeyValuePersistance_Package;
   package MyCommandsFactory_Package renames Standard.org.allbinary.graphics.displayable.command.MyCommandsFactory_Package;
   package OrientationData_Package renames Standard.org.allbinary.input.gyro.OrientationData_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package HashtableUtil_Package renames Standard.org.allbinary.util.HashtableUtil_Package;
   package StdUtil_Package renames Standard.org.allbinary.logic.StdUtil_Package;
   package ABHashtable_Package renames Standard.org.allbinary.util.ABHashtable_Package;
   subtype MIDPUtil_Access is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access;
   function "=" (Left, Right : MIDPUtil_Access) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array;
   function "=" (Left, Right : MIDPUtil_Access_Array) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access_Array is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access_Array;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access_Array_Access is org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.MIDPUtil_Package_References."=";
   subtype AbeClientInformationInterface_Access is org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References.AbeClientInformationInterface_Access;
   function "=" (Left, Right : AbeClientInformationInterface_Access) return Boolean renames org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References."=";
   subtype AbeClientInformationInterface_Access_Array is org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References.AbeClientInformationInterface_Access_Array;
   function "=" (Left, Right : AbeClientInformationInterface_Access_Array) return Boolean renames org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References."=";
   subtype AbeClientInformationInterface_Access_Array_Access is org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References.AbeClientInformationInterface_Access_Array_Access;
   function "=" (Left, Right : AbeClientInformationInterface_Access_Array_Access) return Boolean renames org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References."=";
   subtype AbeClientInformationInterface_Access_Array_Access_Array is org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References.AbeClientInformationInterface_Access_Array_Access_Array;
   function "=" (Left, Right : AbeClientInformationInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References."=";
   subtype AbeClientInformationInterface_Access_Array_Access_Array_Access is org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References.AbeClientInformationInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : AbeClientInformationInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package_References."=";
   procedure Initialize_Fields (This : in out GameOptionsForm'Class) is
   begin
      null;
      This.meUtil := MIDPUtil_Package.getInstance;
   end Initialize_Fields;


   procedure Initialize (This : in out GameOptionsForm'Class; commandListener_Param : access CommandListener_Package.CommandListener'Class; title : Unbounded_String; backgrounBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) is
      commandListener : constant CommandListener_Access := CommandListener_Access (commandListener_Param);
      backgrounBasicColor : constant BasicColor_Access := BasicColor_Access (backgrounBasicColor_Param);
      foregroundBasicColor : constant BasicColor_Access := BasicColor_Access (foregroundBasicColor_Param);
      gameFeatureFormUtil : GameFeatureFormUtil_Access;
   begin
        CommandForm_Package.Initialize (This, commandListener, title, backgrounBasicColor, foregroundBasicColor);
        Initialize_Fields (This);
        This.logUtil.putF (This.commonStrings.START, GameOptionsForm_Access'(This'Unchecked_Access), This.commonStrings.CONSTRUCTOR);
        GameOptionsForm'Class (This).addConfiguration;
        gameFeatureFormUtil := GameFeatureFormUtil_Package.getInstance;
        gameFeatureFormUtil.addChoiceGroup (GameOptionsForm_Access'(This'Unchecked_Access), GameFeatureChoiceGroups_Package.getExclusiveInstance.get, Choice_Package.EXCLUSIVE);
        gameFeatureFormUtil.addChoiceGroup (GameOptionsForm_Access'(This'Unchecked_Access), GameFeatureChoiceGroups_Package.getMultipleInstance.get, Choice_Package.MULTIPLE);
        GameOptionsForm'Class (This).initCommands (commandListener);
        GameOptionsForm'Class (This).setItemStateListener (GameFeatureItemStateListener_Package.Create (GameOptionsForm_Access'(This'Unchecked_Access)));
        GameOptionsForm'Class (This).addTextFieldsIfSimulated;
   end Initialize;

   function Create (commandListener_Param : access CommandListener_Package.CommandListener'Class; title : Unbounded_String; backgrounBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return GameOptionsForm_Access is
      This : constant GameOptionsForm_Access := new GameOptionsForm;
   begin
      GameOptionsForm_Package.Initialize (This.all, commandListener_Param, title, backgrounBasicColor_Param, foregroundBasicColor_Param);
      return This;
   end Create;

   --  throws Exception
   procedure closeClientInformation (This : in out GameOptionsForm; abeClientInformation_Param : access AbeClientInformationInterface_Package.AbeClientInformationInterface'Class) is
      abeClientInformation : constant AbeClientInformationInterface_Access := AbeClientInformationInterface_Access (abeClientInformation_Param);
   begin
        CommandForm_Package.CommandForm (This).close;
        GameOptionsForm'Class (This).save (abeClientInformation);
   end closeClientInformation;

   procedure addTextFieldsIfSimulated (This : in out GameOptionsForm) is
      key : Unbounded_String;
      hashtable : ABHashtable_Access;
      listCanBeNull : Java_Object_Access;
      list : BasicArrayList_Access;
   begin
        key := OrientationData_Package.getInstance.ORIENTATION_SENSOR_INPUT;
        hashtable := GameFeatureChoiceGroups_Package.getExclusiveInstance.get;
        if (hashtable) /= (null) then
            listCanBeNull := hashtable.get (Java_Box (key));
            if (listCanBeNull) /= (null) then
                list := BasicArrayList_Access (listCanBeNull);
                if list.contains (SensorFeatureFactory_Package.getInstance.SIMULATED_ORIENTATION_SENSORS) then
                    GameOptionsForm'Class (This).addTextFields;
                end if;
            end if;
        end if;
   end addTextFieldsIfSimulated;

   procedure addTextFields (This : in out GameOptionsForm) is
      hashtable : ABHashtable_Access;
      size : Integer;
      objectArray : Java_Object_Access_Array_Access;
      gameConfigurationTextInput : GameConfigurationTextInput_Access;
      textField : TextField_Access;
      index : Integer;
   begin
        hashtable := GameConfigurationTextInput_Package.getHashtable;
        size := hashtable.size;
        objectArray := HashtableUtil_Package.getInstance.getKeysAsArray (hashtable);
        gameConfigurationTextInput := null;
        textField := null;
        for index in 0 .. (size) - 1 loop
            gameConfigurationTextInput := GameConfigurationTextInput_Access (hashtable.get (Java_Object_Access (objectArray (index))));
            textField := TextField_Package.Create (gameConfigurationTextInput.getLabel, gameConfigurationTextInput.getText, 30, TextField_Package.ANY);
            This.meUtil.appendItem (GameOptionsForm_Access'(This'Unchecked_Access), textField);
        end loop;
   end addTextFields;

   procedure addConfiguration (This : in out GameOptionsForm) is
      METHOD_NAME : Unbounded_String;
      NAME : Unbounded_String;
      list : BasicArrayList_Access;
      GAUGE_CHANGE : Command_Access;
      stringMaker : StringMaker_Access;
      size : Integer;
      gameConfiguration : GameConfiguration_Access;
      gauge : GameConfigurationGauge_Access;
      index : Integer;
   begin
        METHOD_NAME := To_Unbounded_String ("addConfiguration");
        NAME := To_Unbounded_String ("Name: ");
        list := GameConfigurationSingleton_Package.getInstance.getOptionsBasicArrayList;
        GAUGE_CHANGE := Command_Access (MyCommandsFactory_Package.getInstance.GAUGE_CHANGE);
        stringMaker := StringMaker_Package.Create;
        size := list.size;
        gameConfiguration := null;
        gauge := null;
        for index in 0 .. (size) - 1 loop
            gameConfiguration := GameConfiguration_Access (list.objectArray (index));
            stringMaker.delete (0, stringMaker.length);
            This.logUtil.putF (stringMaker.append (NAME).append (gameConfiguration.toString).toString, GameOptionsForm_Access'(This'Unchecked_Access), METHOD_NAME);
            gauge := GameConfigurationGauge_Package.Create (gameConfiguration);
            gauge.setDefaultCommand (GAUGE_CHANGE);
            gauge.setItemCommandListener (GameFeatureItemCommandListener_Package.Create (GameOptionsForm_Access'(This'Unchecked_Access)));
            This.meUtil.appendItem (GameOptionsForm_Access'(This'Unchecked_Access), gauge);
        end loop;
   end addConfiguration;

   procedure initCommands (This : in out GameOptionsForm; cmdListener_Param : access CommandListener_Package.CommandListener'Class) is
      cmdListener : constant CommandListener_Access := CommandListener_Access (cmdListener_Param);
      gameCommandsFactory : GameCommandsFactory_Access;
   begin
        gameCommandsFactory := GameCommandsFactory_Package.getInstance;
        GameOptionsForm'Class (This).removeAllCommands;
        GameOptionsForm'Class (This).addCommand (gameCommandsFactory.CLOSE_OPTIONS);
        GameOptionsForm'Class (This).addCommand (gameCommandsFactory.DEFAULT_OPTIONS);
        GameOptionsForm'Class (This).setCommandListener (cmdListener);
   end initCommands;

   --  throws Exception
   procedure save (This : in out GameOptionsForm; abeClientInformation_Param : access AbeClientInformationInterface_Package.AbeClientInformationInterface'Class) is
      abeClientInformation : constant AbeClientInformationInterface_Access := AbeClientInformationInterface_Access (abeClientInformation_Param);
      size : Integer;
      item : Item_Access;
      index : Integer;
      hashtable : ABHashtable_Access;
      SCALE : GameConfiguration_Access;
      keyValuePersistance : KeyValuePersistance_Access;
      list : BasicArrayList_Access;
      size2 : Integer;
      integer_Id : Integer;
   begin
        size := GameOptionsForm'Class (This).size;
        item := null;
        for index in 0 .. (size) - 1 loop
            item := GameOptionsForm'Class (This).get (index);
            if (item.all in GameConfigurationGauge_Package.GameConfigurationGauge'Class) then
                GameConfigurationUtil_Package.getInstance.update (GameConfigurationGauge_Access (item));
            elsif (item.all in TextField_Package.TextField'Class) then
                GameConfigurationTextInput_Package.update (TextField_Access (item));
            end if;
        end loop;
        GameConfigurationUtil_Package.getInstance.updateCompetitionValue;
        hashtable := StdUtil_Package.getInstance.createHashtable;
        SCALE := GameConfiguration_Access (GameConfigurationCentral_Package.getInstance.SCALE);
        hashtable.put (Java_Box (SCALE.getName), Java_Box (To_Unbounded_String (Java_Image (Integer (Integer (SCALE.getValue))))));
        keyValuePersistance := KeyValuePersistance_Access (GameConfigurationPersistanceSingleton_Package.getInstance);
        keyValuePersistance.clear;
        keyValuePersistance.loadAll (abeClientInformation);
        list := keyValuePersistance.getIds;
        keyValuePersistance.save (abeClientInformation, hashtable);
        size2 := list.size;
        integer_Id := 0;
        for index in 0 .. (size2) - 1 loop
            integer_Id := Java_Unbox_Integer (list.objectArray (index));
            keyValuePersistance.delete (abeClientInformation, Integer (integer_Id));
        end loop;
   end save;

end org.allbinary.game.configuration.GameOptionsForm_Package;


