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


with org.allbinary.animation.transition.shake.ShakeEvent_Package;
with org.allbinary.animation.transition.shake.ShakeAnimationListener_Package; pragma Elaborate (org.allbinary.animation.transition.shake.ShakeAnimationListener_Package);

package body org.allbinary.animation.transition.shake.NoShakeAnimationListener_Package is

   procedure Initialize_Fields (This : in out NoShakeAnimationListener'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NoShakeAnimationListener'Class) is
   begin
      ShakeAnimationListener_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return NoShakeAnimationListener_Access is
      This : constant NoShakeAnimationListener_Access := new NoShakeAnimationListener;
   begin
      NoShakeAnimationListener_Package.Initialize (This.all);
      return This;
   end Create;


begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.animation.transition.shake.NoShakeAnimationListener_Package");
   NO_SHAKE_ANIMATION_LISTENER := ShakeAnimationListener_Access (NoShakeAnimationListener_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.animation.transition.shake.NoShakeAnimationListener_Package", Java_Static_Initializer_Error);

end org.allbinary.animation.transition.shake.NoShakeAnimationListener_Package;


