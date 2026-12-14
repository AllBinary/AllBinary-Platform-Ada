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


with org.allbinary.input.motion.button.TouchScreenFactory_Package; use org.allbinary.input.motion.button.TouchScreenFactory_Package;
with org.allbinary.input.motion.button.TouchScreenFactory_Package;
with org.allbinary.input.motion.button.TouchScreenType_Package;
with org.allbinary.input.motion.button.TouchScreenFactory_Package; pragma Elaborate (org.allbinary.input.motion.button.TouchScreenFactory_Package);

package body org.allbinary.input.motion.button.TouchScreenTypeFactory_Package is

   procedure Initialize_Fields (This : in out TouchScreenTypeFactory'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return TouchScreenTypeFactory_Access is
   begin
        return TouchScreenTypeFactory_Package.instance;
   end getInstance;

   procedure Initialize (This : in out TouchScreenTypeFactory'Class) is
      touchScreenFactory : TouchScreenFactory_Access;
   begin
      Initialize_Fields (This);
        touchScreenFactory := TouchScreenFactory_Package.getInstance;
        touchScreenFactory.setTouch (False);
   end Initialize;

   function Create return TouchScreenTypeFactory_Access is
      This : constant TouchScreenTypeFactory_Access := new TouchScreenTypeFactory;
   begin
      TouchScreenTypeFactory_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.button.TouchScreenTypeFactory_Package");
   instance := TouchScreenTypeFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.button.TouchScreenTypeFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.button.TouchScreenTypeFactory_Package;


