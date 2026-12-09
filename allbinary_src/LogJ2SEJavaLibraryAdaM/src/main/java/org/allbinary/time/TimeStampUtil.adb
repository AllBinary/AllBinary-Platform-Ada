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


with java.text.SimpleDateFormat_Package; use java.text.SimpleDateFormat_Package;
with java.util.Calendar_Package; use java.util.Calendar_Package;
with java.util.Date_Package; use java.util.Date_Package;

package body org.allbinary.time.TimeStampUtil_Package is

   package Calendar_Package renames Standard.java.util.Calendar_Package;
   package Date_Package renames Standard.java.util.Date_Package;
   procedure Initialize_Fields (This : in out TimeStampUtil'Class) is
   begin
      null;
      This.simpleDataFormat := SimpleDateFormat_Package.Create (To_Unbounded_String ("yyyy-MM-dd HH:mm:ss.SSS"));
   end Initialize_Fields;


   function getInstance return TimeStampUtil_Access is
   begin
        return TimeStampUtil_Package.instance;
   end getInstance;

   procedure Initialize (This : in out TimeStampUtil'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return TimeStampUtil_Access is
      This : constant TimeStampUtil_Access := new TimeStampUtil;
   begin
      TimeStampUtil_Package.Initialize (This.all);
      return This;
   end Create;

   function getAsString (This : in out TimeStampUtil) return Unbounded_String is
      calendar : Calendar_Access;
      date : Date_Access;
   begin
        calendar := Calendar_Package.getInstance;
        date := calendar.getTime;
        return This.simpleDataFormat.format (date);
   end getAsString;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.time.TimeStampUtil_Package");
   instance := TimeStampUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.time.TimeStampUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.time.TimeStampUtil_Package;


