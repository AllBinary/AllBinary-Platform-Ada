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
with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with org.allbinary.animation.AnimationBehavior_Package; use org.allbinary.animation.AnimationBehavior_Package;
with org.allbinary.animation.Animation_Package;
with org.allbinary.util.CircularIndexUtil_Package;
with org.allbinary.animation.image.ImageAnimation_Package;
with org.allbinary.animation.image.ImageSegmentAnimation_Package;
with org.allbinary.animation.IndexedAnimation_Package;
with org.allbinary.animation.image.LeftToRightImageAnimation_Package; pragma Elaborate (org.allbinary.animation.image.LeftToRightImageAnimation_Package);

package body org.allbinary.animation.image.AdjustedLeftToRightImageAnimation_Package is

   procedure Initialize_Fields (This : in out AdjustedLeftToRightImageAnimation'Class) is
   begin
      null;
      This.dx := 0;
      This.dy := 0;
   end Initialize_Fields;


   procedure Initialize (This : in out AdjustedLeftToRightImageAnimation'Class; image_Param : access Image_Package.Image'Class; sequenceArray : Integer_Array_Access; dx : Integer; dy : Integer; animationBehavior_Param : access AnimationBehavior_Package.AnimationBehavior'Class) is
      image : constant Image_Access := Image_Access (image_Param);
      animationBehavior : constant AnimationBehavior_Access := AnimationBehavior_Access (animationBehavior_Param);
   begin
        LeftToRightImageAnimation_Package.Initialize (This, image, sequenceArray, animationBehavior);
        Initialize_Fields (This);
        AdjustedLeftToRightImageAnimation'Class (This).init (dx, dy);
   end Initialize;

   function Create (image_Param : access Image_Package.Image'Class; sequenceArray : Integer_Array_Access; dx : Integer; dy : Integer; animationBehavior_Param : access AnimationBehavior_Package.AnimationBehavior'Class) return AdjustedLeftToRightImageAnimation_Access is
      This : constant AdjustedLeftToRightImageAnimation_Access := new AdjustedLeftToRightImageAnimation;
   begin
      AdjustedLeftToRightImageAnimation_Package.Initialize (This.all, image_Param, sequenceArray, dx, dy, animationBehavior_Param);
      return This;
   end Create;

   --  throws Exception
   procedure init (This : in out AdjustedLeftToRightImageAnimation; dx : Integer; dy : Integer) is
   begin
        This.dx := dx;
        This.dy := dy;
   end init;

   procedure paintXY (This : in out AdjustedLeftToRightImageAnimation; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        LeftToRightImageAnimation_Package.LeftToRightImageAnimation (This).paintXY (graphics, (x) + (This.dx), (y) + (This.dy));
   end paintXY;

end org.allbinary.animation.image.AdjustedLeftToRightImageAnimation_Package;


