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


with org.allbinary.input.AllBinarySensorListener_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.input.AllBinarySensor_Package; pragma Elaborate (org.allbinary.input.AllBinarySensor_Package);

package body org.allbinary.input.NoAllBinarySensor_Package is

   procedure Initialize_Fields (This : in out NoAllBinarySensor'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return NoAllBinarySensor_Access is
   begin
        return NoAllBinarySensor_Package.instance;
   end getInstance;

   procedure Initialize (This : in out NoAllBinarySensor'Class) is
   begin
      AllBinarySensor_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return NoAllBinarySensor_Access is
      This : constant NoAllBinarySensor_Access := new NoAllBinarySensor;
   begin
      NoAllBinarySensor_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.NoAllBinarySensor_Package");
   instance := NoAllBinarySensor_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.NoAllBinarySensor_Package", Java_Static_Initializer_Error);

end org.allbinary.input.NoAllBinarySensor_Package;


