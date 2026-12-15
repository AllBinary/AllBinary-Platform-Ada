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

with AllBinary_Java;
limited with org.allbinary.graphics.OpenGLBitmapConfig_Package;
package org.allbinary.graphics.OpenGLBitmapConfig_Package_References is
   type OpenGLBitmapConfig_Access is access all org.allbinary.graphics.OpenGLBitmapConfig_Package.OpenGLBitmapConfig'Class;
   type OpenGLBitmapConfig_Access_Array is array (Natural range <>) of OpenGLBitmapConfig_Access;
   type OpenGLBitmapConfig_Access_Array_Access is access all OpenGLBitmapConfig_Access_Array;
   type OpenGLBitmapConfig_Access_Array_Access_Array is array (Natural range <>) of OpenGLBitmapConfig_Access_Array_Access;
   type OpenGLBitmapConfig_Access_Array_Access_Array_Access is access all OpenGLBitmapConfig_Access_Array_Access_Array;
   type OpenGLBitmapConfig_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : OpenGLBitmapConfig_Access_Array_Access;
   end record;
   function Java_Box (Value : OpenGLBitmapConfig_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new OpenGLBitmapConfig_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_OpenGLBitmapConfig_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return OpenGLBitmapConfig_Access_Array_Access is (if Value /= null and then Value.all in OpenGLBitmapConfig_Access_Array_Object'Class then OpenGLBitmapConfig_Access_Array_Object'Class (Value.all).Value else null);
   type OpenGLBitmapConfig_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : OpenGLBitmapConfig_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : OpenGLBitmapConfig_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new OpenGLBitmapConfig_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_OpenGLBitmapConfig_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return OpenGLBitmapConfig_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in OpenGLBitmapConfig_Access_Array_Access_Array_Object'Class then OpenGLBitmapConfig_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.graphics.OpenGLBitmapConfig_Package_References;

with org.allbinary.graphics.OpenGLBitmapConfig_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;

package org.allbinary.graphics.OpenGLBitmapConfig_Package is

   package Reference_Types is
   end Reference_Types;
   use Reference_Types;


   subtype OpenGLBitmapConfig_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   function Java_Box (Value : OpenGLBitmapConfig_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References.Java_Box;
   function Java_Unbox_OpenGLBitmapConfig_Access_Array (Value : access Java_Object'Class) return OpenGLBitmapConfig_Access_Array_Access renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References.Java_Unbox_OpenGLBitmapConfig_Access_Array;
   subtype OpenGLBitmapConfig_Access_Array_Access_Array is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   subtype OpenGLBitmapConfig_Access_Array_Access_Array_Access is org.allbinary.graphics.OpenGLBitmapConfig_Package_References.OpenGLBitmapConfig_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLBitmapConfig_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References."=";
   function Java_Box (Value : OpenGLBitmapConfig_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References.Java_Box;
   function Java_Unbox_OpenGLBitmapConfig_Access_Array_Access_Array (Value : access Java_Object'Class) return OpenGLBitmapConfig_Access_Array_Access_Array_Access renames org.allbinary.graphics.OpenGLBitmapConfig_Package_References.Java_Unbox_OpenGLBitmapConfig_Access_Array_Access_Array;

   type OpenGLBitmapConfig is new Java_Object with record
      bitmapConfig : Java_Object_Access;
   end record;

   procedure Initialize (This : in out OpenGLBitmapConfig'Class; bitmapConfig_Param : access Java_Object'Class);
   function Create (bitmapConfig_Param : access Java_Object'Class) return OpenGLBitmapConfig_Access;

end org.allbinary.graphics.OpenGLBitmapConfig_Package;


