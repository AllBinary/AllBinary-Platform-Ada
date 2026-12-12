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

package body org.allbinary.input.motion.button.TouchButtonStrafeRightResource_Package is

   procedure Initialize_Fields (This : in out TouchButtonStrafeRightResource'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return TouchButtonResource_Access is
   begin
        return TouchButtonStrafeRightResource_Package.instance;
   end getInstance;

   procedure Initialize (This : in out TouchButtonStrafeRightResource'Class) is
   begin
        TouchButtonResource_Package.Initialize (This, To_Unbounded_String ("/touch_button_strafe_right_arrow_64_by_64.png"), To_Unbounded_String ("/touch_button_strafe_right_arrow_hint_64_by_64.png"));
   end Initialize;

   function Create return TouchButtonStrafeRightResource_Access is
      This : constant TouchButtonStrafeRightResource_Access := new TouchButtonStrafeRightResource;
   begin
      TouchButtonStrafeRightResource_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.button.TouchButtonStrafeRightResource_Package");
   instance := TouchButtonResource_Access (TouchButtonStrafeRightResource_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.button.TouchButtonStrafeRightResource_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.button.TouchButtonStrafeRightResource_Package;


