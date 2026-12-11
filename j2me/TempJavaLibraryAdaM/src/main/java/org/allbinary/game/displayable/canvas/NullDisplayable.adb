--  Generated Code Do Not Modify


with javax.microedition.lcdui.Canvas_Package; use javax.microedition.lcdui.Canvas_Package;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with javax.microedition.lcdui.Graphics_Package_References;
with javax.microedition.lcdui.Displayable_Package;
with javax.microedition.lcdui.Canvas_Package; pragma Elaborate (javax.microedition.lcdui.Canvas_Package);

package body org.allbinary.game.displayable.canvas.NullDisplayable_Package is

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
   procedure Initialize_Fields (This : in out NullDisplayable'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return NullDisplayable_Access is
   begin
        return NullDisplayable_Package.SINGLETON;
   end getInstance;

   procedure Initialize (This : in out NullDisplayable'Class) is
   begin
      Canvas_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return NullDisplayable_Access is
      This : constant NullDisplayable_Access := new NullDisplayable;
   begin
      NullDisplayable_Package.Initialize (This.all);
      return This;
   end Create;

   procedure paint (This : in out NullDisplayable; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
   begin
        null;
   end paint;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.displayable.canvas.NullDisplayable_Package");
   SINGLETON := NullDisplayable_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.displayable.canvas.NullDisplayable_Package", Java_Static_Initializer_Error);

end org.allbinary.game.displayable.canvas.NullDisplayable_Package;


