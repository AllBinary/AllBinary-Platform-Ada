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


with org.allbinary.graphics.displayable.MyCanvas_Package; use org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package_References;
with javax.microedition.lcdui.Canvas_Package;
with org.allbinary.graphics.displayable.CanvasStrings_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.canvas.Processor_Package; pragma Elaborate (org.allbinary.canvas.Processor_Package);

package body org.allbinary.canvas.RunnableCanvasRefreshHelper_Package is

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
   procedure Initialize_Fields (This : in out RunnableCanvasRefreshHelper'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out RunnableCanvasRefreshHelper'Class; runnableCanvas_Param : access MyCanvas_Package.MyCanvas'Class) is
      runnableCanvas : constant MyCanvas_Access := MyCanvas_Access (runnableCanvas_Param);
   begin
      Processor_Package.Initialize (This);
      Initialize_Fields (This);
        This.runnableCanvas := runnableCanvas;
   end Initialize;

   function Create (runnableCanvas_Param : access MyCanvas_Package.MyCanvas'Class) return RunnableCanvasRefreshHelper_Access is
      This : constant RunnableCanvasRefreshHelper_Access := new RunnableCanvasRefreshHelper;
   begin
      RunnableCanvasRefreshHelper_Package.Initialize (This.all, runnableCanvas_Param);
      return This;
   end Create;

   procedure process (This : in out RunnableCanvasRefreshHelper) is
   begin
        This.runnableCanvas.repaint;
   end process;

end org.allbinary.canvas.RunnableCanvasRefreshHelper_Package;


