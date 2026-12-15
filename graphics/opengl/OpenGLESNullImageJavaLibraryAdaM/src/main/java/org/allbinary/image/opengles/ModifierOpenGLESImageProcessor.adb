-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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


with javax.microedition.khronos.opengles.GL10_Package;
with org.allbinary.image.opengles.OpenGLESImageProcessor_Package; pragma Elaborate (org.allbinary.image.opengles.OpenGLESImageProcessor_Package);

package body org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package is

   procedure Initialize_Fields (This : in out ModifierOpenGLESImageProcessor'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out ModifierOpenGLESImageProcessor'Class) is
   begin
      OpenGLESImageProcessor_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return ModifierOpenGLESImageProcessor_Access is
      This : constant ModifierOpenGLESImageProcessor_Access := new ModifierOpenGLESImageProcessor;
   begin
      ModifierOpenGLESImageProcessor_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return ModifierOpenGLESImageProcessor_Access is
   begin
        return ModifierOpenGLESImageProcessor_Package.instanceC;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package");
   instanceC := ModifierOpenGLESImageProcessor_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package", Java_Static_Initializer_Error);

end org.allbinary.image.opengles.ModifierOpenGLESImageProcessor_Package;


