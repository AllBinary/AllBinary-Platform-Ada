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


with org.allbinary.input.motion.button.TouchButtonResource_Package; pragma Elaborate (org.allbinary.input.motion.button.TouchButtonResource_Package);

package body org.allbinary.input.motion.button.TouchButtonStrafeLeftResource_Package is

   procedure Initialize_Fields (This : in out TouchButtonStrafeLeftResource'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return TouchButtonResource_Access is
   begin
        return TouchButtonStrafeLeftResource_Package.instance;
   end getInstance;

   procedure Initialize (This : in out TouchButtonStrafeLeftResource'Class) is
   begin
        TouchButtonResource_Package.Initialize (This, To_Unbounded_String ("/touch_button_strafe_left_arrow_64_by_64.png"), To_Unbounded_String ("/touch_button_strafe_left_arrow_hint_64_by_64.png"));
   end Initialize;

   function Create return TouchButtonStrafeLeftResource_Access is
      This : constant TouchButtonStrafeLeftResource_Access := new TouchButtonStrafeLeftResource;
   begin
      TouchButtonStrafeLeftResource_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.button.TouchButtonStrafeLeftResource_Package");
   instance := TouchButtonResource_Access (TouchButtonStrafeLeftResource_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.button.TouchButtonStrafeLeftResource_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.button.TouchButtonStrafeLeftResource_Package;


