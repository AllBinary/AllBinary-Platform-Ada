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



package body org.allbinary.logic.java.character_Id.CharArrayFactory_Package is

   procedure Initialize_Fields (This : in out CharArrayFactory'Class) is
   begin
      null;
      This.zeroCharArray := new Character_Array'(0 .. (0) - 1 => ASCII.NUL);
   end Initialize_Fields;

   procedure Initialize (This : in out CharArrayFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return CharArrayFactory_Access is
      This : constant CharArrayFactory_Access := new CharArrayFactory;
   begin
      CharArrayFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return CharArrayFactory_Access is
   begin
        return CharArrayFactory_Package.instance;
   end getInstance;

   function getZeroCharArray (This : in out CharArrayFactory) return Character_Array_Access is
   begin
        return This.zeroCharArray;
   end getZeroCharArray;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.java.character_Id.CharArrayFactory_Package");
   instance := CharArrayFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.java.character_Id.CharArrayFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.java.character_Id.CharArrayFactory_Package;


