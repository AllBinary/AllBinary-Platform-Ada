-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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



package body org.allbinary.thread.ThreadPoolStrings_Package is

   procedure Initialize_Fields (This : in out ThreadPoolStrings'Class) is
   begin
      null;
      This.ADD_TASK := To_Unbounded_String ("addTask");
      This.START_TASK := To_Unbounded_String ("Started Task: ");
      This.COMPLETE_TASK := To_Unbounded_String ("Completed Task: ");
   end Initialize_Fields;

   procedure Initialize (This : in out ThreadPoolStrings'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return ThreadPoolStrings_Access is
      This : constant ThreadPoolStrings_Access := new ThreadPoolStrings;
   begin
      ThreadPoolStrings_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return ThreadPoolStrings_Access is
   begin
        return ThreadPoolStrings_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.thread.ThreadPoolStrings_Package");
   instance := ThreadPoolStrings_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.thread.ThreadPoolStrings_Package", Java_Static_Initializer_Error);

end org.allbinary.thread.ThreadPoolStrings_Package;


