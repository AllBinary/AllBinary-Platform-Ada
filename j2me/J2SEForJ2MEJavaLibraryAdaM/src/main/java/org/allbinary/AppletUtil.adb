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



package body org.allbinary.AppletUtil_Package is

   procedure Initialize_Fields (This : in out AppletUtil'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out AppletUtil'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return AppletUtil_Access is
      This : constant AppletUtil_Access := new AppletUtil;
   begin
      AppletUtil_Package.Initialize (This.all);
      return This;
   end Create;

   procedure setApplet is
   begin
        AppletUtil_Package.applet := True;
   end setApplet;

   function isAppletLoader (anyType_Param : access Java_Object'Class) return Boolean is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        return AppletUtil_Package.applet;
   end isAppletLoader;

   procedure isAppletLoader (anyType_Param : access Java_Object'Class) is
      Java_Result : constant Boolean := isAppletLoader (anyType_Param => anyType_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isAppletLoader;

   function isAppletLoader (Value : Unbounded_String) return Boolean is
   begin
      return isAppletLoader (Java_Box (Value));
   end isAppletLoader;

   procedure isAppletLoader (Value : Unbounded_String) is
      Java_Result : constant Boolean := isAppletLoader (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isAppletLoader;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.AppletUtil_Package");
   applet := False;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.AppletUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.AppletUtil_Package;


