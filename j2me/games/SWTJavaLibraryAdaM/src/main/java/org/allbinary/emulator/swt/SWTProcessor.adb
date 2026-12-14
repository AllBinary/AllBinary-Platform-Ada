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


with org.allbinary.thread.NullRunnable_Package; use org.allbinary.thread.NullRunnable_Package;
with org.eclipse.swt.widgets.Display_Package; use org.eclipse.swt.widgets.Display_Package;
with org.eclipse.swt.widgets.Display_Package_References;
with org.allbinary.thread.ARunnable_Package;
with org.allbinary.thread.NullRunnable_Package; pragma Elaborate (org.allbinary.thread.NullRunnable_Package);

package body org.allbinary.emulator.swt.SWTProcessor_Package is

   package NullRunnable_Package renames Standard.org.allbinary.thread.NullRunnable_Package;
   subtype Display_Access is org.eclipse.swt.widgets.Display_Package_References.Display_Access;
   function "=" (Left, Right : Display_Access) return Boolean renames org.eclipse.swt.widgets.Display_Package_References."=";
   subtype Display_Access_Array is org.eclipse.swt.widgets.Display_Package_References.Display_Access_Array;
   function "=" (Left, Right : Display_Access_Array) return Boolean renames org.eclipse.swt.widgets.Display_Package_References."=";
   subtype Display_Access_Array_Access is org.eclipse.swt.widgets.Display_Package_References.Display_Access_Array_Access;
   function "=" (Left, Right : Display_Access_Array_Access) return Boolean renames org.eclipse.swt.widgets.Display_Package_References."=";
   subtype Display_Access_Array_Access_Array is org.eclipse.swt.widgets.Display_Package_References.Display_Access_Array_Access_Array;
   function "=" (Left, Right : Display_Access_Array_Access_Array) return Boolean renames org.eclipse.swt.widgets.Display_Package_References."=";
   subtype Display_Access_Array_Access_Array_Access is org.eclipse.swt.widgets.Display_Package_References.Display_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Display_Access_Array_Access_Array_Access) return Boolean renames org.eclipse.swt.widgets.Display_Package_References."=";
   procedure Initialize_Fields (This : in out SWTProcessor'Class) is
   begin
      null;
      This.runnable := Runnable_Access (NullRunnable_Package.getInstance);
   end Initialize_Fields;


   function getInstance return SWTProcessor_Access is
   begin
        return SWTProcessor_Package.instance;
   end getInstance;

   procedure Initialize (This : in out SWTProcessor'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return SWTProcessor_Access is
      This : constant SWTProcessor_Access := new SWTProcessor;
   begin
      SWTProcessor_Package.Initialize (This.all);
      return This;
   end Create;

   procedure process (This : in out SWTProcessor; display_Param : access Display_Package.Display'Class) is
      display : constant Display_Access := Display_Access (display_Param);
   begin
        display.sleep;
   end process;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.emulator.swt.SWTProcessor_Package");
   instance := SWTProcessor_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.emulator.swt.SWTProcessor_Package", Java_Static_Initializer_Error);

end org.allbinary.emulator.swt.SWTProcessor_Package;


