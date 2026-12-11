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

with AllBinary_Java;
limited with org.allbinary.logic.io.path.AbFilePath_Package;
package org.allbinary.logic.io.path.AbFilePath_Package_References is
   type AbFilePath_Access is access all org.allbinary.logic.io.path.AbFilePath_Package.AbFilePath'Class;
   type AbFilePath_Access_Array is array (Natural range <>) of AbFilePath_Access;
   type AbFilePath_Access_Array_Access is access all AbFilePath_Access_Array;
   type AbFilePath_Access_Array_Access_Array is array (Natural range <>) of AbFilePath_Access_Array_Access;
   type AbFilePath_Access_Array_Access_Array_Access is access all AbFilePath_Access_Array_Access_Array;
   type AbFilePath_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : AbFilePath_Access_Array_Access;
   end record;
   function Java_Box (Value : AbFilePath_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new AbFilePath_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_AbFilePath_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return AbFilePath_Access_Array_Access is (if Value /= null and then Value.all in AbFilePath_Access_Array_Object'Class then AbFilePath_Access_Array_Object'Class (Value.all).Value else null);
   type AbFilePath_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : AbFilePath_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : AbFilePath_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new AbFilePath_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_AbFilePath_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return AbFilePath_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in AbFilePath_Access_Array_Access_Array_Object'Class then AbFilePath_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.logic.io.path.AbFilePath_Package_References;

with org.allbinary.logic.io.path.AbFilePath_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.logic.io.path.AbPath_Package; use org.allbinary.logic.io.path.AbPath_Package;

package org.allbinary.logic.io.path.AbFilePath_Package is

   package Reference_Types is
   end Reference_Types;
   use Reference_Types;


   subtype AbFilePath_Access is org.allbinary.logic.io.path.AbFilePath_Package_References.AbFilePath_Access;
   function "=" (Left, Right : AbFilePath_Access) return Boolean renames org.allbinary.logic.io.path.AbFilePath_Package_References."=";
   subtype AbFilePath_Access_Array is org.allbinary.logic.io.path.AbFilePath_Package_References.AbFilePath_Access_Array;
   function "=" (Left, Right : AbFilePath_Access_Array) return Boolean renames org.allbinary.logic.io.path.AbFilePath_Package_References."=";
   subtype AbFilePath_Access_Array_Access is org.allbinary.logic.io.path.AbFilePath_Package_References.AbFilePath_Access_Array_Access;
   function "=" (Left, Right : AbFilePath_Access_Array_Access) return Boolean renames org.allbinary.logic.io.path.AbFilePath_Package_References."=";
   function Java_Box (Value : AbFilePath_Access_Array_Access) return Java_Object_Access renames org.allbinary.logic.io.path.AbFilePath_Package_References.Java_Box;
   function Java_Unbox_AbFilePath_Access_Array (Value : access Java_Object'Class) return AbFilePath_Access_Array_Access renames org.allbinary.logic.io.path.AbFilePath_Package_References.Java_Unbox_AbFilePath_Access_Array;
   subtype AbFilePath_Access_Array_Access_Array is org.allbinary.logic.io.path.AbFilePath_Package_References.AbFilePath_Access_Array_Access_Array;
   function "=" (Left, Right : AbFilePath_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.io.path.AbFilePath_Package_References."=";
   subtype AbFilePath_Access_Array_Access_Array_Access is org.allbinary.logic.io.path.AbFilePath_Package_References.AbFilePath_Access_Array_Access_Array_Access;
   function "=" (Left, Right : AbFilePath_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.io.path.AbFilePath_Package_References."=";
   function Java_Box (Value : AbFilePath_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.logic.io.path.AbFilePath_Package_References.Java_Box;
   function Java_Unbox_AbFilePath_Access_Array_Access_Array (Value : access Java_Object'Class) return AbFilePath_Access_Array_Access_Array_Access renames org.allbinary.logic.io.path.AbFilePath_Package_References.Java_Unbox_AbFilePath_Access_Array_Access_Array;

   type AbFilePath is new AbPath with null record;

   procedure Initialize (This : in out AbFilePath'Class; aPath : Unbounded_String);
   function Create (aPath : Unbounded_String) return AbFilePath_Access;
   function createAbPath return AbPath_Access renames AbPath_Package.createAbPath;

end org.allbinary.logic.io.path.AbFilePath_Package;


