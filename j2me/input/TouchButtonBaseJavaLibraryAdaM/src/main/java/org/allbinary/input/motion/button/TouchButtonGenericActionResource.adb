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

package body org.allbinary.input.motion.button.TouchButtonGenericActionResource_Package is

   procedure Initialize_Fields (This : in out TouchButtonGenericActionResource'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return TouchButtonResource_Access is
   begin
        return TouchButtonGenericActionResource_Package.instance;
   end getInstance;

   procedure Initialize (This : in out TouchButtonGenericActionResource'Class) is
   begin
        TouchButtonResource_Package.Initialize (This, To_Unbounded_String ("/touch_button_generic_action_64_by_64.png"), To_Unbounded_String ("/touch_button_generic_action_hint_64_by_64.png"));
   end Initialize;

   function Create return TouchButtonGenericActionResource_Access is
      This : constant TouchButtonGenericActionResource_Access := new TouchButtonGenericActionResource;
   begin
      TouchButtonGenericActionResource_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.button.TouchButtonGenericActionResource_Package");
   instance := TouchButtonResource_Access (TouchButtonGenericActionResource_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.button.TouchButtonGenericActionResource_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.button.TouchButtonGenericActionResource_Package;


