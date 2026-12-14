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


with org.allbinary.game.score.displayable.HighScoreTextBox_Package; use org.allbinary.game.score.displayable.HighScoreTextBox_Package;
with org.allbinary.game.score.displayable.HighScoreTextBox_Package_References;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.graphics.form.item.ABTextFieldItem_Package;
with org.allbinary.graphics.form.item.ABTextItem_Package;
with org.allbinary.logic.system.security.licensing.AbeClientInformationInterface_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.graphics.displayable.CanvasStrings_Package;
with javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.CommandListener_Package;
with org.allbinary.graphics.form.item.CustomCustomItem_Package;
with org.allbinary.graphics.form.item.CustomTextBox_Package;
with javax.microedition.lcdui.Displayable_Package;
with javax.microedition.lcdui.Font_Package;
with org.allbinary.game.displayable.canvas.GameCommandCanvas_Package;
with org.allbinary.game.GameInfo_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.score.HighScore_Package;
with org.allbinary.game.score.displayable.HighScoreUtil_Package;
with org.allbinary.game.score.HighScores_Package;
with org.allbinary.game.score.HighScoresFactoryInterface_Package;
with org.allbinary.game.score.HighScoresHelperBaseInterface_Package;
with org.allbinary.game.score.HighScoresResultsListener_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.InputFactory_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.canvas.Processor_Package;
with org.allbinary.game.input.event.RawKeyEventListener_Package;
with org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.input.event.VirtualKeyboardEventHandler_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package; pragma Elaborate (org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package is

   package ProgressCanvasFactory_Package renames Standard.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package;
   package LogUtil_Package renames Standard.org.allbinary.logic.communication.log.LogUtil_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype HighScoreTextBox_Access is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access;
   function "=" (Left, Right : HighScoreTextBox_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoreTextBox_Package_References."=";
   subtype HighScoreTextBox_Access_Array is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access_Array;
   function "=" (Left, Right : HighScoreTextBox_Access_Array) return Boolean renames org.allbinary.game.score.displayable.HighScoreTextBox_Package_References."=";
   subtype HighScoreTextBox_Access_Array_Access is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access_Array_Access;
   function "=" (Left, Right : HighScoreTextBox_Access_Array_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoreTextBox_Package_References."=";
   subtype HighScoreTextBox_Access_Array_Access_Array is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access_Array_Access_Array;
   function "=" (Left, Right : HighScoreTextBox_Access_Array_Access_Array) return Boolean renames org.allbinary.game.score.displayable.HighScoreTextBox_Package_References."=";
   subtype HighScoreTextBox_Access_Array_Access_Array_Access is org.allbinary.game.score.displayable.HighScoreTextBox_Package_References.HighScoreTextBox_Access_Array_Access_Array_Access;
   function "=" (Left, Right : HighScoreTextBox_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoreTextBox_Package_References."=";
   subtype ProgressCanvas_Access is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access;
   function "=" (Left, Right : ProgressCanvas_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References."=";
   subtype ProgressCanvas_Access_Array is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access_Array;
   function "=" (Left, Right : ProgressCanvas_Access_Array) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References."=";
   subtype ProgressCanvas_Access_Array_Access is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access_Array_Access;
   function "=" (Left, Right : ProgressCanvas_Access_Array_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References."=";
   subtype ProgressCanvas_Access_Array_Access_Array is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access_Array_Access_Array;
   function "=" (Left, Right : ProgressCanvas_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References."=";
   subtype ProgressCanvas_Access_Array_Access_Array_Access is org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References.ProgressCanvas_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ProgressCanvas_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.canvas.transition.progress.ProgressCanvas_Package_References."=";
   procedure Initialize_Fields (This : in out SaveHighScoreRunnable'Class) is
   begin
      null;
      This.progressCanvas := ProgressCanvasFactory_Package.getInstance;
      
      
   end Initialize_Fields;


   procedure Initialize (This : in out SaveHighScoreRunnable'Class; isLast : Boolean; textBox_Param : access HighScoreTextBox_Package.HighScoreTextBox'Class) is
      textBox : constant HighScoreTextBox_Access := HighScoreTextBox_Access (textBox_Param);
   begin
      Initialize_Fields (This);
        This.isLast := isLast;
        This.textBox := textBox;
   end Initialize;

   function Create (isLast : Boolean; textBox_Param : access HighScoreTextBox_Package.HighScoreTextBox'Class) return SaveHighScoreRunnable_Access is
      This : constant SaveHighScoreRunnable_Access := new SaveHighScoreRunnable;
   begin
      SaveHighScoreRunnable_Package.Initialize (This.all, isLast, textBox_Param);
      return This;
   end Create;

   procedure run (This : in out SaveHighScoreRunnable) is
      logUtil : LogUtil_Access;
      commonStrings : CommonStrings_Access;
   begin
        logUtil := LogUtil_Package.getInstance;
        begin
            if This.isLast then
                This.textBox.submit;
            else
                This.textBox.saveHighScore;
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            logUtil.put (commonStrings.EXCEPTION_Id, SaveHighScoreRunnable_Access'(This'Unchecked_Access), To_Unbounded_String ("run"), e);
            This.progressCanvas.end_Id;
                end;
        end;
   end run;

end org.allbinary.game.displayable.canvas.SaveHighScoreRunnable_Package;


