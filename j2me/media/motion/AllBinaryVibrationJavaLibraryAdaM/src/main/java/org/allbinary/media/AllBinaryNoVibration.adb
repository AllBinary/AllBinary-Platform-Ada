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


with org.allbinary.media.AllBinaryVibrationME_Package; pragma Elaborate (org.allbinary.media.AllBinaryVibrationME_Package);

package body org.allbinary.media.AllBinaryNoVibration_Package is

   procedure Initialize_Fields (This : in out AllBinaryNoVibration'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out AllBinaryNoVibration'Class) is
   begin
      AllBinaryVibrationME_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return AllBinaryNoVibration_Access is
      This : constant AllBinaryNoVibration_Access := new AllBinaryNoVibration;
   begin
      AllBinaryNoVibration_Package.Initialize (This.all);
      return This;
   end Create;


   procedure vibrate (This : in out AllBinaryNoVibration; duration : Integer; type_Id : Integer; volume : Integer) is
   begin
        null;
   end vibrate;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.media.AllBinaryNoVibration_Package");
   NO_VIBRATION := AllBinaryVibrationME_Access (AllBinaryNoVibration_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.media.AllBinaryNoVibration_Package", Java_Static_Initializer_Error);

end org.allbinary.media.AllBinaryNoVibration_Package;


