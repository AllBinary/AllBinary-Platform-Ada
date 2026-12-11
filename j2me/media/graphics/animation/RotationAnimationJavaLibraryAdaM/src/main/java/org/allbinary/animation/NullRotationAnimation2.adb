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


with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.math.AngleFactory_Package; use org.allbinary.math.AngleFactory_Package;
with org.allbinary.math.AngleInfo_Package; use org.allbinary.math.AngleInfo_Package;
with org.allbinary.util.CircularIndexUtil_Package; use org.allbinary.util.CircularIndexUtil_Package;
with org.allbinary.animation.IndexedAnimationBehavior_Package; use org.allbinary.animation.IndexedAnimationBehavior_Package;
with org.allbinary.math.Angle_Package;
with org.allbinary.animation.Animation_Package;
with org.allbinary.animation.AnimationBehavior_Package;
with org.allbinary.direction.Direction_Package;
with org.allbinary.direction.DirectionUtil_Package;
with org.allbinary.direction.DirectionalInterface_Package;
with org.allbinary.math.FrameUtil_Package;
with org.allbinary.animation.IndexedAnimation_Package;
with org.allbinary.animation.IndexedAnimationBehavior_Package;
with org.allbinary.animation.IndexedAnimationInterface_Package;
with org.allbinary.animation.RotationAnimation_Package;
with org.allbinary.animation.RotationAnimationInterface_Package;
with org.allbinary.animation.IndexedAnimationBehavior_Package; pragma Elaborate (org.allbinary.animation.IndexedAnimationBehavior_Package);
with org.allbinary.animation.NullRotationAnimation_Package; pragma Elaborate (org.allbinary.animation.NullRotationAnimation_Package);
with org.allbinary.math.AngleFactory_Package; pragma Elaborate (org.allbinary.math.AngleFactory_Package);
with org.allbinary.math.AngleInfo_Package; pragma Elaborate (org.allbinary.math.AngleInfo_Package);
with org.allbinary.util.CircularIndexUtil_Package; pragma Elaborate (org.allbinary.util.CircularIndexUtil_Package);

package body org.allbinary.animation.NullRotationAnimation2_Package is

   package AngleFactory_Package renames Standard.org.allbinary.math.AngleFactory_Package;
   package AngleInfo_Package renames Standard.org.allbinary.math.AngleInfo_Package;
   package CircularIndexUtil_Package renames Standard.org.allbinary.util.CircularIndexUtil_Package;
   procedure Initialize_Fields (This : in out NullRotationAnimation2'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out NullRotationAnimation2'Class) is
   begin
        NullRotationAnimation_Package.Initialize (This, AngleInfo_Package.getInstance (AngleFactory_Package.getInstance.QUARTER_TOTAL_ANGLE), CircularIndexUtil_Package.createInstance (4), IndexedAnimationBehavior_Package.Create (1, 250));
   end Initialize;

   function Create return NullRotationAnimation2_Access is
      This : constant NullRotationAnimation2_Access := new NullRotationAnimation2;
   begin
      NullRotationAnimation2_Package.Initialize (This.all);
      return This;
   end Create;

   procedure paintXY (This : in out NullRotationAnimation2; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end paintXY;

end org.allbinary.animation.NullRotationAnimation2_Package;


