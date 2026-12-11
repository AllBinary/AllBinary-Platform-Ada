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
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.logic.string_Id.tokens.Tokenizer_Package; use org.allbinary.logic.string_Id.tokens.Tokenizer_Package;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.BasicArrayListD_Package; use org.allbinary.util.BasicArrayListD_Package;
with org.allbinary.util.BasicArrayListS_Package;
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.communication.log.PreLogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.PreLogUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.logic.string_Id.tokens.Tokenizer_Package; pragma Elaborate (org.allbinary.logic.string_Id.tokens.Tokenizer_Package);
with org.allbinary.string_Id.CommonSeps_Package; pragma Elaborate (org.allbinary.string_Id.CommonSeps_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);
with org.allbinary.util.BasicArrayListD_Package; pragma Elaborate (org.allbinary.util.BasicArrayListD_Package);

package body org.allbinary.logic.system.security.crypt.DatabaseEncoder_Package is

   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package Tokenizer_Package renames Standard.org.allbinary.logic.string_Id.tokens.Tokenizer_Package;
   package CommonSeps_Package renames Standard.org.allbinary.string_Id.CommonSeps_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package BasicArrayListD_Package renames Standard.org.allbinary.util.BasicArrayListD_Package;
   procedure Initialize_Fields (This : in out DatabaseEncoder'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out DatabaseEncoder'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return DatabaseEncoder_Access is
      This : constant DatabaseEncoder_Access := new DatabaseEncoder;
   begin
      DatabaseEncoder_Package.Initialize (This.all);
      return This;
   end Create;

   function encode (value : Short_Short_Integer_Array_Access) return Unbounded_String is
      array_Id : Short_Short_Integer_Array_Access;
      stringBuffer : StringMaker_Access;
      index : Integer;
      commonStrings : CommonStrings_Access;
   begin
        begin
            array_Id := value;
            stringBuffer := StringMaker_Package.Create;
            for index in 0 .. (array_Id'Length) - 1 loop
                stringBuffer.append (To_Unbounded_String (Java_Image (array_Id (index))));
                if (index) < ((array_Id'Length) - (1)) then
                    stringBuffer.append (CommonSeps_Package.getInstance.SPACE);
                end if;
            end loop;
            return stringBuffer.toString;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            PreLogUtil_Package.putOE (commonStrings.EXCEPTION_Id, Java_Box (To_Unbounded_String ("DatabaseEncoder")), To_Unbounded_String ("decode"), e);
            return StringUtil_Package.getInstance.EMPTY_STRING;
                end;
        end;
   end encode;

   function decode (value : Unbounded_String) return Short_Short_Integer_Array_Access is
      tokenizer : Tokenizer_Access;
      vector : BasicArrayList_Access;
      size : Integer;
      decode : Short_Short_Integer_Array_Access;
      byteOfData : Unbounded_String;
      index : Integer;
      commonStrings : CommonStrings_Access;
   begin
        begin
            tokenizer := Tokenizer_Package.Create (CommonSeps_Package.getInstance.SPACE);
            vector := tokenizer.getTokensFromString (value, BasicArrayListD_Package.Create);
            size := vector.size;
            decode := new Short_Short_Integer_Array'(0 .. (size) - 1 => 0);
            byteOfData := Null_Unbounded_String;
            for index in 0 .. (size) - 1 loop
                byteOfData := Java_Unbox (vector.objectArray (index));
                decode (index) := Short_Short_Integer'Value (To_String (byteOfData));
            end loop;
            return decode;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            PreLogUtil_Package.putSE (commonStrings.EXCEPTION_Id, To_Unbounded_String ("DatabaseEncoder"), To_Unbounded_String ("decode"), e);
            return NullUtil_Package.getInstance.NULL_BYTE_ARRAY;
                end;
        end;
   end decode;

   procedure encode (value : Short_Short_Integer_Array_Access) is
      Java_Result : constant Unbounded_String := encode (value => value);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end encode;

   procedure decode (value : Unbounded_String) is
      Java_Result : constant Short_Short_Integer_Array_Access := decode (value => value);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end decode;

end org.allbinary.logic.system.security.crypt.DatabaseEncoder_Package;


