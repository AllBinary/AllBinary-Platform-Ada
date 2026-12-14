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
with org.allbinary.game.resource.ResourceInitialization_Package; use org.allbinary.game.resource.ResourceInitialization_Package;
with org.allbinary.game.resource.ResourceLoadingLevelFactory_Package; use org.allbinary.game.resource.ResourceLoadingLevelFactory_Package;
with org.allbinary.graphics.PointFactory_Package; use org.allbinary.graphics.PointFactory_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package;
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; use org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package; use org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.math.AngleFactory_Package; use org.allbinary.math.AngleFactory_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package;
with javax.microedition.lcdui.Canvas_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.init.GameInitializationInterface_Package;
with org.allbinary.init.Init_Package;
with javax.microedition.midlet.MIDlet_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.game.resource.ResourceLoadingLevel_Package;
with org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.game.init.BaseGameInitialization_Package; pragma Elaborate (org.allbinary.game.init.BaseGameInitialization_Package);
with org.allbinary.game.resource.ResourceLoadingLevelFactory_Package; pragma Elaborate (org.allbinary.game.resource.ResourceLoadingLevelFactory_Package);
with org.allbinary.graphics.PointFactory_Package; pragma Elaborate (org.allbinary.graphics.PointFactory_Package);
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package; pragma Elaborate (org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package);
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; pragma Elaborate (org.allbinary.logic.math.SmallIntegerSingletonFactory_Package);
with org.allbinary.math.AngleFactory_Package; pragma Elaborate (org.allbinary.math.AngleFactory_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.game.init.CommonGameInitialization_Package is

   package ResourceLoadingLevelFactory_Package renames Standard.org.allbinary.game.resource.ResourceLoadingLevelFactory_Package;
   package PointFactory_Package renames Standard.org.allbinary.graphics.PointFactory_Package;
   package ProgressCanvas_Package renames Standard.org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;
   package ProgressCanvasFactory_Package renames Standard.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package;
   package SmallIntegerSingletonFactory_Package renames Standard.org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
   package AngleFactory_Package renames Standard.org.allbinary.math.AngleFactory_Package;
   procedure Initialize_Fields (This : in out CommonGameInitialization'Class) is
   begin
      null;
      This.commonStrings := CommonStrings_Package.getInstance;
   end Initialize_Fields;


   procedure Initialize (This : in out CommonGameInitialization'Class; resourceInitializationArray : ResourceInitialization_Access_Array_Access; portion : Integer) is
   begin
        BaseGameInitialization_Package.Initialize (This, resourceInitializationArray, portion);
        Initialize_Fields (This);
   end Initialize;

   function Create (resourceInitializationArray : ResourceInitialization_Access_Array_Access; portion : Integer) return CommonGameInitialization_Access is
      This : constant CommonGameInitialization_Access := new CommonGameInitialization;
   begin
      CommonGameInitialization_Package.Initialize (This.all, resourceInitializationArray, portion);
      return This;
   end Create;

   --  throws Exception
   procedure init (This : in out CommonGameInitialization; abeClientInformation_Param : access AbeClientInformationInterface_Package.AbeClientInformationInterface'Class; commandListener_Param : access CommandListener_Package.CommandListener'Class; level : Integer) is
      abeClientInformation : constant AbeClientInformationInterface_Access := AbeClientInformationInterface_Access (abeClientInformation_Param);
      commandListener : constant CommandListener_Access := CommandListener_Access (commandListener_Param);
      resourceLoadingLevelFactory : ResourceLoadingLevelFactory_Access;
      progressCanvas : ProgressCanvas_Access;
   begin
        BaseGameInitialization_Package.BaseGameInitialization (This).init (abeClientInformation, commandListener, level);
        resourceLoadingLevelFactory := ResourceLoadingLevelFactory_Package.getInstance;
        if (not (CommonGameInitialization'Class (This).isGameInitialized)) and then ((level) = (resourceLoadingLevelFactory.LOAD_ALL.getLevel)) then
            CommonGameInitialization'Class (This).setGameInitialized (True);
            progressCanvas := ProgressCanvasFactory_Package.getInstance;
            SmallIntegerSingletonFactory_Package.getInstance.init;
            progressCanvas.addNormalPortion (50, To_Unbounded_String ("Integers"));
            PointFactory_Package.getInstance.init;
            progressCanvas.addNormalPortion (50, To_Unbounded_String ("Points"));
            declare Java_Result renames AngleFactory_Package.getInstance; pragma Unreferenced (Java_Result); begin null; end;
            progressCanvas.addNormalPortion (50, To_Unbounded_String ("Angles"));
            CommonGameInitialization'Class (This).initGame;
            This.resourceInitializationArray (This.GAME_RESOURCES).init_Method;
        end if;
        BaseGameInitialization_Package.BaseGameInitialization (This).resourceInitialization (level);
   end init;

   --  throws Exception
   procedure initGame (This : in out CommonGameInitialization) is
   begin
        Java_Throw (Java_New_Exception ("Exception", This.commonStrings.NOT_IMPLEMENTED));
   end initGame;

end org.allbinary.game.init.CommonGameInitialization_Package;


