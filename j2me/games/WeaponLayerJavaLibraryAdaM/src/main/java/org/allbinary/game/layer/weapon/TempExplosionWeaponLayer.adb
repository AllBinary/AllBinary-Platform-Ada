--  Generated Code Do Not Modify


with org.allbinary.animation.Animation_Package; use org.allbinary.animation.Animation_Package;
with org.allbinary.game.combat.weapon.WeaponProperties_Package; use org.allbinary.game.combat.weapon.WeaponProperties_Package;
with org.allbinary.game.multiplayer.layer.RemoteInfo_Package; use org.allbinary.game.multiplayer.layer.RemoteInfo_Package;
with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.physics.movement.Movement_Package; use org.allbinary.physics.movement.Movement_Package;
with org.allbinary.time.GameTickTimeDelayHelperFactory_Package; use org.allbinary.time.GameTickTimeDelayHelperFactory_Package;
with org.allbinary.time.TimeDelayHelper_Package; use org.allbinary.time.TimeDelayHelper_Package;
with org.allbinary.view.ViewPositionBase_Package; use org.allbinary.view.ViewPositionBase_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.game.collision.CollidableBaseBehavior_Package;
with org.allbinary.game.layer.CollidableCompositeLayer_Package;
with org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior_Package;
with org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer_Package;
with org.allbinary.game.collision.CollidableInterfaceCompositeInterface_Package;
with org.allbinary.game.layer.weapon.CollidableWeaponBehavior_Package;
with org.allbinary.game.collision.CollisionHelper_Package;
with org.allbinary.game.collision.CollisionType_Package;
with javax.microedition.khronos.opengles.GL_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.time.GameTickTimeDelayHelper_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer_Package;
with org.allbinary.game.score.ScoreableInterface_Package;
with org.allbinary.game.combat.weapon.SimpleWeaponProperties_Package;
with org.allbinary.game.tick.TickableInterface_Package;
with org.allbinary.view.event.ViewPositionEvent_Package;
with org.allbinary.game.layer.weapon.WeaponLayer_Package;
with org.allbinary.game.combat.weapon.WeaponProperties_Package; pragma Elaborate (org.allbinary.game.combat.weapon.WeaponProperties_Package);
with org.allbinary.game.layer.weapon.SimpleWeaponLayer_Package; pragma Elaborate (org.allbinary.game.layer.weapon.SimpleWeaponLayer_Package);
with org.allbinary.game.multiplayer.layer.RemoteInfo_Package; pragma Elaborate (org.allbinary.game.multiplayer.layer.RemoteInfo_Package);
with org.allbinary.time.GameTickTimeDelayHelperFactory_Package; pragma Elaborate (org.allbinary.time.GameTickTimeDelayHelperFactory_Package);
with org.allbinary.time.TimeDelayHelper_Package; pragma Elaborate (org.allbinary.time.TimeDelayHelper_Package);

package body org.allbinary.game.layer.weapon.TempExplosionWeaponLayer_Package is

   package RemoteInfo_Package renames Standard.org.allbinary.game.multiplayer.layer.RemoteInfo_Package;
   package GameTickTimeDelayHelperFactory_Package renames Standard.org.allbinary.time.GameTickTimeDelayHelperFactory_Package;
   procedure Initialize_Fields (This : in out TempExplosionWeaponLayer'Class) is
   begin
      null;
      This.TempExplosionWeaponLayer_Field_weaponProperties := WeaponProperties_Package.Create (-(1), -(1), 0, 1000, Java_To_Short (Long_Long_Integer (0)));
      This.timeDelayHelper := TimeDelayHelper_Package.Create (0);
   end Initialize_Fields;


   procedure Initialize (This : in out TempExplosionWeaponLayer'Class; name : Unbounded_String; movement_Param : access Movement_Package.Movement'Class; animationInterface_Param : access Animation_Package.Animation'Class; rectangle_Param : access Rectangle_Package.Rectangle'Class; viewPosition_Param : access ViewPositionBase_Package.ViewPositionBase'Class; timeDelay : Integer) is
      movement : constant Movement_Access := Movement_Access (movement_Param);
      animationInterface : constant Animation_Access := Animation_Access (animationInterface_Param);
      rectangle : constant Rectangle_Access := Rectangle_Access (rectangle_Param);
      viewPosition : constant ViewPositionBase_Access := ViewPositionBase_Access (viewPosition_Param);
   begin
        SimpleWeaponLayer_Package.Initialize (This, name, RemoteInfo_Package.REMOTE_INFO, -(1), movement, animationInterface, SimpleWeaponLayer_Package.createDestroyed, rectangle, viewPosition);
        Initialize_Fields (This);
        This.timeDelayHelper.delay_Id := timeDelay;
   end Initialize;

   function Create (name : Unbounded_String; movement_Param : access Movement_Package.Movement'Class; animationInterface_Param : access Animation_Package.Animation'Class; rectangle_Param : access Rectangle_Package.Rectangle'Class; viewPosition_Param : access ViewPositionBase_Package.ViewPositionBase'Class; timeDelay : Integer) return TempExplosionWeaponLayer_Access is
      This : constant TempExplosionWeaponLayer_Access := new TempExplosionWeaponLayer;
   begin
      TempExplosionWeaponLayer_Package.Initialize (This.all, name, movement_Param, animationInterface_Param, rectangle_Param, viewPosition_Param, timeDelay);
      return This;
   end Create;

   --  throws Exception
   procedure processTick (This : in out TempExplosionWeaponLayer; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class) is
      allBinaryLayerManager : constant AllBinaryLayerManager_Access := AllBinaryLayerManager_Access (allBinaryLayerManager_Param);
   begin
        if This.timeDelayHelper.isTime (GameTickTimeDelayHelperFactory_Package.getInstance.startTime) then
            TempExplosionWeaponLayer'Class (This).getCollidableInferface.collide (TempExplosionWeaponLayer_Access'(This'Unchecked_Access), TempExplosionWeaponLayer_Access'(This'Unchecked_Access));
            This.totalDamage := (TempExplosionWeaponLayer'Class (This).getInitDamage) + (1);
        end if;
        SimpleWeaponLayer_Package.SimpleWeaponLayer (This).processTick (allBinaryLayerManager);
   end processTick;

end org.allbinary.game.layer.weapon.TempExplosionWeaponLayer_Package;


