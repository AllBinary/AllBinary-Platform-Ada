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
with org.allbinary.graphics.GPoint_Package; pragma Elaborate (org.allbinary.graphics.GPoint_Package);

package body org.allbinary.view.ViewPositionBase_Package is

   procedure Initialize_Fields (This : in out ViewPositionBase'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out ViewPositionBase'Class; x : Integer; y : Integer; z : Integer) is
   begin
        GPoint_Package.Initialize (This, x, y, z);
   end Initialize;

   function Create (x : Integer; y : Integer; z : Integer) return ViewPositionBase_Access is
      This : constant ViewPositionBase_Access := new ViewPositionBase;
   begin
      ViewPositionBase_Package.Initialize (This.all, x, y, z);
      return This;
   end Create;

   function getX2 (This : in out ViewPositionBase) return Integer is
   begin
        return ViewPositionBase'Class (This).getX;
   end getX2;

   function getY2 (This : in out ViewPositionBase) return Integer is
   begin
        return ViewPositionBase'Class (This).getY;
   end getY2;

   function getZ2 (This : in out ViewPositionBase) return Integer is
   begin
        return ViewPositionBase'Class (This).getZ;
   end getZ2;

   procedure setAllbinaryLayer (This : in out ViewPositionBase; allbinaryLayer_Param : access Java_Object'Class) is
      allbinaryLayer : constant Java_Object_Access := Java_Object_Access (allbinaryLayer_Param);
   begin
        null;
   end setAllbinaryLayer;

   procedure setAllbinaryLayer (This : in out ViewPositionBase; Value : Unbounded_String) is
   begin
      ViewPositionBase'Class (This).setAllbinaryLayer (Java_Box (Value));
   end setAllbinaryLayer;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.view.ViewPositionBase_Package");
   NULL_VIEW_POSITION := ViewPositionBase_Package.Create (0, 0, 0);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.view.ViewPositionBase_Package", Java_Static_Initializer_Error);

end org.allbinary.view.ViewPositionBase_Package;


