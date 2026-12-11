--  Generated Code Do Not Modify


with javax.microedition.lcdui.Font_Package; use javax.microedition.lcdui.Font_Package;
with javax.microedition.lcdui.Font_Package_References;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringMaker_Package_References;

package body org.allbinary.graphics.font.FontDebugBase_Package is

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
   subtype StringMaker_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access;
   function "=" (Left, Right : StringMaker_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array;
   function "=" (Left, Right : StringMaker_Access_Array) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access;
   function "=" (Left, Right : StringMaker_Access_Array_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access_Array is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access_Array;
   function "=" (Left, Right : StringMaker_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   subtype StringMaker_Access_Array_Access_Array_Access is org.allbinary.logic.string_Id.StringMaker_Package_References.StringMaker_Access_Array_Access_Array_Access;
   function "=" (Left, Right : StringMaker_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.string_Id.StringMaker_Package_References."=";
   procedure Initialize_Fields (This : in out FontDebugBase'Class) is
   begin
      null;
      This.SET_FONT := To_Unbounded_String ("setFont");
   end Initialize_Fields;

   procedure Initialize (This : in out FontDebugBase'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return FontDebugBase_Access is
      This : constant FontDebugBase_Access := new FontDebugBase;
   begin
      FontDebugBase_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return FontDebugBase_Access is
   begin
        return FontDebugBase_Package.instanceBase;
   end getInstance;

   procedure debugMetrics (This : in out FontDebugBase; currentFont_Param : access Font_Package.Font'Class; convertedTextSize : Float; displayMetrics_Param : access Java_Object'Class; stringBuffer_Param : access StringMaker_Package.StringMaker'Class) is
      currentFont : constant Font_Access := Font_Access (currentFont_Param);
      displayMetrics : constant Java_Object_Access := Java_Object_Access (displayMetrics_Param);
      stringBuffer : constant StringMaker_Access := StringMaker_Access (stringBuffer_Param);
   begin
        null;
   end debugMetrics;

   procedure debugDpi (This : in out FontDebugBase; densityDpi : Integer; stringBuffer_Param : access StringMaker_Package.StringMaker'Class) is
      stringBuffer : constant StringMaker_Access := StringMaker_Access (stringBuffer_Param);
   begin
        null;
   end debugDpi;

   procedure debugDimension (This : in out FontDebugBase; currentFont_Param : access Font_Package.Font'Class; convertedTextSize : Float; longestDimensionTotalPixels : Integer; stringBuffer_Param : access StringMaker_Package.StringMaker'Class) is
      currentFont : constant Font_Access := Font_Access (currentFont_Param);
      stringBuffer : constant StringMaker_Access := StringMaker_Access (stringBuffer_Param);
   begin
        null;
   end debugDimension;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.font.FontDebugBase_Package");
   instanceBase := FontDebugBase_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.font.FontDebugBase_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.font.FontDebugBase_Package;


