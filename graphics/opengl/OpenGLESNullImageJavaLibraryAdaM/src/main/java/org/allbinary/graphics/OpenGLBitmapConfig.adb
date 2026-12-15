-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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



package body org.allbinary.graphics.OpenGLBitmapConfig_Package is

   procedure Initialize_Fields (This : in out OpenGLBitmapConfig'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out OpenGLBitmapConfig'Class; bitmapConfig_Param : access Java_Object'Class) is
      bitmapConfig : constant Java_Object_Access := Java_Object_Access (bitmapConfig_Param);
   begin
      Initialize_Fields (This);
        This.bitmapConfig := bitmapConfig;
   end Initialize;

   function Create (bitmapConfig_Param : access Java_Object'Class) return OpenGLBitmapConfig_Access is
      This : constant OpenGLBitmapConfig_Access := new OpenGLBitmapConfig;
   begin
      OpenGLBitmapConfig_Package.Initialize (This.all, bitmapConfig_Param);
      return This;
   end Create;

end org.allbinary.graphics.OpenGLBitmapConfig_Package;


