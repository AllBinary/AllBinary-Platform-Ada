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


with java.io.InputStream_Package; use java.io.InputStream_Package;
with java.io.InputStreamReader_Package; use java.io.InputStreamReader_Package;
with org.allbinary.data.resource.ResourceUtil_Package; use org.allbinary.data.resource.ResourceUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.data.resource.ResourceUtil_Package; pragma Elaborate (org.allbinary.data.resource.ResourceUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil_Package is

   package InputStream_Package renames Standard.java.io.InputStream_Package;
   package InputStreamReader_Package renames Standard.java.io.InputStreamReader_Package;
   package ResourceUtil_Package renames Standard.org.allbinary.data.resource.ResourceUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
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
   procedure Initialize_Fields (This : in out PartnerIdentifierFileUtil'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.FILE_NAME := To_Unbounded_String ("partner.txt");
   end Initialize_Fields;

   procedure Initialize (This : in out PartnerIdentifierFileUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return PartnerIdentifierFileUtil_Access is
      This : constant PartnerIdentifierFileUtil_Access := new PartnerIdentifierFileUtil;
   begin
      PartnerIdentifierFileUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return PartnerIdentifierFileUtil_Access is
   begin
        return PartnerIdentifierFileUtil_Package.instance;
   end getInstance;

   function get (This : in out PartnerIdentifierFileUtil) return Unbounded_String is
      resourceUtil : ResourceUtil_Access;
      inputStream : InputStream_Access;
      inputStreamReader : InputStreamReader_Access;
      chars : Character_Array_Access;
      size : Integer;
      partnerString : Unbounded_String;
      commonStrings : CommonStrings_Access;
   begin
        begin
            resourceUtil := ResourceUtil_Package.getInstance;
            inputStream := resourceUtil.getResourceAsStream (This.FILE_NAME);
            inputStreamReader := InputStreamReader_Package.Create (inputStream);
            chars := new Character_Array'(0 .. (30) - 1 => ASCII.NUL);
            size := inputStreamReader.read (chars);
            partnerString := StringUtil_Package.getInstance.EMPTY_STRING;
            if (size) > (0) then
                partnerString := Java_New_String (chars, 0, size);
            end if;
            inputStreamReader.close;
            return partnerString;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            This.logUtil.put (commonStrings.EXCEPTION_Id, PartnerIdentifierFileUtil_Access'(This'Unchecked_Access), commonStrings.GET, e);
            return StringUtil_Package.getInstance.NULL_STRING;
                end;
        end;
   end get;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil_Package");
   instance := PartnerIdentifierFileUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil_Package;


