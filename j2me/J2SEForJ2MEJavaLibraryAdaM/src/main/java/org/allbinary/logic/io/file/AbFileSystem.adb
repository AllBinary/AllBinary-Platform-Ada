-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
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


with java.io.File_Package; use java.io.File_Package;
with java.io.FileInputStream_Package; use java.io.FileInputStream_Package;
with java.io.InputStream_Package; use java.io.InputStream_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.string_Id.CommonStrings_Package_References;
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.logic.io.file.AbFileSystem_Package is

   package File_Package renames Standard.java.io.File_Package;
   package FileInputStream_Package renames Standard.java.io.FileInputStream_Package;
   package InputStream_Package renames Standard.java.io.InputStream_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype CommonStrings_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access;
   function "=" (Left, Right : CommonStrings_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array;
   function "=" (Left, Right : CommonStrings_Access_Array) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access;
   function "=" (Left, Right : CommonStrings_Access_Array_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access_Array is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access_Array;
   function "=" (Left, Right : CommonStrings_Access_Array_Access_Array) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access_Array_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CommonStrings_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   procedure Initialize_Fields (This : in out AbFileSystem'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.commonStrings := CommonStrings_Package.getInstance;
   end Initialize_Fields;

   procedure Initialize (This : in out AbFileSystem'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return AbFileSystem_Access is
      This : constant AbFileSystem_Access := new AbFileSystem;
   begin
      AbFileSystem_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return AbFileSystem_Access is
   begin
        return AbFileSystem_Package.instance;
   end getInstance;

   function isDirectoryOrFile (This : in out AbFileSystem; path : Unbounded_String) return Boolean is
      file : File_Access;
   begin
        file := File_Package.Create (path);
        return (file.isDirectory) or else (file.isFile);
   end isDirectoryOrFile;

   function isDirectory (This : in out AbFileSystem; path : Unbounded_String) return Boolean is
   begin
        return File_Package.Create (path).isDirectory;
   end isDirectory;

   function getFilesAsStringArrayForPath (This : in out AbFileSystem; currentDirPath : Unbounded_String) return Unbounded_String_Array_Access is
      file : File_Access;
   begin
        file := File_Package.Create (currentDirPath);
        if file.exists then
            return file.list;
        else
            return StringUtil_Package.getInstance.getArrayInstance;
        end if;
   end getFilesAsStringArrayForPath;

   function readAsString (This : in out AbFileSystem; fileName : Unbounded_String) return Unbounded_String is
      bytes : Short_Short_Integer_Array_Access;
   begin
        bytes := new Short_Short_Integer_Array'(0 .. (1000000) - 1 => 0);
        return AbFileSystem'Class (This).readAsString (fileName, bytes);
   end readAsString;

   function readAsString (This : in out AbFileSystem; fileName : Unbounded_String; bytes : Short_Short_Integer_Array_Access) return Unbounded_String is
      closeable : Java_Object_Access;
      idFile : InputStream_Access;
      size : Integer;
   begin
        closeable := NullUtil_Package.getInstance.NULL_OBJECT;
        begin
            idFile := InputStream_Access (FileInputStream_Package.Create (fileName));
            closeable := Java_Object_Access (idFile);
            size := idFile.read (bytes);
            if (size) > (0) then
                return Java_New_String (bytes, 0, size);
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, AbFileSystem_Access'(This'Unchecked_Access), To_Unbounded_String ("readAsString"), e);
                end;
        end;
        --  finally
        begin
            AbFileSystem'Class (This).close (closeable);
        end;
        return StringUtil_Package.getInstance.EMPTY_STRING;
   end readAsString;

   function close (This : in out AbFileSystem; closeable_Param : access Java_Object'Class) return Boolean is
      closeable : constant Java_Object_Access := Java_Object_Access (closeable_Param);
      inputStream : InputStream_Access;
   begin
        begin
            if (closeable) /= (null) then
                inputStream := (InputStream_Access (closeable));
                inputStream.close;
            end if;
            return True;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, AbFileSystem_Access'(This'Unchecked_Access), This.commonStrings.CLOSE, e);
            return False;
                end;
        end;
   end close;

   --  throws Exception
   procedure main (args : Unbounded_String_Array_Access) is
      isDirectory : Boolean;
   begin
        isDirectory := AbFileSystem_Package.getInstance.isDirectory (To_Unbounded_String ("c:"));
        Ada.Text_IO.Put_Line (Java_Image (To_Unbounded_String ("isDirectory: ") & Java_Image (isDirectory)));
   end main;

   procedure isDirectoryOrFile (This : in out AbFileSystem; path : Unbounded_String) is
      Java_Result : constant Boolean := AbFileSystem'Class (This).isDirectoryOrFile (path => path);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isDirectoryOrFile;

   procedure isDirectory (This : in out AbFileSystem; path : Unbounded_String) is
      Java_Result : constant Boolean := AbFileSystem'Class (This).isDirectory (path => path);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isDirectory;

   procedure getFilesAsStringArrayForPath (This : in out AbFileSystem; currentDirPath : Unbounded_String) is
      Java_Result : constant Unbounded_String_Array_Access := AbFileSystem'Class (This).getFilesAsStringArrayForPath (currentDirPath => currentDirPath);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getFilesAsStringArrayForPath;

   procedure readAsString (This : in out AbFileSystem; fileName : Unbounded_String) is
      Java_Result : constant Unbounded_String := AbFileSystem'Class (This).readAsString (fileName => fileName);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end readAsString;

   procedure readAsString (This : in out AbFileSystem; fileName : Unbounded_String; bytes : Short_Short_Integer_Array_Access) is
      Java_Result : constant Unbounded_String := AbFileSystem'Class (This).readAsString (fileName => fileName, bytes => bytes);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end readAsString;

   procedure close (This : in out AbFileSystem; closeable_Param : access Java_Object'Class) is
      Java_Result : constant Boolean := AbFileSystem'Class (This).close (closeable_Param => closeable_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end close;

   function close (This : in out AbFileSystem; Value : Unbounded_String) return Boolean is
   begin
      return AbFileSystem'Class (This).close (Java_Box (Value));
   end close;

   procedure close (This : in out AbFileSystem; Value : Unbounded_String) is
      Java_Result : constant Boolean := AbFileSystem'Class (This).close (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end close;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.io.file.AbFileSystem_Package");
   instance := AbFileSystem_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.io.file.AbFileSystem_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.io.file.AbFileSystem_Package;


