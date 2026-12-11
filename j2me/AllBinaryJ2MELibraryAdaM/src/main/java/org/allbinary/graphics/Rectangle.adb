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


with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.string_Id.CommonLabels_Package; use org.allbinary.string_Id.CommonLabels_Package;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.graphics.GPoint_Package; use org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.GPoint_Package_References;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.string_Id.CommonLabels_Package; pragma Elaborate (org.allbinary.string_Id.CommonLabels_Package);
with org.allbinary.string_Id.CommonSeps_Package; pragma Elaborate (org.allbinary.string_Id.CommonSeps_Package);

package body org.allbinary.graphics.Rectangle_Package is

   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package CommonLabels_Package renames Standard.org.allbinary.string_Id.CommonLabels_Package;
   package CommonSeps_Package renames Standard.org.allbinary.string_Id.CommonSeps_Package;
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
   procedure Initialize_Fields (This : in out Rectangle'Class) is
   begin
      null;
      
      
      
   end Initialize_Fields;


   procedure Initialize (This : in out Rectangle'Class; point_Param : access GPoint_Package.GPoint'Class; width : Integer; height : Integer) is
      point : constant GPoint_Access := GPoint_Access (point_Param);
   begin
      Initialize_Fields (This);
        This.point := point;
        This.width := width;
        This.height := height;
   end Initialize;

   function Create (point_Param : access GPoint_Package.GPoint'Class; width : Integer; height : Integer) return Rectangle_Access is
      This : constant Rectangle_Access := new Rectangle;
   begin
      Rectangle_Package.Initialize (This.all, point_Param, width, height);
      return This;
   end Create;

   function getPoint (This : in out Rectangle) return GPoint_Access is
   begin
        return This.point;
   end getPoint;

   procedure setPoint (This : in out Rectangle; point_Param : access GPoint_Package.GPoint'Class) is
      point : constant GPoint_Access := GPoint_Access (point_Param);
   begin
        This.point := point;
   end setPoint;

   function getMaxX (This : in out Rectangle) return Integer is
   begin
        return (This.point.getX) + (This.width);
   end getMaxX;

   function getMaxY (This : in out Rectangle) return Integer is
   begin
        return (This.point.getY) + (This.height);
   end getMaxY;

   function getWidth (This : in out Rectangle) return Integer is
   begin
        return This.width;
   end getWidth;

   procedure setWidth (This : in out Rectangle; width : Integer) is
   begin
        This.width := width;
   end setWidth;

   function getHeight (This : in out Rectangle) return Integer is
   begin
        return This.height;
   end getHeight;

   procedure setHeight (This : in out Rectangle; height : Integer) is
   begin
        This.height := height;
   end setHeight;

   function toString (This : in out Rectangle) return Unbounded_String is
      stringBuffer : StringMaker_Access;
   begin
        stringBuffer := StringMaker_Package.Create;
        stringBuffer.append (Rectangle'Class (This).getPoint.toString);
        stringBuffer.append (CommonSeps_Package.getInstance.SPACE);
        stringBuffer.append (CommonLabels_Package.getInstance.WIDTH_LABEL);
        stringBuffer.appendint (Rectangle'Class (This).getWidth);
        stringBuffer.append (CommonSeps_Package.getInstance.SPACE);
        stringBuffer.append (CommonLabels_Package.getInstance.HEIGHT_LABEL);
        stringBuffer.appendint (Rectangle'Class (This).getHeight);
        stringBuffer.append (To_Unbounded_String (" MaxX: "));
        stringBuffer.appendint (Rectangle'Class (This).getMaxX);
        stringBuffer.append (To_Unbounded_String (" MaxY: "));
        stringBuffer.appendint (Rectangle'Class (This).getMaxY);
        return stringBuffer.toString;
   end toString;

end org.allbinary.graphics.Rectangle_Package;


