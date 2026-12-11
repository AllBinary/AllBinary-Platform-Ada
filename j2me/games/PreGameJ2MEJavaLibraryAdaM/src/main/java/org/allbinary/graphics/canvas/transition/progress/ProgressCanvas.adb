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
with javax.microedition.lcdui.Font_Package; use javax.microedition.lcdui.Font_Package;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with javax.microedition.lcdui.NullCanvas_Package; use javax.microedition.lcdui.NullCanvas_Package;
with javax.microedition.lcdui.NullCommandListener_Package; use javax.microedition.lcdui.NullCommandListener_Package;
with org.allbinary.canvas.Processor_Package; use org.allbinary.canvas.Processor_Package;
with org.allbinary.canvas.RunnableCanvas_Package; use org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.game.commands.GameCommandsFactory_Package; use org.allbinary.game.commands.GameCommandsFactory_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColor_Package_References;
with org.allbinary.graphics.displayable.CanvasStrings_Package; use org.allbinary.graphics.displayable.CanvasStrings_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package; use org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package_References;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package; use org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.graphics.font.UpdateMyFontProcessor_Package; use org.allbinary.graphics.font.UpdateMyFontProcessor_Package;
with org.allbinary.graphics.form.item.ABCustomGaugeItem_Package; use org.allbinary.graphics.form.item.ABCustomGaugeItem_Package;
with org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References;
with org.allbinary.graphics.paint.NullPaintable_Package; use org.allbinary.graphics.paint.NullPaintable_Package;
with org.allbinary.graphics.paint.Paintable_Package; use org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.graphics.paint.Paintable_Package_References;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; use org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package; use org.allbinary.midlet.AllBinaryMidlet_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package_References;
with org.allbinary.thread.PathFindingThreadPool_Package; use org.allbinary.thread.PathFindingThreadPool_Package;
with org.allbinary.thread.ThreadPool_Package; use org.allbinary.thread.ThreadPool_Package;
with org.allbinary.thread.ThreadPool_Package_References;
with org.allbinary.graphics.canvas.transition.progress.ProgressPaintable_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressPaintable_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References;
with org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.logic.ABSystemWrapper_Package;
with org.allbinary.util.BasicArrayList_Package;
with javax.microedition.lcdui.Canvas_Package;
with javax.microedition.lcdui.Command_Package;
with org.allbinary.string_Id.CommonLabels_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with javax.microedition.midlet.MIDlet_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.logic.NullUtil_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressPaintable_Package;
with org.allbinary.thread.RunnableInterface_Package;
with org.allbinary.logic.StdUtil_Package;
with org.allbinary.thread.ThreadObjectUtil_Package;
with org.allbinary.thread.ThreadPoolStrings_Package;
with org.allbinary.time.TimeDelayHelper_Package;
with org.allbinary.TsUtil_Package;
with javax.microedition.lcdui.NullCanvas_Package; pragma Elaborate (javax.microedition.lcdui.NullCanvas_Package);
with javax.microedition.lcdui.NullCommandListener_Package; pragma Elaborate (javax.microedition.lcdui.NullCommandListener_Package);
with org.allbinary.canvas.Processor_Package; pragma Elaborate (org.allbinary.canvas.Processor_Package);
with org.allbinary.canvas.RunnableCanvas_Package; pragma Elaborate (org.allbinary.canvas.RunnableCanvas_Package);
with org.allbinary.game.commands.GameCommandsFactory_Package; pragma Elaborate (org.allbinary.game.commands.GameCommandsFactory_Package);
with org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package; pragma Elaborate (org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package);
with org.allbinary.graphics.canvas.transition.progress.ProgressPaintable_Package; pragma Elaborate (org.allbinary.graphics.canvas.transition.progress.ProgressPaintable_Package);
with org.allbinary.graphics.displayable.CanvasStrings_Package; pragma Elaborate (org.allbinary.graphics.displayable.CanvasStrings_Package);
with org.allbinary.graphics.font.MyFontProcessor_Package; pragma Elaborate (org.allbinary.graphics.font.MyFontProcessor_Package);
with org.allbinary.graphics.font.UpdateMyFontProcessor_Package; pragma Elaborate (org.allbinary.graphics.font.UpdateMyFontProcessor_Package);
with org.allbinary.graphics.form.item.ABCustomGaugeItem_Package; pragma Elaborate (org.allbinary.graphics.form.item.ABCustomGaugeItem_Package);
with org.allbinary.graphics.paint.NullPaintable_Package; pragma Elaborate (org.allbinary.graphics.paint.NullPaintable_Package);
with org.allbinary.logic.communication.log.PreLogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.PreLogUtil_Package);
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; pragma Elaborate (org.allbinary.logic.math.SmallIntegerSingletonFactory_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.midlet.AllBinaryMidlet_Package; pragma Elaborate (org.allbinary.midlet.AllBinaryMidlet_Package);

package body org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package is

   package Font_Package renames Standard.javax.microedition.lcdui.Font_Package;
   package NullCanvas_Package renames Standard.javax.microedition.lcdui.NullCanvas_Package;
   package NullCommandListener_Package renames Standard.javax.microedition.lcdui.NullCommandListener_Package;
   package GameCommandsFactory_Package renames Standard.org.allbinary.game.commands.GameCommandsFactory_Package;
   package CanvasStrings_Package renames Standard.org.allbinary.graphics.displayable.CanvasStrings_Package;
   package UpdateMyFontProcessor_Package renames Standard.org.allbinary.graphics.font.UpdateMyFontProcessor_Package;
   package NullPaintable_Package renames Standard.org.allbinary.graphics.paint.NullPaintable_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package SmallIntegerSingletonFactory_Package renames Standard.org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package PathFindingThreadPool_Package renames Standard.org.allbinary.thread.PathFindingThreadPool_Package;
   subtype BasicColor_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access;
   function "=" (Left, Right : BasicColor_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype MyFontProcessor_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access;
   function "=" (Left, Right : MyFontProcessor_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array;
   function "=" (Left, Right : MyFontProcessor_Access_Array) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access_Array is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access_Array;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access_Array_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype ABCustomGaugeItem_Access is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access;
   function "=" (Left, Right : ABCustomGaugeItem_Access) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype ABCustomGaugeItem_Access_Array is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access_Array;
   function "=" (Left, Right : ABCustomGaugeItem_Access_Array) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype ABCustomGaugeItem_Access_Array_Access is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access_Array_Access;
   function "=" (Left, Right : ABCustomGaugeItem_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype ABCustomGaugeItem_Access_Array_Access_Array is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access_Array_Access_Array;
   function "=" (Left, Right : ABCustomGaugeItem_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype ABCustomGaugeItem_Access_Array_Access_Array_Access is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ABCustomGaugeItem_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype Paintable_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access;
   function "=" (Left, Right : Paintable_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array;
   function "=" (Left, Right : Paintable_Access_Array) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access;
   function "=" (Left, Right : Paintable_Access_Array_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access_Array is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access_Array;
   function "=" (Left, Right : Paintable_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access_Array_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Paintable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype AllBinaryMidlet_Access is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access;
   function "=" (Left, Right : AllBinaryMidlet_Access) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype AllBinaryMidlet_Access_Array is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access_Array;
   function "=" (Left, Right : AllBinaryMidlet_Access_Array) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype AllBinaryMidlet_Access_Array_Access is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access_Array_Access;
   function "=" (Left, Right : AllBinaryMidlet_Access_Array_Access) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype AllBinaryMidlet_Access_Array_Access_Array is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access_Array_Access_Array;
   function "=" (Left, Right : AllBinaryMidlet_Access_Array_Access_Array) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype AllBinaryMidlet_Access_Array_Access_Array_Access is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access_Array_Access_Array_Access;
   function "=" (Left, Right : AllBinaryMidlet_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype ThreadPool_Access is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access;
   function "=" (Left, Right : ThreadPool_Access) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ThreadPool_Access_Array is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access_Array;
   function "=" (Left, Right : ThreadPool_Access_Array) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ThreadPool_Access_Array_Access is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access_Array_Access;
   function "=" (Left, Right : ThreadPool_Access_Array_Access) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ThreadPool_Access_Array_Access_Array is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access_Array_Access_Array;
   function "=" (Left, Right : ThreadPool_Access_Array_Access_Array) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ThreadPool_Access_Array_Access_Array_Access is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ThreadPool_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ProgressEndListener_Access is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access;
   function "=" (Left, Right : ProgressEndListener_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   subtype ProgressEndListener_Access_Array is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access_Array;
   function "=" (Left, Right : ProgressEndListener_Access_Array) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   subtype ProgressEndListener_Access_Array_Access is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access_Array_Access;
   function "=" (Left, Right : ProgressEndListener_Access_Array_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   subtype ProgressEndListener_Access_Array_Access_Array is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access_Array_Access_Array;
   function "=" (Left, Right : ProgressEndListener_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   subtype ProgressEndListener_Access_Array_Access_Array_Access is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ProgressEndListener_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   procedure Initialize_Fields (This : in out ProgressCanvas'Class) is
   begin
      null;
      This.hasPainted := False;
      
      This.GAUGE_PAINTABLE := Paintable_Access (ProgressPaintable_Package.Create (ProgressCanvas_Access'(This'Unchecked_Access)));
      This.maxValue := 100.0;
      
      This.TEXT := This.commonStrings.LOADING;
      This.updateMyFontProcessor := MyFontProcessor_Access (UpdateMyFontProcessor_Package.Create (ProgressCanvas_Access'(This'Unchecked_Access)));
      This.myFontProcessor := This.updateMyFontProcessor;
      This.allbinaryMidlet := AllBinaryMidlet_Package.getNullInstance;
      This.value := 0.0;
      This.text_Case := This.TEXT;
      This.background := True;
      This.paintable := PaintableInterface_Access (This.GAUGE_PAINTABLE);
      This.inProgress := False;
      This.IN_GAME_PROCESSOR := Processor_Access (ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Package.Create);
      This.inGameProcessor := Processor_Package.getInstance;
      This.progressEndListener := ProgressEndListener_Access (ProgressEndListener_Package.instance);
      This.backgroundLabel := To_Unbounded_String ("Background AI Game Loading...");
      This.START_BACKGROUND := To_Unbounded_String ("startBackground");
      This.ADD_PORTION := To_Unbounded_String ("addPortion");
      This.ADD_EARLY_PORTION := To_Unbounded_String ("addEarlyPortion");
   end Initialize_Fields;


   procedure Initialize (This : in out ProgressCanvas'Class; title : Unbounded_String; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) is
      backgroundBasicColor : constant BasicColor_Access := BasicColor_Access (backgroundBasicColor_Param);
      foregroundBasicColor : constant BasicColor_Access := BasicColor_Access (foregroundBasicColor_Param);
   begin
        RunnableCanvas_Package.Initialize (This, NullCommandListener_Package.NULL_COMMAND_LISTENER, CanvasStrings_Package.getInstance.EMPTY_CHILD_NAME_LIST, False);
        Initialize_Fields (This);
        This.backgroundBasicColor := backgroundBasicColor;
        This.gauge := ABCustomGaugeItem_Package.Create (StringUtil_Package.getInstance.EMPTY_STRING, Integer (This.maxValue), 0, backgroundBasicColor, foregroundBasicColor);
   end Initialize;

   function Create (title : Unbounded_String; backgroundBasicColor_Param : access BasicColor_Package.BasicColor'Class; foregroundBasicColor_Param : access BasicColor_Package.BasicColor'Class) return ProgressCanvas_Access is
      This : constant ProgressCanvas_Access := new ProgressCanvas;
   begin
      ProgressCanvas_Package.Initialize (This.all, title, backgroundBasicColor_Param, foregroundBasicColor_Param);
      return This;
   end Create;

   procedure updateMeasurement (This : in out ProgressCanvas; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
      font : Font_Access;
   begin
        font := graphics.getFont;
        This.gauge.setHeight ((font.getHeight) + (2));
        This.myFontProcessor := MyFontProcessor_Package.getInstance;
   end updateMeasurement;

   procedure init (This : in out ProgressCanvas; gameMidlet_Param : access AllBinaryMidlet_Package.AllBinaryMidlet'Class) is
      gameMidlet : constant AllBinaryMidlet_Access := AllBinaryMidlet_Access (gameMidlet_Param);
   begin
        This.allbinaryMidlet := gameMidlet;
   end init;

   --  throws Exception
   procedure update (This : in out ProgressCanvas; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end update;

   procedure initCommands (This : in out ProgressCanvas; cmdListener_Param : access CommandListener_Package.CommandListener'Class) is
      cmdListener : constant CommandListener_Access := CommandListener_Access (cmdListener_Param);
   begin
        null;
   end initCommands;

   function getMaxValue (This : in out ProgressCanvas) return Float is
   begin
        return This.maxValue;
   end getMaxValue;

   procedure start (This : in out ProgressCanvas) is
   begin
        This.logUtil.putF (This.commonStrings.START, ProgressCanvas_Access'(This'Unchecked_Access), This.commonStrings.START_METHOD_NAME);
        ProgressCanvas'Class (This).setBackground (True);
        This.gauge.setHeight (30);
        This.gauge.setLabel (This.commonStrings.PLEASE_WAIT);
        ProgressCanvas'Class (This).setText (This.TEXT);
        ProgressCanvas'Class (This).setValue (0);
        This.inGameProcessor := Processor_Package.getInstance;
        This.paintable := PaintableInterface_Access (This.GAUGE_PAINTABLE);
        This.inProgress := True;
   end start;

   procedure startBackground (This : in out ProgressCanvas; background : Boolean) is
   begin
        This.logUtil.putF (This.commonStrings.START, ProgressCanvas_Access'(This'Unchecked_Access), This.START_BACKGROUND);
        ProgressCanvas'Class (This).setBackground (background);
        This.myFontProcessor := This.updateMyFontProcessor;
        This.gauge.setLabel (This.backgroundLabel);
        ProgressCanvas'Class (This).setText (This.TEXT);
        ProgressCanvas'Class (This).setValue (0);
        This.inGameProcessor := Processor_Package.getInstance;
        This.paintable := PaintableInterface_Access (This.GAUGE_PAINTABLE);
   end startBackground;

   procedure endActual (This : in out ProgressCanvas) is
   begin
        This.allbinaryMidlet.commandAction (GameCommandsFactory_Package.getInstance.SHOW_GAME_CANVAS, NullCanvas_Package.NULL_CANVAS);
        This.inProgress := False;
        ProgressCanvas'Class (This).inGame;
   end endActual;

   procedure inGame (This : in out ProgressCanvas) is
   begin
        This.progressEndListener.onEndEvent;
        This.inGameProcessor := This.IN_GAME_PROCESSOR;
   end inGame;

   procedure end_Id (This : in out ProgressCanvas) is
   begin
        This.logUtil.putF (This.commonStrings.START, ProgressCanvas_Access'(This'Unchecked_Access), This.commonStrings.END_METHOD_NAME);
        This.gauge.setValue (ProgressCanvas'Class (This).getMaxValue);
        ProgressCanvas'Class (This).endActual;
        This.paintable := PaintableInterface_Access (NullPaintable_Package.getInstance);
   end end_Id;

   procedure endFromInitialLazyLoadingComplete (This : in out ProgressCanvas) is
   begin
        This.progressEndListener.onEndEvent;
        This.gauge.setValue (ProgressCanvas'Class (This).getMaxValue);
        This.inGameProcessor := This.IN_GAME_PROCESSOR;
   end endFromInitialLazyLoadingComplete;

   function isInGame (This : in out ProgressCanvas) return Boolean is
   begin
        if (Java_Object_Access (This.inGameProcessor)) = (Java_Object_Access (This.IN_GAME_PROCESSOR)) then
            return True;
        end if;
        return False;
   end isInGame;

   procedure endIfPaintedSinceStart (This : in out ProgressCanvas) is
   begin
        null;
   end endIfPaintedSinceStart;

   procedure addEarlyPortion (This : in out ProgressCanvas; value : Integer; text : Unbounded_String; index : Integer) is
   begin
        ProgressCanvas'Class (This).setText (StringMaker_Package.Create.append (text).append (To_Unbounded_String (Java_Image (SmallIntegerSingletonFactory_Package.getInstance.getAt (index)))).toString);
        This.gauge.setValue ((This.gauge.getValue) + ((ProgressCanvas'Class (This).getMaxValue) / (Float (value))));
   end addEarlyPortion;

   procedure addPortion (This : in out ProgressCanvas; value : Integer; text : Unbounded_String; index : Integer) is
   begin
        ProgressCanvas'Class (This).setText (StringMaker_Package.Create.append (text).append (To_Unbounded_String (Java_Image (SmallIntegerSingletonFactory_Package.getInstance.getAt (index)))).toString);
        PreLogUtil_Package.put (This.text_Case, ProgressCanvas_Access'(This'Unchecked_Access), This.ADD_PORTION);
        This.gauge.setValue ((This.gauge.getValue) + ((ProgressCanvas'Class (This).getMaxValue) / (Float (value))));
   end addPortion;

   procedure addNormalPortion (This : in out ProgressCanvas; value : Integer; text : Unbounded_String) is
   begin
        if (This.text_Case) /= (text) then
            PreLogUtil_Package.put (text, ProgressCanvas_Access'(This'Unchecked_Access), This.ADD_PORTION);
        end if;
        ProgressCanvas'Class (This).setText (text);
        This.gauge.setValue ((This.gauge.getValue) + ((ProgressCanvas'Class (This).getMaxValue) / (Float (value))));
   end addNormalPortion;

   procedure setValue (This : in out ProgressCanvas; value : Integer) is
   begin
        This.value := Float (value);
        This.gauge.setValue (Float (value));
   end setValue;

   procedure paint (This : in out ProgressCanvas; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        This.paintable.paint (graphics);
   end paint;

   procedure paint2 (This : in out ProgressCanvas; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        This.myFontProcessor.process (graphics);
        graphics.setColor (This.backgroundBasicColor.intValue);
        graphics.fillRect (0, 0, This.displayInfo.getLastWidth, This.displayInfo.getLastHeight);
        This.gauge.paintXY (graphics, 0, 0);
        This.hasPainted := True;
   end paint2;

   procedure paintThreed (This : in out ProgressCanvas; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end paintThreed;

   function getValue (This : in out ProgressCanvas) return Float is
   begin
        return This.value;
   end getValue;

   procedure setText (This : in out ProgressCanvas; text : Unbounded_String) is
   begin
        This.text_Case := text;
   end setText;

   function getText (This : in out ProgressCanvas) return Unbounded_String is
   begin
        return This.text_Case;
   end getText;

   procedure setBackground (This : in out ProgressCanvas; background : Boolean) is
   begin
        This.background := background;
   end setBackground;

   function isBackground (This : in out ProgressCanvas) return Boolean is
   begin
        return This.background;
   end isBackground;

end org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;


with javax.microedition.lcdui.CommandListener_Package; use javax.microedition.lcdui.CommandListener_Package;
with javax.microedition.lcdui.Font_Package; use javax.microedition.lcdui.Font_Package;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with javax.microedition.lcdui.NullCanvas_Package; use javax.microedition.lcdui.NullCanvas_Package;
with javax.microedition.lcdui.NullCommandListener_Package; use javax.microedition.lcdui.NullCommandListener_Package;
with org.allbinary.canvas.Processor_Package; use org.allbinary.canvas.Processor_Package;
with org.allbinary.canvas.RunnableCanvas_Package; use org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.game.commands.GameCommandsFactory_Package; use org.allbinary.game.commands.GameCommandsFactory_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColor_Package_References;
with org.allbinary.graphics.displayable.CanvasStrings_Package; use org.allbinary.graphics.displayable.CanvasStrings_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package; use org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package_References;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package; use org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.graphics.font.UpdateMyFontProcessor_Package; use org.allbinary.graphics.font.UpdateMyFontProcessor_Package;
with org.allbinary.graphics.form.item.ABCustomGaugeItem_Package; use org.allbinary.graphics.form.item.ABCustomGaugeItem_Package;
with org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References;
with org.allbinary.graphics.paint.NullPaintable_Package; use org.allbinary.graphics.paint.NullPaintable_Package;
with org.allbinary.graphics.paint.Paintable_Package; use org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.graphics.paint.Paintable_Package_References;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.logic.math.SmallIntegerSingletonFactory_Package; use org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package; use org.allbinary.midlet.AllBinaryMidlet_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package_References;
with org.allbinary.thread.PathFindingThreadPool_Package; use org.allbinary.thread.PathFindingThreadPool_Package;
with org.allbinary.thread.ThreadPool_Package; use org.allbinary.thread.ThreadPool_Package;
with org.allbinary.thread.ThreadPool_Package_References;
with org.allbinary.graphics.canvas.transition.progress.ProgressPaintable_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressPaintable_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References;
with org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.logic.ABSystemWrapper_Package;
with org.allbinary.util.BasicArrayList_Package;
with javax.microedition.lcdui.Canvas_Package;
with javax.microedition.lcdui.Command_Package;
with org.allbinary.string_Id.CommonLabels_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with javax.microedition.midlet.MIDlet_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.logic.NullUtil_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressPaintable_Package;
with org.allbinary.thread.RunnableInterface_Package;
with org.allbinary.logic.StdUtil_Package;
with org.allbinary.thread.ThreadObjectUtil_Package;
with org.allbinary.thread.ThreadPoolStrings_Package;
with org.allbinary.time.TimeDelayHelper_Package;
with org.allbinary.TsUtil_Package;

package body org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Package is

   package Font_Package renames Standard.javax.microedition.lcdui.Font_Package;
   package NullCanvas_Package renames Standard.javax.microedition.lcdui.NullCanvas_Package;
   package NullCommandListener_Package renames Standard.javax.microedition.lcdui.NullCommandListener_Package;
   package GameCommandsFactory_Package renames Standard.org.allbinary.game.commands.GameCommandsFactory_Package;
   package CanvasStrings_Package renames Standard.org.allbinary.graphics.displayable.CanvasStrings_Package;
   package UpdateMyFontProcessor_Package renames Standard.org.allbinary.graphics.font.UpdateMyFontProcessor_Package;
   package NullPaintable_Package renames Standard.org.allbinary.graphics.paint.NullPaintable_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package SmallIntegerSingletonFactory_Package renames Standard.org.allbinary.logic.math.SmallIntegerSingletonFactory_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package PathFindingThreadPool_Package renames Standard.org.allbinary.thread.PathFindingThreadPool_Package;
   subtype BasicColor_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access;
   function "=" (Left, Right : BasicColor_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype MyFontProcessor_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access;
   function "=" (Left, Right : MyFontProcessor_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array;
   function "=" (Left, Right : MyFontProcessor_Access_Array) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access_Array is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access_Array;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype MyFontProcessor_Access_Array_Access_Array_Access is org.allbinary.graphics.font.MyFontProcessor_Package_References.MyFontProcessor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MyFontProcessor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.font.MyFontProcessor_Package_References."=";
   subtype ABCustomGaugeItem_Access is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access;
   function "=" (Left, Right : ABCustomGaugeItem_Access) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype ABCustomGaugeItem_Access_Array is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access_Array;
   function "=" (Left, Right : ABCustomGaugeItem_Access_Array) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype ABCustomGaugeItem_Access_Array_Access is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access_Array_Access;
   function "=" (Left, Right : ABCustomGaugeItem_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype ABCustomGaugeItem_Access_Array_Access_Array is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access_Array_Access_Array;
   function "=" (Left, Right : ABCustomGaugeItem_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype ABCustomGaugeItem_Access_Array_Access_Array_Access is org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References.ABCustomGaugeItem_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ABCustomGaugeItem_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.item.ABCustomGaugeItem_Package_References."=";
   subtype Paintable_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access;
   function "=" (Left, Right : Paintable_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array;
   function "=" (Left, Right : Paintable_Access_Array) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access;
   function "=" (Left, Right : Paintable_Access_Array_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access_Array is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access_Array;
   function "=" (Left, Right : Paintable_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access_Array_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Paintable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype AllBinaryMidlet_Access is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access;
   function "=" (Left, Right : AllBinaryMidlet_Access) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype AllBinaryMidlet_Access_Array is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access_Array;
   function "=" (Left, Right : AllBinaryMidlet_Access_Array) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype AllBinaryMidlet_Access_Array_Access is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access_Array_Access;
   function "=" (Left, Right : AllBinaryMidlet_Access_Array_Access) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype AllBinaryMidlet_Access_Array_Access_Array is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access_Array_Access_Array;
   function "=" (Left, Right : AllBinaryMidlet_Access_Array_Access_Array) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype AllBinaryMidlet_Access_Array_Access_Array_Access is org.allbinary.midlet.AllBinaryMidlet_Package_References.AllBinaryMidlet_Access_Array_Access_Array_Access;
   function "=" (Left, Right : AllBinaryMidlet_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.midlet.AllBinaryMidlet_Package_References."=";
   subtype ThreadPool_Access is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access;
   function "=" (Left, Right : ThreadPool_Access) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ThreadPool_Access_Array is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access_Array;
   function "=" (Left, Right : ThreadPool_Access_Array) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ThreadPool_Access_Array_Access is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access_Array_Access;
   function "=" (Left, Right : ThreadPool_Access_Array_Access) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ThreadPool_Access_Array_Access_Array is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access_Array_Access_Array;
   function "=" (Left, Right : ThreadPool_Access_Array_Access_Array) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ThreadPool_Access_Array_Access_Array_Access is org.allbinary.thread.ThreadPool_Package_References.ThreadPool_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ThreadPool_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.thread.ThreadPool_Package_References."=";
   subtype ProgressEndListener_Access is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access;
   function "=" (Left, Right : ProgressEndListener_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   subtype ProgressEndListener_Access_Array is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access_Array;
   function "=" (Left, Right : ProgressEndListener_Access_Array) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   subtype ProgressEndListener_Access_Array_Access is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access_Array_Access;
   function "=" (Left, Right : ProgressEndListener_Access_Array_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   subtype ProgressEndListener_Access_Array_Access_Array is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access_Array_Access_Array;
   function "=" (Left, Right : ProgressEndListener_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   subtype ProgressEndListener_Access_Array_Access_Array_Access is org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References.ProgressEndListener_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ProgressEndListener_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressEndListener_Package_References."=";
   procedure Initialize_Fields (This : in out ProgressCanvas_Anon_IN_GAME_PROCESSOR_1'Class) is
   begin
      null;
      
   end Initialize_Fields;

    
   procedure Initialize (This : in out ProgressCanvas_Anon_IN_GAME_PROCESSOR_1'Class) is
   begin
            Processor_Package.Initialize (This);
            Initialize_Fields (This);
            This.pathFindingThreadPool := PathFindingThreadPool_Package.getInstance;
   end Initialize;

   function Create return ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Access is
      This : constant ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Access := new ProgressCanvas_Anon_IN_GAME_PROCESSOR_1;
   begin
      ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Package.Initialize (This.all);
      return This;
   end Create;
    
   --  throws Exception
   procedure process (This : in out ProgressCanvas_Anon_IN_GAME_PROCESSOR_1) is
   begin
            This.pathFindingThreadPool.runAPriorityTask;
   end process;

end org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Anon_IN_GAME_PROCESSOR_1_Package;


