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


with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.graphics.form.ScrollSelectionForm_Package; use org.allbinary.graphics.form.ScrollSelectionForm_Package;
with org.allbinary.input.motion.gesture.observer.MotionGestureEvent_Package; use org.allbinary.input.motion.gesture.observer.MotionGestureEvent_Package;
with org.allbinary.time.TimeDelayHelper_Package; use org.allbinary.time.TimeDelayHelper_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.displayable.canvas.GameCommandCanvas_Package; use org.allbinary.game.displayable.canvas.GameCommandCanvas_Package;
with org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References;
with org.allbinary.graphics.form.ABCustomForm_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package;
with org.allbinary.game.displayable.canvas.BasicMenuInputProcessor_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.graphics.displayable.CanvasStrings_Package;
with javax.microedition.lcdui.CommandListener_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.graphics.form.CustomDisplayable_Package;
with org.allbinary.graphics.form.CustomScreen_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEvent_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEventListener_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.input.event.DownGameKeyEventHandler_Package;
with org.allbinary.game.input.event.DownGameKeyEventHandlerBase_Package;
with org.allbinary.game.displayable.canvas.GameCommandCanvas_Package;
with org.allbinary.game.input.GameInput_Package;
with org.allbinary.game.input.GameInputStrings_Package;
with org.allbinary.game.input.event.GameKeyEventFactory_Package;
with org.allbinary.game.input.GameKeyEventSourceInterface_Package;
with org.allbinary.game.input.GameKeyFactory_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.input.mapping.InputMapping_Package;
with org.allbinary.game.input.mapping.InputToGameKeyMapping_Package;
with org.allbinary.graphics.form.ItemIndexPaintable_Package;
with org.allbinary.game.input.LocalPlayerInputIdFactory_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.game.displayable.canvas.MenuListener_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.graphics.form.PaintableForm_Package;
with org.allbinary.game.input.PlayerGameInput_Package;
with org.allbinary.canvas.Processor_Package;
with org.allbinary.graphics.Rectangle_Package;
with org.allbinary.game.displayable.RepaintBehavior_Package;
with org.allbinary.game.input.event.UpGameKeyEventHandler_Package;
with org.allbinary.game.input.event.UpGameKeyEventHandlerBase_Package;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.game.displayable.canvas.CommandFormInputProcessor_Package; pragma Elaborate (org.allbinary.game.displayable.canvas.CommandFormInputProcessor_Package);
with org.allbinary.time.TimeDelayHelper_Package; pragma Elaborate (org.allbinary.time.TimeDelayHelper_Package);

package body org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor_Package is

   subtype GameCommandCanvas_Access is org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References.GameCommandCanvas_Access;
   function "=" (Left, Right : GameCommandCanvas_Access) return Boolean renames org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References."=";
   subtype GameCommandCanvas_Access_Array is org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References.GameCommandCanvas_Access_Array;
   function "=" (Left, Right : GameCommandCanvas_Access_Array) return Boolean renames org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References."=";
   subtype GameCommandCanvas_Access_Array_Access is org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References.GameCommandCanvas_Access_Array_Access;
   function "=" (Left, Right : GameCommandCanvas_Access_Array_Access) return Boolean renames org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References."=";
   subtype GameCommandCanvas_Access_Array_Access_Array is org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References.GameCommandCanvas_Access_Array_Access_Array;
   function "=" (Left, Right : GameCommandCanvas_Access_Array_Access_Array) return Boolean renames org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References."=";
   subtype GameCommandCanvas_Access_Array_Access_Array_Access is org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References.GameCommandCanvas_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GameCommandCanvas_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.displayable.canvas.GameCommandCanvas_Package_References."=";
   procedure Initialize_Fields (This : in out ImmediateCommandFormInputProcessor'Class) is
   begin
      null;
      This.timeHelper := TimeDelayHelper_Package.Create (25);
      
   end Initialize_Fields;


   procedure Initialize (This : in out ImmediateCommandFormInputProcessor'Class; gameKeyEventList_Param : access BasicArrayList_Package.BasicArrayList'Class; playerInputId : Integer; gameCommandCanvas_Param : access GameCommandCanvas_Package.GameCommandCanvas'Class; form_Param : access ScrollSelectionForm_Package.ScrollSelectionForm'Class) is
      gameKeyEventList : constant BasicArrayList_Access := BasicArrayList_Access (gameKeyEventList_Param);
      gameCommandCanvas : constant GameCommandCanvas_Access := GameCommandCanvas_Access (gameCommandCanvas_Param);
      form : constant ScrollSelectionForm_Access := ScrollSelectionForm_Access (form_Param);
   begin
        CommandFormInputProcessor_Package.Initialize (This, gameKeyEventList, playerInputId, gameCommandCanvas, form);
        Initialize_Fields (This);
        This.gameCommandCanvas := gameCommandCanvas;
   end Initialize;

   function Create (gameKeyEventList_Param : access BasicArrayList_Package.BasicArrayList'Class; playerInputId : Integer; gameCommandCanvas_Param : access GameCommandCanvas_Package.GameCommandCanvas'Class; form_Param : access ScrollSelectionForm_Package.ScrollSelectionForm'Class) return ImmediateCommandFormInputProcessor_Access is
      This : constant ImmediateCommandFormInputProcessor_Access := new ImmediateCommandFormInputProcessor;
   begin
      ImmediateCommandFormInputProcessor_Package.Initialize (This.all, gameKeyEventList_Param, playerInputId, gameCommandCanvas_Param, form_Param);
      return This;
   end Create;

   procedure onPressGameKeyEvent (This : in out ImmediateCommandFormInputProcessor; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class) is
      gameKeyEvent : constant GameKeyEvent_Access := GameKeyEvent_Access (gameKeyEvent_Param);
   begin
        begin
            CommandFormInputProcessor_Package.CommandFormInputProcessor (This).onPressGameKeyEvent (gameKeyEvent);
            if This.timeHelper.isTimeTNT then
                declare Java_Result renames ImmediateCommandFormInputProcessor'Class (This).processInputList; pragma Unreferenced (Java_Result); begin null; end;
                This.gameCommandCanvas.repaintBehavior.onChangeRepaint (ImmediateCommandFormInputProcessor'Class (This).getCanvas);
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, ImmediateCommandFormInputProcessor_Access'(This'Unchecked_Access), This.gameInputStrings.ON_PRESS_GAME_KEY, e);
                end;
        end;
   end onPressGameKeyEvent;

   procedure onDownGameKeyEvent (This : in out ImmediateCommandFormInputProcessor; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class) is
      gameKeyEvent : constant GameKeyEvent_Access := GameKeyEvent_Access (gameKeyEvent_Param);
   begin
        begin
            CommandFormInputProcessor_Package.CommandFormInputProcessor (This).onDownGameKeyEvent (gameKeyEvent);
            if This.timeHelper.isTimeTNT then
                declare Java_Result renames ImmediateCommandFormInputProcessor'Class (This).processInputList; pragma Unreferenced (Java_Result); begin null; end;
                This.gameCommandCanvas.repaintBehavior.onChangeRepaint (ImmediateCommandFormInputProcessor'Class (This).getCanvas);
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, ImmediateCommandFormInputProcessor_Access'(This'Unchecked_Access), This.gameInputStrings.ON_DOWN_GAME_KEY, e);
                end;
        end;
   end onDownGameKeyEvent;

   procedure onUpGameKeyEvent (This : in out ImmediateCommandFormInputProcessor; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class) is
      gameKeyEvent : constant GameKeyEvent_Access := GameKeyEvent_Access (gameKeyEvent_Param);
   begin
        begin
            CommandFormInputProcessor_Package.CommandFormInputProcessor (This).onUpGameKeyEvent (gameKeyEvent);
            if This.timeHelper.isTimeTNT then
                declare Java_Result renames ImmediateCommandFormInputProcessor'Class (This).processInputList; pragma Unreferenced (Java_Result); begin null; end;
                This.gameCommandCanvas.repaintBehavior.onChangeRepaint (ImmediateCommandFormInputProcessor'Class (This).getCanvas);
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, ImmediateCommandFormInputProcessor_Access'(This'Unchecked_Access), This.gameInputStrings.ON_UP_GAME_KEY, e);
                end;
        end;
   end onUpGameKeyEvent;

   procedure onMotionGestureEvent (This : in out ImmediateCommandFormInputProcessor; motionGestureEvent_Param : access MotionGestureEvent_Package.MotionGestureEvent'Class) is
      motionGestureEvent : constant MotionGestureEvent_Access := MotionGestureEvent_Access (motionGestureEvent_Param);
   begin
        begin
            CommandFormInputProcessor_Package.CommandFormInputProcessor (This).onMotionGestureEvent (motionGestureEvent);
            if This.timeHelper.isTimeTNT then
                declare Java_Result renames ImmediateCommandFormInputProcessor'Class (This).processInputList; pragma Unreferenced (Java_Result); begin null; end;
                This.gameCommandCanvas.repaintBehavior.onChangeRepaint (ImmediateCommandFormInputProcessor'Class (This).getCanvas);
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, ImmediateCommandFormInputProcessor_Access'(This'Unchecked_Access), To_Unbounded_String ("onMotionGestureEvent"), e);
                end;
        end;
   end onMotionGestureEvent;

end org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor_Package;


