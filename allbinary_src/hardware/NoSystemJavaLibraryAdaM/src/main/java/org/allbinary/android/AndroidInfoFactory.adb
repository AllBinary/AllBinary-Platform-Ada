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



package body org.allbinary.android.AndroidInfoFactory_Package is

   procedure Initialize_Fields (This : in out AndroidInfoFactory'Class) is
   begin
      null;
      This.version := 8;
   end Initialize_Fields;

   procedure Initialize (This : in out AndroidInfoFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return AndroidInfoFactory_Access is
      This : constant AndroidInfoFactory_Access := new AndroidInfoFactory;
   begin
      AndroidInfoFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return AndroidInfoFactory_Access is
   begin
        return AndroidInfoFactory_Package.instance;
   end getInstance;

   function getVersion (This : in out AndroidInfoFactory) return Integer is
   begin
        return This.version;
   end getVersion;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.android.AndroidInfoFactory_Package");
   instance := AndroidInfoFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.android.AndroidInfoFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.android.AndroidInfoFactory_Package;


