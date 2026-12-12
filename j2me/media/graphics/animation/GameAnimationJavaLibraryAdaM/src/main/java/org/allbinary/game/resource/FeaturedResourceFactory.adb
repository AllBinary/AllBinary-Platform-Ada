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


with org.allbinary.game.configuration.feature.Features_Package; use org.allbinary.game.configuration.feature.Features_Package;
with org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package; use org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package;
with org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References;
with org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package; use org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.string_Id.CommonLabels_Package; use org.allbinary.string_Id.CommonLabels_Package;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.string_Id.CommonStrings_Package_References;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.BasicArrayList_Package_References;
with org.allbinary.util.BasicArrayListD_Package; use org.allbinary.util.BasicArrayListD_Package;
with org.allbinary.game.resource.ResourceLoadingLevelFactory_Package; use org.allbinary.game.resource.ResourceLoadingLevelFactory_Package;
with org.allbinary.util.BasicArrayListS_Package;
with org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.game.configuration.feature.GraphicsFeature_Package;
with org.allbinary.game.resource.ResourceLoadingLevel_Package;
with org.allbinary.game.resource.ResourceLoadingLevelFactory_Package;
with org.allbinary.game.configuration.feature.Features_Package; pragma Elaborate (org.allbinary.game.configuration.feature.Features_Package);
with org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package; pragma Elaborate (org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package);
with org.allbinary.game.resource.ResourceLoadingLevelFactory_Package; pragma Elaborate (org.allbinary.game.resource.ResourceLoadingLevelFactory_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.string_Id.CommonLabels_Package; pragma Elaborate (org.allbinary.string_Id.CommonLabels_Package);
with org.allbinary.string_Id.CommonSeps_Package; pragma Elaborate (org.allbinary.string_Id.CommonSeps_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);
with org.allbinary.util.BasicArrayListD_Package; pragma Elaborate (org.allbinary.util.BasicArrayListD_Package);

package body org.allbinary.game.resource.FeaturedResourceFactory_Package is

   package Features_Package renames Standard.org.allbinary.game.configuration.feature.Features_Package;
   package GraphicsFeatureFactory_Package renames Standard.org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package CommonLabels_Package renames Standard.org.allbinary.string_Id.CommonLabels_Package;
   package CommonSeps_Package renames Standard.org.allbinary.string_Id.CommonSeps_Package;
   package BasicArrayListD_Package renames Standard.org.allbinary.util.BasicArrayListD_Package;
   subtype GameFeatureControlledInterface_Access is org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References.GameFeatureControlledInterface_Access;
   function "=" (Left, Right : GameFeatureControlledInterface_Access) return Boolean renames org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References."=";
   subtype GameFeatureControlledInterface_Access_Array is org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References.GameFeatureControlledInterface_Access_Array;
   function "=" (Left, Right : GameFeatureControlledInterface_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References."=";
   subtype GameFeatureControlledInterface_Access_Array_Access is org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References.GameFeatureControlledInterface_Access_Array_Access;
   function "=" (Left, Right : GameFeatureControlledInterface_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References."=";
   subtype GameFeatureControlledInterface_Access_Array_Access_Array is org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References.GameFeatureControlledInterface_Access_Array_Access_Array;
   function "=" (Left, Right : GameFeatureControlledInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References."=";
   subtype GameFeatureControlledInterface_Access_Array_Access_Array_Access is org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References.GameFeatureControlledInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GameFeatureControlledInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.GameFeatureControlledInterface_Package_References."=";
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
   subtype CommonStrings_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access;
   function "=" (Left, Right : CommonStrings_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array;
   function "=" (Left, Right : CommonStrings_Access_Array) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access;
   function "=" (Left, Right : CommonStrings_Access_Array_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access_Array is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access_Array;
   function "=" (Left, Right : CommonStrings_Access_Array_Access_Array) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access_Array_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CommonStrings_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype BasicArrayList_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access;
   function "=" (Left, Right : BasicArrayList_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array;
   function "=" (Left, Right : BasicArrayList_Access_Array) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access_Array is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access_Array;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access_Array) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access_Array_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   procedure Initialize_Fields (This : in out FeaturedResourceFactory'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.list := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.commonStrings := CommonStrings_Package.getInstance;
      This.ANIMATION_FEATURES := To_Unbounded_String ("Animation Features: Vector: ");
      This.IMAGE_LABEL := To_Unbounded_String (" Image: ");
      This.IMAGE_GRAPHICS_ARRAY := To_Unbounded_String ("Image Array: ");
      This.IMAGE_GRAPHICS_ROTATION := To_Unbounded_String ("Image Rotate: ");
      This.SPRITE_QUARTER := To_Unbounded_String (" Sprite Quarter: ");
      This.SPRITE_FULL := To_Unbounded_String (" Sprite Full: ");
      This.IS_LOADING_LEVEL_LABEL := To_Unbounded_String (" isLoadingLevel ");
      This.IS_FEATURE := To_Unbounded_String (" isFeature: ");
      This.GAME_FEATURE_CONTROLLED := To_Unbounded_String ("GameFeatureControlledInterface: ");
   end Initialize_Fields;


   procedure Initialize (This : in out FeaturedResourceFactory'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return FeaturedResourceFactory_Access is
      This : constant FeaturedResourceFactory_Access := new FeaturedResourceFactory;
   begin
      FeaturedResourceFactory_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure init (This : in out FeaturedResourceFactory; level : Integer) is
      size : Integer;
      featureInterface : GameFeatureControlledInterface_Access;
      isLoadingLevel : Boolean;
      isFeature : Boolean;
      index : Integer;
      features : Features_Access;
      graphicsFeatureFactory : GraphicsFeatureFactory_Access;
      stringBuffer : StringMaker_Access;
   begin
        size := This.list.size;
        for index in 0 .. (size) - 1 loop
            featureInterface := GameFeatureControlledInterface_Access (This.list.objectArray (index));
            isLoadingLevel := featureInterface.isLoadingLevel (level);
            isFeature := featureInterface.isFeature;
            This.logUtil.putF (StringMaker_Package.Create.append (This.GAME_FEATURE_CONTROLLED).append (Java_Object'Class (featureInterface.all).toString).append (This.IS_LOADING_LEVEL_LABEL).append (ResourceLoadingLevelFactory_Package.getInstance.getLevelString (level)).append (CommonSeps_Package.getInstance.COLON_SEP).appendboolean (isLoadingLevel).append (This.IS_FEATURE).appendboolean (isFeature).toString, FeaturedResourceFactory_Access'(This'Unchecked_Access), This.commonStrings.INIT);
            if (isLoadingLevel) and then (isFeature) then
                featureInterface.init (level);
            end if;
        end loop;
        features := Features_Package.getInstance;
        graphicsFeatureFactory := GraphicsFeatureFactory_Package.getInstance;
        stringBuffer := StringMaker_Package.Create;
        stringBuffer.append (This.ANIMATION_FEATURES);
        stringBuffer.appendboolean (features.isFeature (graphicsFeatureFactory.VECTOR_GRAPHICS));
        stringBuffer.append (This.IMAGE_LABEL);
        stringBuffer.appendboolean (features.isFeature (graphicsFeatureFactory.IMAGE_GRAPHICS));
        This.logUtil.putF (stringBuffer.toString, FeaturedResourceFactory_Access'(This'Unchecked_Access), This.commonStrings.INIT);
        if features.isFeature (graphicsFeatureFactory.IMAGE_GRAPHICS) then
            stringBuffer.delete (0, stringBuffer.length);
            stringBuffer.append (This.IMAGE_GRAPHICS_ARRAY);
            stringBuffer.appendboolean (features.isFeature (graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append (This.IMAGE_GRAPHICS_ROTATION);
            stringBuffer.appendboolean (features.isFeature (graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append (This.SPRITE_QUARTER);
            stringBuffer.appendboolean (features.isFeature (graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS));
            stringBuffer.append (This.SPRITE_FULL);
            stringBuffer.appendboolean (features.isFeature (graphicsFeatureFactory.SPRITE_FULL_GRAPHICS));
            This.logUtil.putF (stringBuffer.toString, FeaturedResourceFactory_Access'(This'Unchecked_Access), This.commonStrings.INIT);
        end if;
   end init;

   procedure clear (This : in out FeaturedResourceFactory) is
   begin
        This.list.clear;
   end clear;

   procedure add (This : in out FeaturedResourceFactory; featureInterface_Param : access GameFeatureControlledInterface_Package.GameFeatureControlledInterface'Class) is
      featureInterface : constant GameFeatureControlledInterface_Access := GameFeatureControlledInterface_Access (featureInterface_Param);
   begin
        This.logUtil.putF (StringMaker_Package.Create.append (CommonLabels_Package.getInstance.START_LABEL).append (StringUtil_Package.getInstance.toString (GameFeatureControlledInterface_Package.Java_Object_Access_From_GameFeatureControlledInterface (featureInterface))).toString, FeaturedResourceFactory_Access'(This'Unchecked_Access), This.commonStrings.ADD);
        This.list.add (GameFeatureControlledInterface_Package.Java_Object_Access_From_GameFeatureControlledInterface (featureInterface));
   end add;

   function getList (This : in out FeaturedResourceFactory) return BasicArrayList_Access is
   begin
        return This.list;
   end getList;

end org.allbinary.game.resource.FeaturedResourceFactory_Package;


