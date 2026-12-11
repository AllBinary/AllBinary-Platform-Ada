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


with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.graphics.paint.LocationPaintableInterface_Package;
with org.allbinary.graphics.paint.LocationPaintable_Package; pragma Elaborate (org.allbinary.graphics.paint.LocationPaintable_Package);

package body org.allbinary.graphics.paint.NullLocationPaintable_Package is

   procedure Initialize_Fields (This : in out NullLocationPaintable'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullLocationPaintable'Class) is
   begin
      LocationPaintable_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return NullLocationPaintable_Access is
      This : constant NullLocationPaintable_Access := new NullLocationPaintable;
   begin
      NullLocationPaintable_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return NullLocationPaintable_Access is
   begin
        return NullLocationPaintable_Package.instanceC;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.paint.NullLocationPaintable_Package");
   instanceC := NullLocationPaintable_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.paint.NullLocationPaintable_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.paint.NullLocationPaintable_Package;


