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


with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);

package body org.allbinary.logic.system.loader.WebappClassLoaderInfo_Package is

   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   procedure Initialize_Fields (This : in out WebappClassLoaderInfo'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out WebappClassLoaderInfo'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return WebappClassLoaderInfo_Access is
      This : constant WebappClassLoaderInfo_Access := new WebappClassLoaderInfo;
   begin
      WebappClassLoaderInfo_Package.Initialize (This.all);
      return This;
   end Create;

   procedure setLoader (classLoader_Param : access ClassLoader_Package.ClassLoader'Class) is
      classLoader : constant ClassLoader_Access := ClassLoader_Access (classLoader_Param);
   begin
        WebappClassLoaderInfo_Package.classLoader := Java_Object_Access (classLoader);
   end setLoader;

   function getLoader return ClassLoader_Access is
   begin
        return ClassLoader_Access (WebappClassLoaderInfo_Package.classLoader);
   end getLoader;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.system.loader.WebappClassLoaderInfo_Package");
   classLoader := NullUtil_Package.getInstance.NULL_OBJECT;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.system.loader.WebappClassLoaderInfo_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.system.loader.WebappClassLoaderInfo_Package;


