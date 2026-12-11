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
with org.allbinary.animation.Animation_Package; use org.allbinary.animation.Animation_Package;
with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.ColorCompositeInterface_Package; use org.allbinary.graphics.color.ColorCompositeInterface_Package;
with org.allbinary.animation.AnimationInterface_Package;
with org.allbinary.graphics.color.BasicColorSetUtil_Package;
with javax.microedition.khronos.opengles.GL_Package;
with org.allbinary.graphics.paint.LocationPaintableInterface_Package;
with org.allbinary.image.opengles.OpenGLSurfaceChangedInterface_Package;
with org.allbinary.animation.Animation_Package; pragma Elaborate (org.allbinary.animation.Animation_Package);

package body org.allbinary.animation.vector.RectangleAnimation_Package is

   procedure Initialize_Fields (This : in out RectangleAnimation'Class) is
   begin
      null;
      
      
   end Initialize_Fields;


   procedure Initialize (This : in out RectangleAnimation'Class; width : Integer; height : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class) is
      basicColor : constant BasicColor_Access := BasicColor_Access (basicColor_Param);
   begin
      Animation_Package.Initialize (This);
      Initialize_Fields (This);
        This.width := width;
        This.height := height;
        RectangleAnimation'Class (This).setBasicColorP (basicColor);
   end Initialize;

   function Create (width : Integer; height : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class) return RectangleAnimation_Access is
      This : constant RectangleAnimation_Access := new RectangleAnimation;
   begin
      RectangleAnimation_Package.Initialize (This.all, width, height, basicColor_Param);
      return This;
   end Create;

   procedure nextFrame (This : in out RectangleAnimation) is
   begin
        null;
   end nextFrame;

   procedure paintXY (This : in out RectangleAnimation; graphics_Param : access Graphics_Package.Graphics'Class; x : Integer; y : Integer) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        This.basicSetColorUtil.setBasicColorP3 (graphics, RectangleAnimation'Class (This).getBasicColorP, RectangleAnimation'Class (This).getColor);
        graphics.drawRect (x, y, This.width, This.height);
   end paintXY;

   procedure setWidth (This : in out RectangleAnimation; width : Integer) is
   begin
        This.width := width;
   end setWidth;

   procedure setHeight (This : in out RectangleAnimation; height : Integer) is
   begin
        This.height := height;
   end setHeight;

   function getBasicColorP (This : in out RectangleAnimation) return BasicColor_Access is
   begin
        return Animation_Package.Animation (This).getBasicColorP;
   end getBasicColorP;

   procedure setBasicColorP (This : in out RectangleAnimation; basicColor_Param : access BasicColor_Package.BasicColor'Class) is
      basicColor : constant BasicColor_Access := BasicColor_Access (basicColor_Param);
   begin
        Animation_Package.Animation (This).setBasicColorP (basicColor);
   end setBasicColorP;

end org.allbinary.animation.vector.RectangleAnimation_Package;


