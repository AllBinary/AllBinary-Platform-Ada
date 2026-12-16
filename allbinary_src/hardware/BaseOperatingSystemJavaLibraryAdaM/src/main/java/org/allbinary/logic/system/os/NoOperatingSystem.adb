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


with org.allbinary.logic.java.character_Id.CharacterSet_Package;
with org.allbinary.logic.system.os.OperatingSystemInterface_Package;
with org.allbinary.logic.system.os.GenericOperatingSystem_Package; pragma Elaborate (org.allbinary.logic.system.os.GenericOperatingSystem_Package);

package body org.allbinary.logic.system.os.NoOperatingSystem_Package is

   procedure Initialize_Fields (This : in out NoOperatingSystem'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out NoOperatingSystem'Class) is
   begin
      GenericOperatingSystem_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return NoOperatingSystem_Access is
      This : constant NoOperatingSystem_Access := new NoOperatingSystem;
   begin
      NoOperatingSystem_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.system.os.NoOperatingSystem_Package");
   NO_OPERATING_SYSTEM := GenericOperatingSystem_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.system.os.NoOperatingSystem_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.system.os.NoOperatingSystem_Package;


