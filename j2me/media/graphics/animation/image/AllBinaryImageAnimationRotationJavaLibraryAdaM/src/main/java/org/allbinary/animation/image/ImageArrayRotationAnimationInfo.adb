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


with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
with org.allbinary.math.AngleInfo_Package; use org.allbinary.math.AngleInfo_Package;
with org.allbinary.math.AngleInfo_Package_References;
with org.allbinary.math.AngleIncrementInfo_Package;
with org.allbinary.math.AngleInfo_Package; pragma Elaborate (org.allbinary.math.AngleInfo_Package);

package body org.allbinary.animation.image.ImageArrayRotationAnimationInfo_Package is

   subtype Image_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access;
   function "=" (Left, Right : Image_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array;
   function "=" (Left, Right : Image_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array;
   function "=" (Left, Right : Image_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype AngleInfo_Access is org.allbinary.math.AngleInfo_Package_References.AngleInfo_Access;
   function "=" (Left, Right : AngleInfo_Access) return Boolean renames org.allbinary.math.AngleInfo_Package_References."=";
   subtype AngleInfo_Access_Array is org.allbinary.math.AngleInfo_Package_References.AngleInfo_Access_Array;
   function "=" (Left, Right : AngleInfo_Access_Array) return Boolean renames org.allbinary.math.AngleInfo_Package_References."=";
   subtype AngleInfo_Access_Array_Access is org.allbinary.math.AngleInfo_Package_References.AngleInfo_Access_Array_Access;
   function "=" (Left, Right : AngleInfo_Access_Array_Access) return Boolean renames org.allbinary.math.AngleInfo_Package_References."=";
   subtype AngleInfo_Access_Array_Access_Array is org.allbinary.math.AngleInfo_Package_References.AngleInfo_Access_Array_Access_Array;
   function "=" (Left, Right : AngleInfo_Access_Array_Access_Array) return Boolean renames org.allbinary.math.AngleInfo_Package_References."=";
   subtype AngleInfo_Access_Array_Access_Array_Access is org.allbinary.math.AngleInfo_Package_References.AngleInfo_Access_Array_Access_Array_Access;
   function "=" (Left, Right : AngleInfo_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.math.AngleInfo_Package_References."=";
   procedure Initialize_Fields (This : in out ImageArrayRotationAnimationInfo'Class) is
   begin
      null;
      
      
      
      
      
   end Initialize_Fields;


   procedure Initialize (This : in out ImageArrayRotationAnimationInfo'Class; imageArray : Image_Access_Array_Access; angleIncrement : Integer; totalAngle : Integer; dx : Integer; dy : Integer) is
   begin
      Initialize_Fields (This);
        This.imageArray := imageArray;
        This.angleIncrement := angleIncrement;
        This.totalAngle := totalAngle;
        This.dx := dx;
        This.dy := dy;
   end Initialize;

   function Create (imageArray : Image_Access_Array_Access; angleIncrement : Integer; totalAngle : Integer; dx : Integer; dy : Integer) return ImageArrayRotationAnimationInfo_Access is
      This : constant ImageArrayRotationAnimationInfo_Access := new ImageArrayRotationAnimationInfo;
   begin
      ImageArrayRotationAnimationInfo_Package.Initialize (This.all, imageArray, angleIncrement, totalAngle, dx, dy);
      return This;
   end Create;

   procedure setImageArray (This : in out ImageArrayRotationAnimationInfo; imageArray : Image_Access_Array_Access) is
   begin
        This.imageArray := imageArray;
   end setImageArray;

   function getImageArray (This : in out ImageArrayRotationAnimationInfo) return Image_Access_Array_Access is
   begin
        return This.imageArray;
   end getImageArray;

   function getAngleInfoP (This : in out ImageArrayRotationAnimationInfo) return AngleInfo_Access is
   begin
        return AngleInfo_Package.getInstance (Java_To_Short (Long_Long_Integer (This.angleIncrement)));
   end getAngleInfoP;

   procedure setTotalAngle (This : in out ImageArrayRotationAnimationInfo; totalAngle : Integer) is
   begin
        This.totalAngle := totalAngle;
   end setTotalAngle;

   function getTotalAngle (This : in out ImageArrayRotationAnimationInfo) return Integer is
   begin
        return This.totalAngle;
   end getTotalAngle;

   procedure setDx (This : in out ImageArrayRotationAnimationInfo; dx : Integer) is
   begin
        This.dx := dx;
   end setDx;

   function getDx (This : in out ImageArrayRotationAnimationInfo) return Integer is
   begin
        return This.dx;
   end getDx;

   procedure setDy (This : in out ImageArrayRotationAnimationInfo; dy : Integer) is
   begin
        This.dy := dy;
   end setDy;

   function getDy (This : in out ImageArrayRotationAnimationInfo) return Integer is
   begin
        return This.dy;
   end getDy;

end org.allbinary.animation.image.ImageArrayRotationAnimationInfo_Package;


