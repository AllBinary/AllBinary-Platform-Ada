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
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with javax.microedition.lcdui.NullCommandListener_Package; use javax.microedition.lcdui.NullCommandListener_Package;
with org.allbinary.game.init.BasicBuildGameInitializerFactory_Package; use org.allbinary.game.init.BasicBuildGameInitializerFactory_Package;
with org.allbinary.game.layer.AllBinaryGameLayerManager_Package; use org.allbinary.game.layer.AllBinaryGameLayerManager_Package;
with org.allbinary.game.score.NoHighScoresFactory_Package; use org.allbinary.game.score.NoHighScoresFactory_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.graphics.form.ABCustomForm_Package;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.canvas.BaseGameStatistics_Package;
with org.allbinary.game.displayable.canvas.BaseMenuBehavior_Package;
with org.allbinary.input.motion.button.BaseTouchInput_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColorFactory_Package;
with org.allbinary.graphics.color.BasicColorSetUtil_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package;
with org.allbinary.game.displayable.canvas.BasicMenuInputProcessor_Package;
with org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.graphics.displayable.CanvasStrings_Package;
with org.allbinary.game.paint.ColorFillBasePaintable_Package;
with org.allbinary.graphics.form.CustomDisplayable_Package;
with org.allbinary.graphics.form.CustomScreen_Package;
with org.allbinary.game.displayable.canvas.DemoGameBehavior_Package;
with org.allbinary.game.displayable.canvas.DemoPaintableInterface_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEvent_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEventListener_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.graphics.displayable.DisplayableInterface_Package;
with org.allbinary.game.displayable.canvas.EndGameInfo_Package;
with org.allbinary.game.displayable.canvas.FormUtil_Package;
with org.allbinary.business.advertisement.GameAdStateBase_Package;
with org.allbinary.business.advertisement.GameAdStateFactory_Package;
with org.allbinary.game.displayable.canvas.GameCanvasPauseRunnable_Package;
with org.allbinary.game.displayable.canvas.GameCanvasRunnable_Package;
with org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface_Package;
with org.allbinary.game.GameInfo_Package;
with org.allbinary.game.init.GameInitializationInterface_Package;
with org.allbinary.game.init.GameInitializationInterfaceFactoryInterface_Package;
with org.allbinary.game.input.GameInput_Package;
with org.allbinary.game.input.GameInputStrings_Package;
with org.allbinary.game.input.event.GameKeyEventHandler_Package;
with org.allbinary.game.displayable.canvas.GameRunnable_Package;
with org.allbinary.game.state.GameState_Package;
with org.allbinary.game.state.GameStateCompositeInterface_Package;
with org.allbinary.game.state.GameStateFactory_Package;
with org.allbinary.game.GameStrings_Package;
with org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton_Package;
with org.allbinary.time.GameTickTimeDelayHelper_Package;
with org.allbinary.game.GameTypeFactory_Package;
with org.allbinary.game.score.HighScore_Package;
with org.allbinary.game.score.HighScoresBase_Package;
with org.allbinary.game.score.HighScoresFactoryInterface_Package;
with org.allbinary.game.score.HighScoresHelperBaseInterface_Package;
with org.allbinary.game.score.HighScoresPaintable_Package;
with org.allbinary.graphics.paint.InitUpdatePaintable_Package;
with org.allbinary.game.input.InputProcessor_Package;
with org.allbinary.game.IntermissionCompositeInterface_Package;
with org.allbinary.game.IntermissionEnableListenerInterface_Package;
with org.allbinary.game.IntermissionInterface_Package;
with javax.microedition.lcdui.Item_Package;
with javax.microedition.lcdui.ItemCommandListener_Package;
with javax.microedition.lcdui.ItemStateListener_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.game.displayable.canvas.MenuListener_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.game.displayable.canvas.MyFormUtil_Package;
with org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package;
with org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.graphics.form.PaintableForm_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.game.input.PlayerGameInput_Package;
with org.allbinary.game.input.PlayerGameInputCompositeInterface_Package;
with org.allbinary.media.audio.PlayerQueue_Package;
with org.allbinary.game.displayable.canvas.PopupMenuInterface_Package;
with org.allbinary.canvas.Processor_Package;
with org.allbinary.game.resource.ResourceLoadingLevel_Package;
with org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.thread.RunnableInterface_Package;
with org.allbinary.graphics.ScreenCapture_Package;
with org.allbinary.graphics.form.ScrollSelectionForm_Package;
with org.allbinary.input.gyro.SensorGameUpdateProcessor_Package;
with org.allbinary.logic.system.SoftwareInformation_Package;
with org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.time.TimeDelayHelper_Package;
with org.allbinary.input.motion.button.TouchButtonFactory_Package;
with org.allbinary.game.configuration.feature.TouchFeatureFactory_Package;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with javax.microedition.lcdui.NullCommandListener_Package; pragma Elaborate (javax.microedition.lcdui.NullCommandListener_Package);
with org.allbinary.game.displayable.canvas.AllBinaryGameCanvas_Package; pragma Elaborate (org.allbinary.game.displayable.canvas.AllBinaryGameCanvas_Package);
with org.allbinary.game.init.BasicBuildGameInitializerFactory_Package; pragma Elaborate (org.allbinary.game.init.BasicBuildGameInitializerFactory_Package);
with org.allbinary.game.layer.AllBinaryGameLayerManager_Package; pragma Elaborate (org.allbinary.game.layer.AllBinaryGameLayerManager_Package);
with org.allbinary.game.score.NoHighScoresFactory_Package; pragma Elaborate (org.allbinary.game.score.NoHighScoresFactory_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.game.displayable.canvas.NullGameCanvas_Package is

   package NullCommandListener_Package renames Standard.javax.microedition.lcdui.NullCommandListener_Package;
   package BasicBuildGameInitializerFactory_Package renames Standard.org.allbinary.game.init.BasicBuildGameInitializerFactory_Package;
   package NoHighScoresFactory_Package renames Standard.org.allbinary.game.score.NoHighScoresFactory_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package LogUtil_Package renames Standard.org.allbinary.logic.communication.log.LogUtil_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   procedure Initialize_Fields (This : in out NullGameCanvas'Class) is
   begin
      null;
      This.runningNull := True;
   end Initialize_Fields;


   function createNull return NullGameCanvas_Access is
   begin
        begin
            return NullGameCanvas_Package.Create (AllBinaryGameLayerManager_Package.getNullInstance);
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            LogUtil_Package.getInstance.put (CommonStrings_Package.getInstance.EXCEPTION_Id, Java_Box (To_Unbounded_String ("NullGameCanvas")), CommonStrings_Package.getInstance.GET_INSTANCE, e);
            Java_Throw (Java_New_Exception ("RuntimeException"));
                end;
        end;
   end createNull;

   function getInstance return NullGameCanvas_Access is
   begin
        if (Java_Object_Access (NullGameCanvas_Package.instance)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            NullGameCanvas_Package.instance := Java_Object_Access (NullGameCanvas_Package.createNull);
        end if;
        return NullGameCanvas_Access (NullGameCanvas_Package.instance);
   end getInstance;

   --  throws Exception
   function createCanvas (gameLayerManager_Param : access AllBinaryGameLayerManager_Package.AllBinaryGameLayerManager'Class) return NullGameCanvas_Access is
      gameLayerManager : constant AllBinaryGameLayerManager_Access := AllBinaryGameLayerManager_Access (gameLayerManager_Param);
      nullGameCanvas_Var : NullGameCanvas_Access;
   begin
        nullGameCanvas_Var := NullGameCanvas_Package.Create (gameLayerManager);
        nullGameCanvas_Var.setInitialized (True);
        nullGameCanvas_Var.setTitle (NullGameCanvas_Package.NO_GAME);
        return nullGameCanvas_Var;
   end createCanvas;

   procedure Initialize (This : in out NullGameCanvas'Class; gameLayerManager_Param : access AllBinaryGameLayerManager_Package.AllBinaryGameLayerManager'Class) is
      gameLayerManager : constant AllBinaryGameLayerManager_Access := AllBinaryGameLayerManager_Access (gameLayerManager_Param);
   begin
        AllBinaryGameCanvas_Package.Initialize (This, NullCommandListener_Package.NULL_COMMAND_LISTENER, gameLayerManager, NoHighScoresFactory_Package.getInstance, BasicBuildGameInitializerFactory_Package.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY, False);
        Initialize_Fields (This);
        AllBinaryGameCanvas_Package.AllBinaryGameCanvas (This).setWait (1200);
   end Initialize;

   function Create (gameLayerManager_Param : access AllBinaryGameLayerManager_Package.AllBinaryGameLayerManager'Class) return NullGameCanvas_Access is
      This : constant NullGameCanvas_Access := new NullGameCanvas;
   begin
      NullGameCanvas_Package.Initialize (This.all, gameLayerManager_Param);
      return This;
   end Create;

   function isGameOver (This : in out NullGameCanvas) return Boolean is
   begin
        return False;
   end isGameOver;

   procedure setRunning (This : in out NullGameCanvas; running : Boolean) is
   begin
        This.runningNull := running;
   end setRunning;

   function isRunning (This : in out NullGameCanvas) return Boolean is
   begin
        return This.runningNull;
   end isRunning;

   procedure pause (This : in out NullGameCanvas) is
   begin
        NullGameCanvas'Class (This).setPaused (True);
   end pause;

   procedure unPause (This : in out NullGameCanvas) is
   begin
        NullGameCanvas'Class (This).setPaused (False);
   end unPause;

   procedure initCommands (This : in out NullGameCanvas; cmdListener_Param : access CommandListener_Package.CommandListener'Class) is
      cmdListener : constant CommandListener_Access := CommandListener_Access (cmdListener_Param);
   begin
        NullGameCanvas'Class (This).removeAllCommands;
        NullGameCanvas'Class (This).setCommandListener (cmdListener);
   end initCommands;

   --  throws Exception
   procedure buildGameInit (This : in out NullGameCanvas; isProgress : Boolean) is
   begin
        null;
   end buildGameInit;

   procedure draw (This : in out NullGameCanvas; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end draw;

   procedure run (This : in out NullGameCanvas) is
   begin
        begin
            This.logUtil.putF (This.commonStrings.START_RUNNABLE, NullGameCanvas_Access'(This'Unchecked_Access), This.commonStrings.RUN);
            This.logUtil.putF (This.commonStrings.END_RUNNABLE, NullGameCanvas_Access'(This'Unchecked_Access), This.commonStrings.RUN);
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, NullGameCanvas_Access'(This'Unchecked_Access), This.commonStrings.RUN, e);
                end;
        end;
   end run;

   function getType (This : in out NullGameCanvas) return Integer is
   begin
        return NullGameCanvas_Package.TYPE_Id;
   end getType;

   procedure createCanvas (gameLayerManager_Param : access AllBinaryGameLayerManager_Package.AllBinaryGameLayerManager'Class) is
      Java_Result : constant NullGameCanvas_Access := createCanvas (gameLayerManager_Param => gameLayerManager_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createCanvas;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.displayable.canvas.NullGameCanvas_Package");
   instance := NullUtil_Package.getInstance.NULL_OBJECT;
   NO_GAME := To_Unbounded_String ("No Background Game");
   
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.displayable.canvas.NullGameCanvas_Package", Java_Static_Initializer_Error);

end org.allbinary.game.displayable.canvas.NullGameCanvas_Package;


