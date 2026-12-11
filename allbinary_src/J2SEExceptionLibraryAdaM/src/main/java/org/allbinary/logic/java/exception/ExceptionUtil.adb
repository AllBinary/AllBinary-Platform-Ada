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


with java.io.ByteArrayOutputStream_Package; use java.io.ByteArrayOutputStream_Package;
with java.io.PrintStream_Package; use java.io.PrintStream_Package;
with java.io.PrintStream_Package;

package body org.allbinary.logic.java.exception_Id.ExceptionUtil_Package is

   package ByteArrayOutputStream_Package renames Standard.java.io.ByteArrayOutputStream_Package;
   package PrintStream_Package renames Standard.java.io.PrintStream_Package;
   procedure Initialize_Fields (This : in out ExceptionUtil'Class) is
   begin
      null;
      This.NONE := To_Unbounded_String ("No Stack Trace");
   end Initialize_Fields;


   function getInstance return ExceptionUtil_Access is
   begin
        return ExceptionUtil_Package.instance;
   end getInstance;

   procedure Initialize (This : in out ExceptionUtil'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return ExceptionUtil_Access is
      This : constant ExceptionUtil_Access := new ExceptionUtil;
   begin
      ExceptionUtil_Package.Initialize (This.all);
      return This;
   end Create;

   function getStackTrace (This : in out ExceptionUtil; e_Param : access Java_Throwable_Object'Class) return Unbounded_String is
      e : constant Java_Throwable := Java_Throwable (e_Param);
      byteArrayOutputStream : ByteArrayOutputStream_Access;
      printStream : PrintStream_Access;
      output : Unbounded_String;
   begin
        if (e) /= (null) then
            byteArrayOutputStream := ByteArrayOutputStream_Package.Create;
            printStream := PrintStream_Package.Create (byteArrayOutputStream);
            Standard.java.io.PrintStream_Package.Java_Print_Stack_Trace (e, printStream);
            output := byteArrayOutputStream.toString;
            return Java_New_String (output);
        end if;
        return This.NONE;
   end getStackTrace;

   procedure getStackTrace (This : in out ExceptionUtil; e_Param : access Java_Throwable_Object'Class) is
      Java_Result : constant Unbounded_String := ExceptionUtil'Class (This).getStackTrace (e_Param => e_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getStackTrace;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.java.exception_Id.ExceptionUtil_Package");
   instance := ExceptionUtil_Package.Create;
   PRETEND_EXCEPTION := Java_New_Exception ("Exception", To_Unbounded_String ("Not Really An Exception"));
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.java.exception_Id.ExceptionUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.java.exception_Id.ExceptionUtil_Package;


