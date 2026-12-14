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


with org.allbinary.J2MEUtil_Package; use org.allbinary.J2MEUtil_Package;
with org.allbinary.logic.ABSystemWrapper_Package; use org.allbinary.logic.ABSystemWrapper_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.thread.ARunnable_Package; use org.allbinary.thread.ARunnable_Package;
with org.allbinary.game.score.displayable.HighScoresCanvas_Package; use org.allbinary.game.score.displayable.HighScoresCanvas_Package;
with org.allbinary.game.score.displayable.HighScoresCanvas_Package_References;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.game.layer.AllBinaryGameLayerManager_Package;
with org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.game.paint.ColorFillBasePaintable_Package;
with javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.CommandListener_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.displayable.canvas.GameCommandCanvas_Package;
with org.allbinary.game.GameInfo_Package;
with org.allbinary.game.input.GameInput_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.score.HighScoreCommandsBaseFactory_Package;
with org.allbinary.game.score.HighScoreCommandsFactory_Package;
with org.allbinary.game.score.HighScores_Package;
with org.allbinary.game.score.displayable.HighScoresCanvas_Package;
with org.allbinary.game.score.HighScoresCanvasInputProcessor_Package;
with org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface_Package;
with org.allbinary.game.score.HighScoresFactoryInterface_Package;
with org.allbinary.game.score.HighScoresHelperBase_Package;
with org.allbinary.game.score.HighScoresPaintable_Package;
with org.allbinary.game.score.HighScoresResultsListener_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.layer.event.LayerManagerEvent_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.game.input.PlayerGameInput_Package;
with org.allbinary.game.input.PlayerGameInputCompositeInterface_Package;
with org.allbinary.game.displayable.RepaintBehavior_Package;
with org.allbinary.graphics.paint.SimpleTextPaintable_Package;
with org.allbinary.J2MEUtil_Package; pragma Elaborate (org.allbinary.J2MEUtil_Package);
with org.allbinary.logic.ABSystemWrapper_Package; pragma Elaborate (org.allbinary.logic.ABSystemWrapper_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);
with org.allbinary.thread.ARunnable_Package; pragma Elaborate (org.allbinary.thread.ARunnable_Package);

package body org.allbinary.game.score.displayable.HighScoreRunnable_Package is

   package J2MEUtil_Package renames Standard.org.allbinary.J2MEUtil_Package;
   package ABSystemWrapper_Package renames Standard.org.allbinary.logic.ABSystemWrapper_Package;
   package LogUtil_Package renames Standard.org.allbinary.logic.communication.log.LogUtil_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype HighScoresCanvas_Access is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access;
   function "=" (Left, Right : HighScoresCanvas_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoresCanvas_Package_References."=";
   subtype HighScoresCanvas_Access_Array is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access_Array;
   function "=" (Left, Right : HighScoresCanvas_Access_Array) return Boolean renames org.allbinary.game.score.displayable.HighScoresCanvas_Package_References."=";
   subtype HighScoresCanvas_Access_Array_Access is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access_Array_Access;
   function "=" (Left, Right : HighScoresCanvas_Access_Array_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoresCanvas_Package_References."=";
   subtype HighScoresCanvas_Access_Array_Access_Array is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access_Array_Access_Array;
   function "=" (Left, Right : HighScoresCanvas_Access_Array_Access_Array) return Boolean renames org.allbinary.game.score.displayable.HighScoresCanvas_Package_References."=";
   subtype HighScoresCanvas_Access_Array_Access_Array_Access is org.allbinary.game.score.displayable.HighScoresCanvas_Package_References.HighScoresCanvas_Access_Array_Access_Array_Access;
   function "=" (Left, Right : HighScoresCanvas_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.score.displayable.HighScoresCanvas_Package_References."=";
   procedure Initialize_Fields (This : in out HighScoreRunnable'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out HighScoreRunnable'Class; highScoresCanvas_Param : access HighScoresCanvas_Package.HighScoresCanvas'Class) is
      highScoresCanvas : constant HighScoresCanvas_Access := HighScoresCanvas_Access (highScoresCanvas_Param);
   begin
      ARunnable_Package.Initialize (This);
      Initialize_Fields (This);
        This.highScoresCanvas := highScoresCanvas;
   end Initialize;

   function Create (highScoresCanvas_Param : access HighScoresCanvas_Package.HighScoresCanvas'Class) return HighScoreRunnable_Access is
      This : constant HighScoreRunnable_Access := new HighScoreRunnable;
   begin
      HighScoreRunnable_Package.Initialize (This.all, highScoresCanvas_Param);
      return This;
   end Create;

   procedure run (This : in out HighScoreRunnable) is
      commonStrings : CommonStrings_Access;
      logUtil : LogUtil_Access;
      highScoresCanvas : HighScoresCanvas_Access;
      isHTML : Boolean;
      stringMaker : StringMaker_Access;
      systemWrapper : ABSystemWrapper_Access;
      currentTimeMillis : Long_Long_Integer;
   begin
        commonStrings := CommonStrings_Package.getInstance;
        logUtil := LogUtil_Package.getInstance;
        highScoresCanvas := This.highScoresCanvas;
        begin
            isHTML := J2MEUtil_Package.isHTML;
            if not (isHTML) then
                while not (highScoresCanvas.hasPainted) loop
                    null;
                end loop;
                highScoresCanvas.hasPainted := False;
            end if;
            stringMaker := StringMaker_Package.Create;
            systemWrapper := ABSystemWrapper_Package.getInstance;
            currentTimeMillis := systemWrapper.currentTimeMillis;
            logUtil.putF (stringMaker.append (To_Unbounded_String ("HighScoresCanvas - Request repaint to be sure: ")).appendlong (currentTimeMillis).toString, HighScoreRunnable_Access'(This'Unchecked_Access), commonStrings.RUN);
            highScoresCanvas.repaintBehavior.onChangeRepaint (highScoresCanvas);
            if not (isHTML) then
                while not (highScoresCanvas.hasPainted) loop
                    null;
                end loop;
            end if;
            stringMaker.delete (0, stringMaker.length);
            logUtil.putF (stringMaker.append (To_Unbounded_String ("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ")).appendlong (currentTimeMillis).toString, HighScoreRunnable_Access'(This'Unchecked_Access), commonStrings.RUN);
            highScoresCanvas.executeUpdate;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            logUtil.put (commonStrings.EXCEPTION_Id, HighScoreRunnable_Access'(This'Unchecked_Access), commonStrings.RUN, e);
                end;
        end;
   end run;

end org.allbinary.game.score.displayable.HighScoreRunnable_Package;


