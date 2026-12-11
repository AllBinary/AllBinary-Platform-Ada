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
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.layer.Layer_Package; pragma Elaborate (org.allbinary.layer.Layer_Package);

package body org.allbinary.layer.NullLayer_Package is

   procedure Initialize_Fields (This : in out NullLayer'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return NullLayer_Access is
   begin
        return NullLayer_Package.instance;
   end getInstance;

   procedure Initialize (This : in out NullLayer'Class) is
   begin
        Layer_Package.Initialize (This, 0, 0);
   end Initialize;

   function Create return NullLayer_Access is
      This : constant NullLayer_Access := new NullLayer;
   begin
      NullLayer_Package.Initialize (This.all);
      return This;
   end Create;

   procedure paint (This : in out NullLayer; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end paint;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.layer.NullLayer_Package");
   instance := NullLayer_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.layer.NullLayer_Package", Java_Static_Initializer_Error);

end org.allbinary.layer.NullLayer_Package;


