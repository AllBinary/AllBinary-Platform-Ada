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


with org.allbinary.game.configuration.GameConfigurationCentral_Package; use org.allbinary.game.configuration.GameConfigurationCentral_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringMaker_Package_References;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.game.layer.resources.GameGraphicsResourceUtil_Package; use org.allbinary.game.layer.resources.GameGraphicsResourceUtil_Package;
with org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.game.configuration.GameConfiguration_Package;
with org.allbinary.game.layer.resources.GameGraphicsResourceUtil_Package;
with org.allbinary.game.configuration.feature.GraphicsFeature_Package;
with org.allbinary.game.configuration.GameConfigurationCentral_Package; pragma Elaborate (org.allbinary.game.configuration.GameConfigurationCentral_Package);
with org.allbinary.game.layer.resources.GameGraphicsResourceUtil_Package; pragma Elaborate (org.allbinary.game.layer.resources.GameGraphicsResourceUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.game.layer.resources.BasicGameResources_Package is

   package GameConfigurationCentral_Package renames Standard.org.allbinary.game.configuration.GameConfigurationCentral_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype StringMaker_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access;
   function "=" (Left, Right : StringMaker_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array;
   function "=" (Left, Right : StringMaker_Access_Array) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access;
   function "=" (Left, Right : StringMaker_Access_Array_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access_Array is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access_Array;
   function "=" (Left, Right : StringMaker_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access_Array_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access_Array_Access;
   function "=" (Left, Right : StringMaker_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   procedure Initialize_Fields (This : in out BasicGameResources'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.RESOURCE := StringUtil_Package.getInstance.EMPTY_STRING;
      This.RESOURCE_DESTROY := StringUtil_Package.getInstance.EMPTY_STRING;
   end Initialize_Fields;


   procedure Initialize (This : in out BasicGameResources'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return BasicGameResources_Access is
      This : constant BasicGameResources_Access := new BasicGameResources;
   begin
      BasicGameResources_Package.Initialize (This.all);
      return This;
   end Create;

   procedure init (This : in out BasicGameResources; ROOT : Unbounded_String; SIZE : Unbounded_String_Array_Access) is
      scale : Integer;
      commonStrings : CommonStrings_Access;
   begin
        begin
            scale := Integer (GameConfigurationCentral_Package.getInstance.SCALE.getValue);
            if ((scale) > (1)) and then (((scale) - (1)) < (SIZE'Length)) then
                BasicGameResources'Class (This).append (ROOT, SIZE ((scale) - (1)));
            else
                Java_Throw (Java_New_Exception ("Exception", StringMaker_Package.Create.append (To_Unbounded_String ("Invalid Value: ")).appendint (scale).toString));
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            This.logUtil.put (commonStrings.EXCEPTION_Id, BasicGameResources_Access'(This'Unchecked_Access), commonStrings.INIT, e);
                end;
        end;
   end init;

   --  throws Exception
   procedure append (This : in out BasicGameResources; ROOT : Unbounded_String; sizeString : Unbounded_String) is
      DESTROY : Unbounded_String;
      string_Id : Unbounded_String;
   begin
        DESTROY := To_Unbounded_String ("_destroy");
        string_Id := BasicGameResources'Class (This).getString;
        BasicGameResources_Package.stringBuffer.delete (0, BasicGameResources_Package.stringBuffer.length);
        BasicGameResources_Package.stringBuffer.append (ROOT);
        BasicGameResources_Package.stringBuffer.append (string_Id);
        BasicGameResources_Package.stringBuffer.append (sizeString);
        This.RESOURCE := BasicGameResources_Package.stringBuffer.toString;
        BasicGameResources_Package.stringBuffer.delete (0, BasicGameResources_Package.stringBuffer.length);
        BasicGameResources_Package.stringBuffer.append (ROOT);
        BasicGameResources_Package.stringBuffer.append (DESTROY);
        BasicGameResources_Package.stringBuffer.append (string_Id);
        BasicGameResources_Package.stringBuffer.append (sizeString);
        This.RESOURCE_DESTROY := BasicGameResources_Package.stringBuffer.toString;
   end append;

   --  throws Exception
   function getString (This : in out BasicGameResources) return Unbounded_String is
   begin
        return GameGraphicsResourceUtil_Package.getInstance.getName;
   end getString;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.layer.resources.BasicGameResources_Package");
   stringBuffer := StringMaker_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.layer.resources.BasicGameResources_Package", Java_Static_Initializer_Error);

end org.allbinary.game.layer.resources.BasicGameResources_Package;


