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


with javax.microedition.khronos.opengles.GL10_Package; use javax.microedition.khronos.opengles.GL10_Package;
with javax.microedition.khronos.opengles.GL_Package;

package body org.allbinary.device.NullGL10_Package is

   procedure Initialize_Fields (This : in out NullGL10'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullGL10'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullGL10_Access is
      This : constant NullGL10_Access := new NullGL10;
   begin
      NullGL10_Package.Initialize (This.all);
      return This;
   end Create;


begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.device.NullGL10_Package");
   NULL_GL10 := NullGL10_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.device.NullGL10_Package", Java_Static_Initializer_Error);

end org.allbinary.device.NullGL10_Package;


