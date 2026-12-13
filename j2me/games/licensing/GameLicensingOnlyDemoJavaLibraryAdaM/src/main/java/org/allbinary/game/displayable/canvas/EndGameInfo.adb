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


with org.allbinary.game.GameInfo_Package; use org.allbinary.game.GameInfo_Package;
with org.allbinary.game.GameInfo_Package_References;
with org.allbinary.graphics.displayable.MyCanvas_Package; use org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package_References;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.graphics.displayable.CanvasStrings_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.GameInfoData_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.game.displayable.canvas.EndGameInfo_Package is

   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype GameInfo_Access is org.allbinary.game.GameInfo_Package_References.GameInfo_Access;
   function "=" (Left, Right : GameInfo_Access) return Boolean renames org.allbinary.game.GameInfo_Package_References."=";
   subtype GameInfo_Access_Array is org.allbinary.game.GameInfo_Package_References.GameInfo_Access_Array;
   function "=" (Left, Right : GameInfo_Access_Array) return Boolean renames org.allbinary.game.GameInfo_Package_References."=";
   subtype GameInfo_Access_Array_Access is org.allbinary.game.GameInfo_Package_References.GameInfo_Access_Array_Access;
   function "=" (Left, Right : GameInfo_Access_Array_Access) return Boolean renames org.allbinary.game.GameInfo_Package_References."=";
   subtype GameInfo_Access_Array_Access_Array is org.allbinary.game.GameInfo_Package_References.GameInfo_Access_Array_Access_Array;
   function "=" (Left, Right : GameInfo_Access_Array_Access_Array) return Boolean renames org.allbinary.game.GameInfo_Package_References."=";
   subtype GameInfo_Access_Array_Access_Array_Access is org.allbinary.game.GameInfo_Package_References.GameInfo_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GameInfo_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.GameInfo_Package_References."=";
   subtype MyCanvas_Access is org.allbinary.graphics.displayable.MyCanvas_Package_References.MyCanvas_Access;
   function "=" (Left, Right : MyCanvas_Access) return Boolean renames org.allbinary.graphics.displayable.MyCanvas_Package_References."=";
   subtype MyCanvas_Access_Array is org.allbinary.graphics.displayable.MyCanvas_Package_References.MyCanvas_Access_Array;
   function "=" (Left, Right : MyCanvas_Access_Array) return Boolean renames org.allbinary.graphics.displayable.MyCanvas_Package_References."=";
   subtype MyCanvas_Access_Array_Access is org.allbinary.graphics.displayable.MyCanvas_Package_References.MyCanvas_Access_Array_Access;
   function "=" (Left, Right : MyCanvas_Access_Array_Access) return Boolean renames org.allbinary.graphics.displayable.MyCanvas_Package_References."=";
   subtype MyCanvas_Access_Array_Access_Array is org.allbinary.graphics.displayable.MyCanvas_Package_References.MyCanvas_Access_Array_Access_Array;
   function "=" (Left, Right : MyCanvas_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.displayable.MyCanvas_Package_References."=";
   subtype MyCanvas_Access_Array_Access_Array_Access is org.allbinary.graphics.displayable.MyCanvas_Package_References.MyCanvas_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MyCanvas_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.displayable.MyCanvas_Package_References."=";
   procedure Initialize_Fields (This : in out EndGameInfo'Class) is
   begin
      null;
      This.NORMAL_GAME_OVER_WIN := To_Unbounded_String ("You Won");
      This.TEASER_DEMO_GAME_END_LAST_LEVEL := To_Unbounded_String ("End of Demo.");
      This.TEASER_DEMO_GAME_END := To_Unbounded_String ("Demo Game Over.");
      This.gameOverStr := StringUtil_Package.getInstance.EMPTY_STRING;
      This.winStr := This.gameOverStr;
   end Initialize_Fields;

   procedure Initialize (This : in out EndGameInfo'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return EndGameInfo_Access is
      This : constant EndGameInfo_Access := new EndGameInfo;
   begin
      EndGameInfo_Package.Initialize (This.all);
      return This;
   end Create;


   procedure update (This : in out EndGameInfo; gameInfo_Param : access GameInfo_Package.GameInfo'Class; myCanvas_Param : access MyCanvas_Package.MyCanvas'Class) is
      gameInfo : constant GameInfo_Access := GameInfo_Access (gameInfo_Param);
      myCanvas : constant MyCanvas_Access := MyCanvas_Access (myCanvas_Param);
   begin
        if gameInfo.isLastLevel then
            EndGameInfo'Class (This).setWinStr (This.TEASER_DEMO_GAME_END_LAST_LEVEL);
            EndGameInfo'Class (This).setGameOverStr (This.TEASER_DEMO_GAME_END_LAST_LEVEL);
        else
            EndGameInfo'Class (This).setWinStr (This.NORMAL_GAME_OVER_WIN);
            EndGameInfo'Class (This).setGameOverStr (This.TEASER_DEMO_GAME_END);
        end if;
   end update;

   function getGameOverStr (This : in out EndGameInfo) return Unbounded_String is
   begin
        return This.gameOverStr;
   end getGameOverStr;

   procedure setGameOverStr (This : in out EndGameInfo; gameOverStr : Unbounded_String) is
   begin
        This.gameOverStr := gameOverStr;
   end setGameOverStr;

   function getWinStr (This : in out EndGameInfo) return Unbounded_String is
   begin
        return This.winStr;
   end getWinStr;

   procedure setWinStr (This : in out EndGameInfo; winStr : Unbounded_String) is
   begin
        This.winStr := winStr;
   end setWinStr;

end org.allbinary.game.displayable.canvas.EndGameInfo_Package;


