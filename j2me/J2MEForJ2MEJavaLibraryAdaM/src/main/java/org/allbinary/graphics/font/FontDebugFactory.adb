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


with javax.microedition.lcdui.Font_Package; use javax.microedition.lcdui.Font_Package;
with javax.microedition.lcdui.Font_Package_References;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with javax.microedition.lcdui.Graphics_Package_References;

package body org.allbinary.graphics.font.FontDebugFactory_Package is

   subtype Font_Access is Standard.javax.microedition.lcdui.Font_Package_References.Font_Access;
   function "=" (Left, Right : Font_Access) return Boolean renames Standard.javax.microedition.lcdui.Font_Package_References."=";
   subtype Font_Access_Array is Standard.javax.microedition.lcdui.Font_Package_References.Font_Access_Array;
   function "=" (Left, Right : Font_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Font_Package_References."=";
   subtype Font_Access_Array_Access is Standard.javax.microedition.lcdui.Font_Package_References.Font_Access_Array_Access;
   function "=" (Left, Right : Font_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Font_Package_References."=";
   subtype Font_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Font_Package_References.Font_Access_Array_Access_Array;
   function "=" (Left, Right : Font_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Font_Package_References."=";
   subtype Font_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Font_Package_References.Font_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Font_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Font_Package_References."=";
   subtype Graphics_Access is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access;
   function "=" (Left, Right : Graphics_Access) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array;
   function "=" (Left, Right : Graphics_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access;
   function "=" (Left, Right : Graphics_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access_Array;
   function "=" (Left, Right : Graphics_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   subtype Graphics_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Graphics_Package_References.Graphics_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Graphics_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Graphics_Package_References."=";
   procedure Initialize_Fields (This : in out FontDebugFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out FontDebugFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return FontDebugFactory_Access is
      This : constant FontDebugFactory_Access := new FontDebugFactory;
   begin
      FontDebugFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return FontDebugFactory_Access is
   begin
        return FontDebugFactory_Package.instance;
   end getInstance;

   procedure setFont (This : in out FontDebugFactory; font_Param : access Font_Package.Font'Class; graphics_Param : access Graphics_Package.Graphics'Class) is
      font : constant Font_Access := Font_Access (font_Param);
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        graphics.setFont (font);
   end setFont;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.font.FontDebugFactory_Package");
   instance := FontDebugFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.font.FontDebugFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.font.FontDebugFactory_Package;


