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



package body org.allbinary.midlet.MidletStrings_Package is

   procedure Initialize_Fields (This : in out MidletStrings'Class) is
   begin
      null;
      This.COMMAND_ACTION := To_Unbounded_String ("commandAction");
   end Initialize_Fields;

   procedure Initialize (This : in out MidletStrings'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return MidletStrings_Access is
      This : constant MidletStrings_Access := new MidletStrings;
   begin
      MidletStrings_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return MidletStrings_Access is
   begin
        return MidletStrings_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.midlet.MidletStrings_Package");
   instance := MidletStrings_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.midlet.MidletStrings_Package", Java_Static_Initializer_Error);

end org.allbinary.midlet.MidletStrings_Package;


