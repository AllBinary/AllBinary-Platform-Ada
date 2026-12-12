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
limited with org.allbinary.graphics.form.VerticalFormProcessor_Package;
package org.allbinary.graphics.form.VerticalFormProcessor_Package_References is
   type VerticalFormProcessor_Access is access all org.allbinary.graphics.form.VerticalFormProcessor_Package.VerticalFormProcessor'Class;
   type VerticalFormProcessor_Access_Array is array (Natural range <>) of VerticalFormProcessor_Access;
   type VerticalFormProcessor_Access_Array_Access is access all VerticalFormProcessor_Access_Array;
   type VerticalFormProcessor_Access_Array_Access_Array is array (Natural range <>) of VerticalFormProcessor_Access_Array_Access;
   type VerticalFormProcessor_Access_Array_Access_Array_Access is access all VerticalFormProcessor_Access_Array_Access_Array;
   type VerticalFormProcessor_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : VerticalFormProcessor_Access_Array_Access;
   end record;
   function Java_Box (Value : VerticalFormProcessor_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new VerticalFormProcessor_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_VerticalFormProcessor_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return VerticalFormProcessor_Access_Array_Access is (if Value /= null and then Value.all in VerticalFormProcessor_Access_Array_Object'Class then VerticalFormProcessor_Access_Array_Object'Class (Value.all).Value else null);
   type VerticalFormProcessor_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : VerticalFormProcessor_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : VerticalFormProcessor_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new VerticalFormProcessor_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_VerticalFormProcessor_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return VerticalFormProcessor_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in VerticalFormProcessor_Access_Array_Access_Array_Object'Class then VerticalFormProcessor_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.graphics.form.VerticalFormProcessor_Package_References;

with org.allbinary.graphics.form.VerticalFormProcessor_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with org.allbinary.canvas.Processor_Package; use org.allbinary.canvas.Processor_Package;
limited with org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package;
with org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References;

package org.allbinary.graphics.form.VerticalFormProcessor_Package is

   package Processor_Package renames Standard.org.allbinary.canvas.Processor_Package;
   package Reference_Types is
   subtype ScrollCurrentSelectionForm_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access;
   use type ScrollCurrentSelectionForm_Access;
   subtype ScrollCurrentSelectionForm_Access_Array is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array;
   use type ScrollCurrentSelectionForm_Access_Array;
   subtype ScrollCurrentSelectionForm_Access_Array_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access;
   use type ScrollCurrentSelectionForm_Access_Array_Access;
   subtype ScrollCurrentSelectionForm_Access_Array_Access_Array is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access_Array;
   use type ScrollCurrentSelectionForm_Access_Array_Access_Array;
   subtype ScrollCurrentSelectionForm_Access_Array_Access_Array_Access is org.allbinary.graphics.form.ScrollCurrentSelectionForm_Package_References.ScrollCurrentSelectionForm_Access_Array_Access_Array_Access;
   use type ScrollCurrentSelectionForm_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype VerticalFormProcessor_Access is org.allbinary.graphics.form.VerticalFormProcessor_Package_References.VerticalFormProcessor_Access;
   function "=" (Left, Right : VerticalFormProcessor_Access) return Boolean renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References."=";
   subtype VerticalFormProcessor_Access_Array is org.allbinary.graphics.form.VerticalFormProcessor_Package_References.VerticalFormProcessor_Access_Array;
   function "=" (Left, Right : VerticalFormProcessor_Access_Array) return Boolean renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References."=";
   subtype VerticalFormProcessor_Access_Array_Access is org.allbinary.graphics.form.VerticalFormProcessor_Package_References.VerticalFormProcessor_Access_Array_Access;
   function "=" (Left, Right : VerticalFormProcessor_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References."=";
   function Java_Box (Value : VerticalFormProcessor_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References.Java_Box;
   function Java_Unbox_VerticalFormProcessor_Access_Array (Value : access Java_Object'Class) return VerticalFormProcessor_Access_Array_Access renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References.Java_Unbox_VerticalFormProcessor_Access_Array;
   subtype VerticalFormProcessor_Access_Array_Access_Array is org.allbinary.graphics.form.VerticalFormProcessor_Package_References.VerticalFormProcessor_Access_Array_Access_Array;
   function "=" (Left, Right : VerticalFormProcessor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References."=";
   subtype VerticalFormProcessor_Access_Array_Access_Array_Access is org.allbinary.graphics.form.VerticalFormProcessor_Package_References.VerticalFormProcessor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : VerticalFormProcessor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References."=";
   function Java_Box (Value : VerticalFormProcessor_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References.Java_Box;
   function Java_Unbox_VerticalFormProcessor_Access_Array_Access_Array (Value : access Java_Object'Class) return VerticalFormProcessor_Access_Array_Access_Array_Access renames org.allbinary.graphics.form.VerticalFormProcessor_Package_References.Java_Unbox_VerticalFormProcessor_Access_Array_Access_Array;

   type VerticalFormProcessor is new Processor with record
      scrollCurrentSelectionForm : ScrollCurrentSelectionForm_Access;
   end record;

   procedure Initialize (This : in out VerticalFormProcessor'Class; scrollCurrentSelectionForm_Param : access ScrollCurrentSelectionForm_Package.ScrollCurrentSelectionForm'Class);
   function Create (scrollCurrentSelectionForm_Param : access ScrollCurrentSelectionForm_Package.ScrollCurrentSelectionForm'Class) return VerticalFormProcessor_Access;
   procedure process (This : in out VerticalFormProcessor);

end org.allbinary.graphics.form.VerticalFormProcessor_Package;


