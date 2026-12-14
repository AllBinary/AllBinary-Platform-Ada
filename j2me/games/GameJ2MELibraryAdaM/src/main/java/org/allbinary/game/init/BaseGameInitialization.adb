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


with javax.microedition.lcdui.CommandListener_Package; use javax.microedition.lcdui.CommandListener_Package;
with org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package; use org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package;
with org.allbinary.game.configuration.GameConfigurationCentral_Package; use org.allbinary.game.configuration.GameConfigurationCentral_Package;
with org.allbinary.game.configuration.event.ChangedGameFeatureListener_Package; use org.allbinary.game.configuration.event.ChangedGameFeatureListener_Package;
with org.allbinary.game.configuration.feature.InputFeatureFactory_Package; use org.allbinary.game.configuration.feature.InputFeatureFactory_Package;
with org.allbinary.game.configuration.feature.MainFeatureFactory_Package; use org.allbinary.game.configuration.feature.MainFeatureFactory_Package;
with org.allbinary.game.input.PlatformInputMappingFactory_Package; use org.allbinary.game.input.PlatformInputMappingFactory_Package;
with org.allbinary.game.input.event.GameKeyEventFactory_Package; use org.allbinary.game.input.event.GameKeyEventFactory_Package;
with org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory_Package; use org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory_Package;
with org.allbinary.game.resource.ResourceInitialization_Package; use org.allbinary.game.resource.ResourceInitialization_Package;
with org.allbinary.game.resource.ResourceInitialization_Package_References;
with org.allbinary.game.resource.ResourceLoadingLevelFactory_Package; use org.allbinary.game.resource.ResourceLoadingLevelFactory_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package;
with org.allbinary.image.GameFeatureImageCacheFactory_Package; use org.allbinary.image.GameFeatureImageCacheFactory_Package;
with org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput_Package; use org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput_Package;
with org.allbinary.input.motion.button.BasicTouchInputFactory_Package; use org.allbinary.input.motion.button.BasicTouchInputFactory_Package;
with org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package; use org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package; use org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package;
with org.allbinary.game.configuration.event.BaseChangedGameFeatureListener_Package;
with org.allbinary.util.BasicArrayList_Package;
with javax.microedition.lcdui.Canvas_Package;
with javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.game.resource.FeaturedResourceFactory_Package;
with org.allbinary.game.configuration.GameConfiguration_Package;
with org.allbinary.game.input.GameKey_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.input.GameKeyEventSourceInterface_Package;
with javax.microedition.lcdui.Image_Package;
with org.allbinary.image.ImageCache_Package;
with org.allbinary.image.ImageCacheBase_Package;
with org.allbinary.init.Init_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.configuration.feature.InputFeature_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface_Package;
with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with javax.microedition.midlet.MIDlet_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.game.input.mapping.PersistentInputMapping_Package;
with org.allbinary.game.resource.ResourceLoadingLevel_Package;
with org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package; pragma Elaborate (org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package);
with org.allbinary.game.configuration.GameConfigurationCentral_Package; pragma Elaborate (org.allbinary.game.configuration.GameConfigurationCentral_Package);
with org.allbinary.game.configuration.event.ChangedGameFeatureListener_Package; pragma Elaborate (org.allbinary.game.configuration.event.ChangedGameFeatureListener_Package);
with org.allbinary.game.configuration.feature.InputFeatureFactory_Package; pragma Elaborate (org.allbinary.game.configuration.feature.InputFeatureFactory_Package);
with org.allbinary.game.configuration.feature.MainFeatureFactory_Package; pragma Elaborate (org.allbinary.game.configuration.feature.MainFeatureFactory_Package);
with org.allbinary.game.input.PlatformInputMappingFactory_Package; pragma Elaborate (org.allbinary.game.input.PlatformInputMappingFactory_Package);
with org.allbinary.game.input.event.GameKeyEventFactory_Package; pragma Elaborate (org.allbinary.game.input.event.GameKeyEventFactory_Package);
with org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory_Package; pragma Elaborate (org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory_Package);
with org.allbinary.game.resource.ResourceLoadingLevelFactory_Package; pragma Elaborate (org.allbinary.game.resource.ResourceLoadingLevelFactory_Package);
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package; pragma Elaborate (org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package);
with org.allbinary.image.GameFeatureImageCacheFactory_Package; pragma Elaborate (org.allbinary.image.GameFeatureImageCacheFactory_Package);
with org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput_Package; pragma Elaborate (org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput_Package);
with org.allbinary.input.motion.button.BasicTouchInputFactory_Package; pragma Elaborate (org.allbinary.input.motion.button.BasicTouchInputFactory_Package);
with org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package; pragma Elaborate (org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package);

package body org.allbinary.game.init.BaseGameInitialization_Package is

   package FeaturedAnimationInterfaceFactoryInterfaceFactory_Package renames Standard.org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory_Package;
   package GameConfigurationCentral_Package renames Standard.org.allbinary.game.configuration.GameConfigurationCentral_Package;
   package ChangedGameFeatureListener_Package renames Standard.org.allbinary.game.configuration.event.ChangedGameFeatureListener_Package;
   package InputFeatureFactory_Package renames Standard.org.allbinary.game.configuration.feature.InputFeatureFactory_Package;
   package MainFeatureFactory_Package renames Standard.org.allbinary.game.configuration.feature.MainFeatureFactory_Package;
   package PlatformInputMappingFactory_Package renames Standard.org.allbinary.game.input.PlatformInputMappingFactory_Package;
   package GameKeyEventFactory_Package renames Standard.org.allbinary.game.input.event.GameKeyEventFactory_Package;
   package FeaturedResourceRelativeRelationshipFactory_Package renames Standard.org.allbinary.game.resource.FeaturedResourceRelativeRelationshipFactory_Package;
   package ResourceLoadingLevelFactory_Package renames Standard.org.allbinary.game.resource.ResourceLoadingLevelFactory_Package;
   package ProgressCanvas_Package renames Standard.org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;
   package ProgressCanvasFactory_Package renames Standard.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package;
   package GameFeatureImageCacheFactory_Package renames Standard.org.allbinary.image.GameFeatureImageCacheFactory_Package;
   package CompleteMotionGestureInputToGameMotionGestureInput_Package renames Standard.org.allbinary.input.motion.CompleteMotionGestureInputToGameMotionGestureInput_Package;
   package BasicTouchInputFactory_Package renames Standard.org.allbinary.input.motion.button.BasicTouchInputFactory_Package;
   package CancelTouchButtonInputFactory_Package renames Standard.org.allbinary.input.motion.button.CancelTouchButtonInputFactory_Package;
   subtype ResourceInitialization_Access is org.allbinary.game.resource.ResourceInitialization_Package_References.ResourceInitialization_Access;
   function "=" (Left, Right : ResourceInitialization_Access) return Boolean renames org.allbinary.game.resource.ResourceInitialization_Package_References."=";
   subtype ResourceInitialization_Access_Array is org.allbinary.game.resource.ResourceInitialization_Package_References.ResourceInitialization_Access_Array;
   function "=" (Left, Right : ResourceInitialization_Access_Array) return Boolean renames org.allbinary.game.resource.ResourceInitialization_Package_References."=";
   subtype ResourceInitialization_Access_Array_Access is org.allbinary.game.resource.ResourceInitialization_Package_References.ResourceInitialization_Access_Array_Access;
   function "=" (Left, Right : ResourceInitialization_Access_Array_Access) return Boolean renames org.allbinary.game.resource.ResourceInitialization_Package_References."=";
   subtype ResourceInitialization_Access_Array_Access_Array is org.allbinary.game.resource.ResourceInitialization_Package_References.ResourceInitialization_Access_Array_Access_Array;
   function "=" (Left, Right : ResourceInitialization_Access_Array_Access_Array) return Boolean renames org.allbinary.game.resource.ResourceInitialization_Package_References."=";
   subtype ResourceInitialization_Access_Array_Access_Array_Access is org.allbinary.game.resource.ResourceInitialization_Package_References.ResourceInitialization_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ResourceInitialization_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.resource.ResourceInitialization_Package_References."=";
   procedure Initialize_Fields (This : in out BaseGameInitialization'Class) is
   begin
      null;
      
      
      This.initialized := False;
      This.EARLY_RESOURCES := 0;
      This.GAME_RESOURCES := 1;
      This.EARLY_CHANGABLE_RESOURCES := 2;
      This.GAME_CHANGABLE_RESOURCES := 3;
      This.gameInitialized := False;
      This.allLoaded := False;
   end Initialize_Fields;


   procedure Initialize (This : in out BaseGameInitialization'Class; resourceInitializationArray : ResourceInitialization_Access_Array_Access; portion : Integer) is
   begin
      Initialize_Fields (This);
        This.resourceInitializationArray := resourceInitializationArray;
        This.portion := portion;
   end Initialize;

   function Create (resourceInitializationArray : ResourceInitialization_Access_Array_Access; portion : Integer) return BaseGameInitialization_Access is
      This : constant BaseGameInitialization_Access := new BaseGameInitialization;
   begin
      BaseGameInitialization_Package.Initialize (This.all, resourceInitializationArray, portion);
      return This;
   end Create;

   --  throws Exception
   procedure initKey (This : in out BaseGameInitialization; portion : Integer) is
   begin
        null;
   end initKey;

   --  throws Exception
   procedure initKeyMapping (This : in out BaseGameInitialization; abeClientInformation_Param : access AbeClientInformationInterface_Package.AbeClientInformationInterface'Class; portion : Integer) is
      abeClientInformation : constant AbeClientInformationInterface_Access := AbeClientInformationInterface_Access (abeClientInformation_Param);
   begin
        if ChangedGameFeatureListener_Package.getInstance.isChangedFeature (InputFeatureFactory_Package.getInstance.INPUT_MAPPING) then
            PlatformInputMappingFactory_Package.getInstance.getPersistentInputMappingInstance.init (abeClientInformation);
            ProgressCanvasFactory_Package.getInstance.addNormalPortion (50, To_Unbounded_String ("Game Keys"));
            ChangedGameFeatureListener_Package.getInstance.remove (InputFeatureFactory_Package.getInstance.INPUT_MAPPING);
        end if;
   end initKeyMapping;

   --  throws Exception
   procedure init (This : in out BaseGameInitialization; abeClientInformation_Param : access AbeClientInformationInterface_Package.AbeClientInformationInterface'Class; commandListener_Param : access CommandListener_Package.CommandListener'Class; level : Integer) is
      abeClientInformation : constant AbeClientInformationInterface_Access := AbeClientInformationInterface_Access (abeClientInformation_Param);
      commandListener : constant CommandListener_Access := CommandListener_Access (commandListener_Param);
      resourceLoadingLevelFactory : ResourceLoadingLevelFactory_Access;
      localPortion : Integer;
      progressCanvas : ProgressCanvas_Access;
   begin
        resourceLoadingLevelFactory := ResourceLoadingLevelFactory_Package.getInstance;
        if (not (BaseGameInitialization'Class (This).isInitialized)) and then ((((level) = (resourceLoadingLevelFactory.LOAD_ALL.getLevel)) or else ((level) = (resourceLoadingLevelFactory.LOAD_EARLY.getLevel)))) then
            localPortion := 40;
            if (level) = (resourceLoadingLevelFactory.LOAD_EARLY.getLevel) then
                localPortion := 8;
            end if;
            BaseGameInitialization'Class (This).setInitialized (True);
            BaseGameInitialization'Class (This).initKey (BaseGameInitialization'Class (This).getPortion);
            BaseGameInitialization'Class (This).initKeyMapping (abeClientInformation, BaseGameInitialization'Class (This).getPortion);
            GameKeyEventFactory_Package.getInstance.init;
            progressCanvas := ProgressCanvasFactory_Package.getInstance;
            progressCanvas.addNormalPortion (localPortion, To_Unbounded_String ("Game Key Events"));
            BasicTouchInputFactory_Package.getInstance.init (PlatformInputMappingFactory_Package.getInstance.getPersistentInputMappingInstance.getInputMapping);
            declare Java_Result renames CancelTouchButtonInputFactory_Package.getInstance; pragma Unreferenced (Java_Result); begin null; end;
            progressCanvas.addNormalPortion (localPortion, To_Unbounded_String ("Touch Input"));
            CompleteMotionGestureInputToGameMotionGestureInput_Package.getInstance.init;
            progressCanvas.addNormalPortion (localPortion, To_Unbounded_String ("Motion Input"));
            GameFeatureImageCacheFactory_Package.init;
            progressCanvas.addNormalPortion (localPortion, To_Unbounded_String ("Image Cache"));
            This.resourceInitializationArray (This.EARLY_RESOURCES).init_Method;
        end if;
   end init;

   --  throws Exception
   procedure resourceInitialization (This : in out BaseGameInitialization; level : Integer) is
      resourceLoadingLevelFactory : ResourceLoadingLevelFactory_Access;
   begin
        resourceLoadingLevelFactory := ResourceLoadingLevelFactory_Package.getInstance;
        if (BaseGameInitialization'Class (This).resourceAnimationChange) and then ((level) = (resourceLoadingLevelFactory.LOAD_EARLY.getLevel)) then
            BaseGameInitialization'Class (This).clearResources;
            This.resourceInitializationArray (This.EARLY_CHANGABLE_RESOURCES).init_Method;
        end if;
        if (BaseGameInitialization'Class (This).resourceAnimationChange) and then ((level) = (resourceLoadingLevelFactory.LOAD_ALL.getLevel)) then
            if This.allLoaded then
                BaseGameInitialization'Class (This).clearResources;
            end if;
            if (FeaturedAnimationInterfaceFactoryInterfaceFactory_Package.getInstance.getList.size) = (0) then
                This.resourceInitializationArray (This.EARLY_CHANGABLE_RESOURCES).init_Method;
            end if;
            This.resourceInitializationArray (This.GAME_CHANGABLE_RESOURCES).init_Method;
            This.allLoaded := True;
        end if;
   end resourceInitialization;

   function resourceAnimationChange (This : in out BaseGameInitialization) return Boolean is
      changedGameFeatureListener : ChangedGameFeatureListener_Access;
      gameConfigurationCentral : GameConfigurationCentral_Access;
   begin
        changedGameFeatureListener := ChangedGameFeatureListener_Package.getInstance;
        gameConfigurationCentral := GameConfigurationCentral_Package.getInstance;
        if changedGameFeatureListener.isChangedGameConfiguration (gameConfigurationCentral.SCALE) then
            return True;
        end if;
        if ChangedGameFeatureListener_Package.getInstance.isChangedFeature (MainFeatureFactory_Package.getInstance.STATIC) then
            return True;
        end if;
        return False;
   end resourceAnimationChange;

   procedure clearResources (This : in out BaseGameInitialization) is
      featuredAnimationInterfaceFactoryInterfaceFactory : FeaturedAnimationInterfaceFactoryInterfaceFactory_Access;
   begin
        This.allLoaded := False;
        GameFeatureImageCacheFactory_Package.releaseAll;
        featuredAnimationInterfaceFactoryInterfaceFactory := FeaturedAnimationInterfaceFactoryInterfaceFactory_Package.getInstance;
        featuredAnimationInterfaceFactoryInterfaceFactory.clear;
        FeaturedResourceRelativeRelationshipFactory_Package.getInstance.clear;
   end clearResources;

   procedure setGameInitialized (This : in out BaseGameInitialization; gameInitialized : Boolean) is
   begin
        This.gameInitialized := gameInitialized;
   end setGameInitialized;

   function isGameInitialized (This : in out BaseGameInitialization) return Boolean is
   begin
        return This.gameInitialized;
   end isGameInitialized;

   function getPortion (This : in out BaseGameInitialization) return Integer is
   begin
        return This.portion;
   end getPortion;

   procedure setInitialized (This : in out BaseGameInitialization; initialized : Boolean) is
   begin
        This.initialized := initialized;
   end setInitialized;

   function isInitialized (This : in out BaseGameInitialization) return Boolean is
   begin
        return This.initialized;
   end isInitialized;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.init.BaseGameInitialization_Package");
   NULL_BASE_GAME_INITIALIZATION := BaseGameInitialization_Package.Create (new ResourceInitialization_Access_Array'(0 .. (0) - 1 => null), 0);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.init.BaseGameInitialization_Package", Java_Static_Initializer_Error);

end org.allbinary.game.init.BaseGameInitialization_Package;


