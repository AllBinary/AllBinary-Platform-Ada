-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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


with org.allbinary.graphics.opengles.OpenGLVUtilBase_Package; pragma Elaborate (org.allbinary.graphics.opengles.OpenGLVUtilBase_Package);

package body org.allbinary.graphics.opengles.OpenGLVUtil_Package is

   procedure Initialize_Fields (This : in out OpenGLVUtil'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out OpenGLVUtil'Class) is
   begin
      OpenGLVUtilBase_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return OpenGLVUtil_Access is
      This : constant OpenGLVUtil_Access := new OpenGLVUtil;
   begin
      OpenGLVUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return OpenGLVUtil_Access is
   begin
        return OpenGLVUtil_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.opengles.OpenGLVUtil_Package");
   instance := OpenGLVUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.opengles.OpenGLVUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.opengles.OpenGLVUtil_Package;


