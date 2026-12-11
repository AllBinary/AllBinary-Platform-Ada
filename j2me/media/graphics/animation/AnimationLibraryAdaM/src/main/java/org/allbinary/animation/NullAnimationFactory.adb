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
with org.allbinary.media.ScaleProperties_Package; use org.allbinary.media.ScaleProperties_Package;
with org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package; use org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package;
with org.allbinary.animation.Animation_Package; use org.allbinary.animation.Animation_Package;
with org.allbinary.animation.Animation_Package;
with org.allbinary.animation.AnimationInterface_Package;
with org.allbinary.animation.BasicAnimationInterfaceFactoryInterface_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColorSetUtil_Package;
with javax.microedition.khronos.opengles.GL_Package;
with org.allbinary.graphics.paint.LocationPaintableInterface_Package;
with org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package;
with org.allbinary.image.opengles.OpenGLSurfaceChangedInterface_Package;

package body org.allbinary.animation.NullAnimationFactory_Package is

   procedure Initialize_Fields (This : in out NullAnimationFactory'Class) is
   begin
      null;
      This.NULL_ANIMATION := Animation_Access (NullAnimationFactory_Anon_NULL_ANIMATION_1_Package.Create);
      This.EMPTY_ARRAY := new Animation_Access_Array'(0 .. (0) - 1 => null);
   end Initialize_Fields;


   procedure Initialize (This : in out NullAnimationFactory'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return NullAnimationFactory_Access is
      This : constant NullAnimationFactory_Access := new NullAnimationFactory;
   begin
      NullAnimationFactory_Package.Initialize (This.all);
      return This;
   end Create;

   function getFactoryInstance return NullAnimationFactory_Access is
   begin
        return NullAnimationFactory_Package.NULL_ANIMATION_FACTORY;
   end getFactoryInstance;

   function getInstance (This : in out NullAnimationFactory; instanceId : Integer) return Animation_Access is
   begin
        return This.NULL_ANIMATION;
   end getInstance;

   --  throws Exception
   function getInstanceAnimation (This : in out NullAnimationFactory; animationInterface_Param : access Animation_Package.Animation'Class) return Animation_Access is
      animationInterface : constant Animation_Access := Animation_Access (animationInterface_Param);
   begin
        return This.NULL_ANIMATION;
   end getInstanceAnimation;

   procedure setInitialScale (This : in out NullAnimationFactory; scaleProperties_Param : access ScaleProperties_Package.ScaleProperties'Class) is
      scaleProperties : constant ScaleProperties_Access := ScaleProperties_Access (scaleProperties_Param);
   begin
        null;
   end setInitialScale;

   procedure getInstance (This : in out NullAnimationFactory; instanceId : Integer) is
      Java_Result : constant Animation_Access := NullAnimationFactory'Class (This).getInstance (instanceId => instanceId);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstance;

   procedure getInstanceAnimation (This : in out NullAnimationFactory; animationInterface_Param : access Animation_Package.Animation'Class) is
      Java_Result : constant Animation_Access := NullAnimationFactory'Class (This).getInstanceAnimation (animationInterface_Param => animationInterface_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstanceAnimation;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.animation.NullAnimationFactory_Package");
   NULL_NOT_FOR_USE_ANIMATION_FACTORY := NullAnimationFactory_Package.Create;
   NULL_ANIMATION_FACTORY := NullAnimationFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.animation.NullAnimationFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.animation.NullAnimationFactory_Package;


with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.media.ScaleProperties_Package; use org.allbinary.media.ScaleProperties_Package;
with org.allbinary.animation.AnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.AnimationInterfaceFactoryInterface_Package;
with org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package; use org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package;
with org.allbinary.animation.NullAnimationFactory_Package; use org.allbinary.animation.NullAnimationFactory_Package;
with org.allbinary.animation.NullAnimationFactory_Package_References;
with org.allbinary.animation.AnimationInterface_Package;
with org.allbinary.animation.AnimationInterfaceFactoryInterface_Package;
with org.allbinary.animation.BasicAnimationInterfaceFactoryInterface_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColorSetUtil_Package;
with javax.microedition.khronos.opengles.GL_Package;
with org.allbinary.graphics.paint.LocationPaintableInterface_Package;
with org.allbinary.animation.NullAnimationFactory_Package;
with org.allbinary.image.opengles.OpenGLSurfaceChangedInterface_Package;
with org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface_Package;

package body org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package is

   subtype NullAnimationFactory_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access;
   function "=" (Left, Right : NullAnimationFactory_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   subtype NullAnimationFactory_Access_Array is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array;
   function "=" (Left, Right : NullAnimationFactory_Access_Array) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   subtype NullAnimationFactory_Access_Array_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access;
   function "=" (Left, Right : NullAnimationFactory_Access_Array_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   subtype NullAnimationFactory_Access_Array_Access_Array is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access_Array;
   function "=" (Left, Right : NullAnimationFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   subtype NullAnimationFactory_Access_Array_Access_Array_Access is org.allbinary.animation.NullAnimationFactory_Package_References.NullAnimationFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NullAnimationFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.NullAnimationFactory_Package_References."=";
   procedure Initialize_Fields (This : in out NullAnimationFactory_Anon_NULL_ANIMATION_1'Class) is
   begin
      null;
   end Initialize_Fields;

    
   procedure Initialize (This : in out NullAnimationFactory_Anon_NULL_ANIMATION_1'Class) is
   begin
            Animation_Package.Initialize (This);
   end Initialize;

   function Create return NullAnimationFactory_Anon_NULL_ANIMATION_1_Access is
      This : constant NullAnimationFactory_Anon_NULL_ANIMATION_1_Access := new NullAnimationFactory_Anon_NULL_ANIMATION_1;
   begin
      NullAnimationFactory_Anon_NULL_ANIMATION_1_Package.Initialize (This.all);
      return This;
   end Create;
    
   procedure paintXY (This : in out NullAnimationFactory_Anon_NULL_ANIMATION_1; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
            null;
   end paintXY;

end org.allbinary.animation.NullAnimationFactory_Anon_NULL_ANIMATION_1_Package;


