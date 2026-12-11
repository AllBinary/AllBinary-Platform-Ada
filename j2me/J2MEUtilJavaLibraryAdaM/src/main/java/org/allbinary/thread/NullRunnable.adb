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


with jsinterop.annotations.JsType_Package; use jsinterop.annotations.JsType_Package;
with jsinterop.annotations.JsMethod_Package; use jsinterop.annotations.JsMethod_Package;
with jsinterop.annotations.JsConstructor_Package; use jsinterop.annotations.JsConstructor_Package;
with org.allbinary.thread.ARunnable_Package; pragma Elaborate (org.allbinary.thread.ARunnable_Package);

package body org.allbinary.thread.NullRunnable_Package is

   package JsType_Package renames Standard.jsinterop.annotations.JsType_Package;
   package JsMethod_Package renames Standard.jsinterop.annotations.JsMethod_Package;
   package JsConstructor_Package renames Standard.jsinterop.annotations.JsConstructor_Package;
   procedure Initialize_Fields (This : in out NullRunnable'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return NullRunnable_Access is
   begin
        return NullRunnable_Package.instance;
   end getInstance;

   procedure Initialize (This : in out NullRunnable'Class) is
   begin
      ARunnable_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return NullRunnable_Access is
      This : constant NullRunnable_Access := new NullRunnable;
   begin
      NullRunnable_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.thread.NullRunnable_Package");
   instance := NullRunnable_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.thread.NullRunnable_Package", Java_Static_Initializer_Error);

end org.allbinary.thread.NullRunnable_Package;


