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


with org.allbinary.canvas.Processor_Package; use org.allbinary.canvas.Processor_Package;
with org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package; use org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package;
with org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.game.graphics.hud.BasicHud_Package;
with org.allbinary.util.CircularIndexUtil_Package;
with org.allbinary.graphics.CustomGPoint_Package;
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.game.ag.layer.hud.basic.notification.GameNotification_Package;
with org.allbinary.game.layer.hud.event.GameNotificationEvent_Package;
with org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud_Package;
with org.allbinary.game.layer.hud.event.GameNotificationListenerInterface_Package;
with org.allbinary.time.GameTickTimeDelayHelper_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package;
with org.allbinary.time.TimeDelayHelper_Package;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.canvas.Processor_Package; pragma Elaborate (org.allbinary.canvas.Processor_Package);

package body org.allbinary.game.ag.layer.hud.basic.NextUnremoveableProcessor_Package is

   subtype PlayerGameNotificationHud_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access;
   function "=" (Left, Right : PlayerGameNotificationHud_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   subtype PlayerGameNotificationHud_Access_Array is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array;
   function "=" (Left, Right : PlayerGameNotificationHud_Access_Array) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   subtype PlayerGameNotificationHud_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access;
   function "=" (Left, Right : PlayerGameNotificationHud_Access_Array_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   subtype PlayerGameNotificationHud_Access_Array_Access_Array is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access_Array;
   function "=" (Left, Right : PlayerGameNotificationHud_Access_Array_Access_Array) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   subtype PlayerGameNotificationHud_Access_Array_Access_Array_Access is org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References.PlayerGameNotificationHud_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PlayerGameNotificationHud_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud_Package_References."=";
   procedure Initialize_Fields (This : in out NextUnremoveableProcessor'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out NextUnremoveableProcessor'Class; updateMeasurementProcessor_Param : access PlayerGameNotificationHud_Package.PlayerGameNotificationHud'Class) is
      updateMeasurementProcessor : constant PlayerGameNotificationHud_Access := PlayerGameNotificationHud_Access (updateMeasurementProcessor_Param);
   begin
      Processor_Package.Initialize (This);
      Initialize_Fields (This);
        This.updateMeasurementProcessor := updateMeasurementProcessor;
   end Initialize;

   function Create (updateMeasurementProcessor_Param : access PlayerGameNotificationHud_Package.PlayerGameNotificationHud'Class) return NextUnremoveableProcessor_Access is
      This : constant NextUnremoveableProcessor_Access := new NextUnremoveableProcessor;
   begin
      NextUnremoveableProcessor_Package.Initialize (This.all, updateMeasurementProcessor_Param);
      return This;
   end Create;

   --  throws Exception
   procedure process (This : in out NextUnremoveableProcessor) is
   begin
        This.updateMeasurementProcessor.setNextUnremoveableProcess;
   end process;

end org.allbinary.game.ag.layer.hud.basic.NextUnremoveableProcessor_Package;


