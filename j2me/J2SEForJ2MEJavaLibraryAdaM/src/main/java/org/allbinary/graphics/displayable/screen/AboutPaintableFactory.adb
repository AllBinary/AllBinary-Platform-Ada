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


with org.allbinary.game.paint.AboutPaintable_Package; use org.allbinary.game.paint.AboutPaintable_Package;
with org.allbinary.graphics.paint.NullPaintable_Package; use org.allbinary.graphics.paint.NullPaintable_Package;
with org.allbinary.graphics.paint.Paintable_Package; use org.allbinary.graphics.paint.Paintable_Package;
with org.allbinary.graphics.paint.Paintable_Package_References;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.graphics.font.UpdateMyFontInterface_Package;
with org.allbinary.game.paint.AboutPaintable_Package; pragma Elaborate (org.allbinary.game.paint.AboutPaintable_Package);
with org.allbinary.graphics.paint.NullPaintable_Package; pragma Elaborate (org.allbinary.graphics.paint.NullPaintable_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.graphics.displayable.screen.AboutPaintableFactory_Package is

   package AboutPaintable_Package renames Standard.org.allbinary.game.paint.AboutPaintable_Package;
   package NullPaintable_Package renames Standard.org.allbinary.graphics.paint.NullPaintable_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype Paintable_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access;
   function "=" (Left, Right : Paintable_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array;
   function "=" (Left, Right : Paintable_Access_Array) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access;
   function "=" (Left, Right : Paintable_Access_Array_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access_Array is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access_Array;
   function "=" (Left, Right : Paintable_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   subtype Paintable_Access_Array_Access_Array_Access is org.allbinary.graphics.paint.Paintable_Package_References.Paintable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Paintable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.paint.Paintable_Package_References."=";
   procedure Initialize_Fields (This : in out AboutPaintableFactory'Class) is
   begin
      null;
      This.paintableArray := new Paintable_Access_Array'(0 => NullPaintable_Package.getInstance);
   end Initialize_Fields;


   function getInstance return AboutPaintableFactory_Access is
   begin
        return AboutPaintableFactory_Package.instance;
   end getInstance;

   procedure Initialize (This : in out AboutPaintableFactory'Class) is
      INFO : Unbounded_String_Array_Access;
      DEVELOPERS : Unbounded_String_Array_Access;
   begin
      Initialize_Fields (This);
        INFO := new Unbounded_String_Array'(To_Unbounded_String ("Built with the"), To_Unbounded_String ("AllBinary Platform"), StringUtil_Package.getInstance.EMPTY_STRING, To_Unbounded_String ("Comments or Questions:"), To_Unbounded_String ("support@allbinary.com"));
        DEVELOPERS := new Unbounded_String_Array'(To_Unbounded_String ("Developed By:"), To_Unbounded_String ("Travis Berthelot"));
        This.paintableArray := AboutPaintable_Package.getInstance (INFO, DEVELOPERS).getPaintableArrayInstance;
   end Initialize;

   function Create return AboutPaintableFactory_Access is
      This : constant AboutPaintableFactory_Access := new AboutPaintableFactory;
   begin
      AboutPaintableFactory_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.displayable.screen.AboutPaintableFactory_Package");
   instance := AboutPaintableFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.displayable.screen.AboutPaintableFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.displayable.screen.AboutPaintableFactory_Package;


