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


with org.allbinary.graphics.GPoint_Package; use org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.GPoint_Package_References;
with org.allbinary.graphics.PointFactory_Package; use org.allbinary.graphics.PointFactory_Package;
with org.allbinary.graphics.PointFactory_Package; pragma Elaborate (org.allbinary.graphics.PointFactory_Package);

package body org.allbinary.game.graphics.hud.HudGraphicsPosition_Package is

   package PointFactory_Package renames Standard.org.allbinary.graphics.PointFactory_Package;
   subtype GPoint_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access;
   function "=" (Left, Right : GPoint_Access) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   subtype GPoint_Access_Array is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array;
   function "=" (Left, Right : GPoint_Access_Array) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   subtype GPoint_Access_Array_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access;
   function "=" (Left, Right : GPoint_Access_Array_Access) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   subtype GPoint_Access_Array_Access_Array is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access_Array;
   function "=" (Left, Right : GPoint_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   subtype GPoint_Access_Array_Access_Array_Access is org.allbinary.graphics.GPoint_Package_References.GPoint_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GPoint_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.GPoint_Package_References."=";
   procedure Initialize_Fields (This : in out HudGraphicsPosition'Class) is
   begin
      null;
      This.anchor := 0;
      This.point := GPoint_Access (PointFactory_Package.getInstance.ZERO_ZERO);
   end Initialize_Fields;


   procedure Initialize (This : in out HudGraphicsPosition'Class; point_Param : access GPoint_Package.GPoint'Class; anchor : Integer) is
      point : constant GPoint_Access := GPoint_Access (point_Param);
   begin
      Initialize_Fields (This);
        HudGraphicsPosition'Class (This).setAnchor (anchor);
        HudGraphicsPosition'Class (This).setPoint (point);
   end Initialize;

   function Create (point_Param : access GPoint_Package.GPoint'Class; anchor : Integer) return HudGraphicsPosition_Access is
      This : constant HudGraphicsPosition_Access := new HudGraphicsPosition;
   begin
      HudGraphicsPosition_Package.Initialize (This.all, point_Param, anchor);
      return This;
   end Create;

   function getAnchor (This : in out HudGraphicsPosition) return Integer is
   begin
        return This.anchor;
   end getAnchor;

   procedure setAnchor (This : in out HudGraphicsPosition; anchor : Integer) is
   begin
        This.anchor := anchor;
   end setAnchor;

   function getPoint (This : in out HudGraphicsPosition) return GPoint_Access is
   begin
        return This.point;
   end getPoint;

   procedure setPoint (This : in out HudGraphicsPosition; point_Param : access GPoint_Package.GPoint'Class) is
      point : constant GPoint_Access := GPoint_Access (point_Param);
   begin
        This.point := point;
   end setPoint;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.graphics.hud.HudGraphicsPosition_Package");
   NULL_HUD_GRAPHICS_POSITION := HudGraphicsPosition_Package.Create (PointFactory_Package.getInstance.ZERO_ZERO, 9);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.graphics.hud.HudGraphicsPosition_Package", Java_Static_Initializer_Error);

end org.allbinary.game.graphics.hud.HudGraphicsPosition_Package;


