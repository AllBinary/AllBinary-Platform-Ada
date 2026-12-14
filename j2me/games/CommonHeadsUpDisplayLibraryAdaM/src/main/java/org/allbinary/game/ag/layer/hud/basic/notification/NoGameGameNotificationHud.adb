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


with org.allbinary.game.graphics.hud.BasicHudFactory_Package; use org.allbinary.game.graphics.hud.BasicHudFactory_Package;
with org.allbinary.graphics.color.BasicColorFactory_Package; use org.allbinary.graphics.color.BasicColorFactory_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.game.graphics.hud.BasicHud_Package;
with org.allbinary.game.layer.hud.event.GameNotificationEvent_Package;
with org.allbinary.game.layer.hud.event.GameNotificationListenerInterface_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud_Package; pragma Elaborate (org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud_Package);
with org.allbinary.game.graphics.hud.BasicHudFactory_Package; pragma Elaborate (org.allbinary.game.graphics.hud.BasicHudFactory_Package);
with org.allbinary.graphics.color.BasicColorFactory_Package; pragma Elaborate (org.allbinary.graphics.color.BasicColorFactory_Package);

package body org.allbinary.game.ag.layer.hud.basic.notification.NoGameGameNotificationHud_Package is

   package BasicHudFactory_Package renames Standard.org.allbinary.game.graphics.hud.BasicHudFactory_Package;
   package BasicColorFactory_Package renames Standard.org.allbinary.graphics.color.BasicColorFactory_Package;
   procedure Initialize_Fields (This : in out NoGameGameNotificationHud'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out NoGameGameNotificationHud'Class) is
   begin
        GameNotificationHud_Package.Initialize (This, BasicHudFactory_Package.getInstance.TOPCENTER, BasicHudFactory_Package.getInstance.HORIZONTAL, 2, BasicColorFactory_Package.getInstance.RED);
        This.updateMaxWidth := 40;
        This.updateMaxHeight := 14;
   end Initialize;

   function Create return NoGameGameNotificationHud_Access is
      This : constant NoGameGameNotificationHud_Access := new NoGameGameNotificationHud;
   begin
      NoGameGameNotificationHud_Package.Initialize (This.all);
      return This;
   end Create;

end org.allbinary.game.ag.layer.hud.basic.notification.NoGameGameNotificationHud_Package;


