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


with org.allbinary.graphics.color.BasicColor_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.init.InitInterface_Package;
with org.allbinary.graphics.paint.InitUpdatePaintableInterface_Package;
with org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.init.UpdateInterface_Package;
with org.allbinary.graphics.paint.InitUpdatePaintable_Package; pragma Elaborate (org.allbinary.graphics.paint.InitUpdatePaintable_Package);

package body org.allbinary.graphics.paint.NullInitUpdatePaintable_Package is

   procedure Initialize_Fields (This : in out NullInitUpdatePaintable'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out NullInitUpdatePaintable'Class) is
   begin
      InitUpdatePaintable_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return NullInitUpdatePaintable_Access is
      This : constant NullInitUpdatePaintable_Access := new NullInitUpdatePaintable;
   begin
      NullInitUpdatePaintable_Package.Initialize (This.all);
      return This;
   end Create;

   function getInstance return InitUpdatePaintable_Access is
   begin
        return InitUpdatePaintable_Access (NullInitUpdatePaintable_Package.SINGLETON);
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.paint.NullInitUpdatePaintable_Package");
   SINGLETON := NullInitUpdatePaintable_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.paint.NullInitUpdatePaintable_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.paint.NullInitUpdatePaintable_Package;


