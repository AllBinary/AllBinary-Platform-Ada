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
with org.allbinary.animation.IndexedAnimationBehavior_Package; use org.allbinary.animation.IndexedAnimationBehavior_Package;
with org.allbinary.animation.Animation_Package;
with org.allbinary.animation.AnimationBehavior_Package;
with org.allbinary.animation.AnimationInterface_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColorSetUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.khronos.opengles.GL_Package;
with org.allbinary.animation.IndexedAnimation_Package;
with org.allbinary.animation.IndexedAnimationBehavior_Package;
with org.allbinary.animation.IndexedAnimationInterface_Package;
with org.allbinary.graphics.paint.LocationPaintableInterface_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.image.opengles.OpenGLSurfaceChangedInterface_Package;
with org.allbinary.animation.SequenceInterface_Package;
with org.allbinary.animation.SequentialAnimationInterface_Package;
with org.allbinary.animation.IndexedAnimationBehavior_Package; pragma Elaborate (org.allbinary.animation.IndexedAnimationBehavior_Package);
with org.allbinary.animation.NullIndexedAnimation_Package; pragma Elaborate (org.allbinary.animation.NullIndexedAnimation_Package);

package body org.allbinary.animation.NullIndexedAnimationInner_Package is

   procedure Initialize_Fields (This : in out NullIndexedAnimationInner'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out NullIndexedAnimationInner'Class) is
   begin
        NullIndexedAnimation_Package.Initialize (This, IndexedAnimationBehavior_Package.Create (1, 250));
   end Initialize;

   function Create return NullIndexedAnimationInner_Access is
      This : constant NullIndexedAnimationInner_Access := new NullIndexedAnimationInner;
   begin
      NullIndexedAnimationInner_Package.Initialize (This.all);
      return This;
   end Create;

   procedure paintXY (This : in out NullIndexedAnimationInner; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end paintXY;

end org.allbinary.animation.NullIndexedAnimationInner_Package;


