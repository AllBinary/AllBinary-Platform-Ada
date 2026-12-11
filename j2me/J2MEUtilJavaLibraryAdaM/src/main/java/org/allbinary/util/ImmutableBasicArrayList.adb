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


with jsinterop.annotations.JsType_Package; use jsinterop.annotations.JsType_Package;
with org.allbinary.logic.communication.log.ForcedLogUtil_Package; use org.allbinary.logic.communication.log.ForcedLogUtil_Package;
with org.allbinary.util.ArrayUtil_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.logic.math.MathUtil_Package;
with org.allbinary.logic.communication.log.ForcedLogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.ForcedLogUtil_Package);
with org.allbinary.util.BasicArrayListS_Package; pragma Elaborate (org.allbinary.util.BasicArrayListS_Package);

package body org.allbinary.util.ImmutableBasicArrayList_Package is

   package JsType_Package renames Standard.jsinterop.annotations.JsType_Package;
   package ForcedLogUtil_Package renames Standard.org.allbinary.logic.communication.log.ForcedLogUtil_Package;
   procedure Initialize_Fields (This : in out ImmutableBasicArrayList'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out ImmutableBasicArrayList'Class; name : Unbounded_String; size : Integer) is
   begin
        BasicArrayListS_Package.Initialize (This, size);
        Initialize_Fields (This);
        This.name := name;
   end Initialize;

   function Create (name : Unbounded_String; size : Integer) return ImmutableBasicArrayList_Access is
      This : constant ImmutableBasicArrayList_Access := new ImmutableBasicArrayList;
   begin
      ImmutableBasicArrayList_Package.Initialize (This.all, name, size);
      return This;
   end Create;

   function add (This : in out ImmutableBasicArrayList; e_Param : access Java_Object'Class) return Boolean is
      e : constant Java_Object_Access := Java_Object_Access (e_Param);
   begin
        ForcedLogUtil_Package.log (This.name, ImmutableBasicArrayList_Access'(This'Unchecked_Access));
        return True;
   end add;

   procedure addAt (This : in out ImmutableBasicArrayList; index : Integer; element_Param : access Java_Object'Class) is
      element : constant Java_Object_Access := Java_Object_Access (element_Param);
   begin
        ForcedLogUtil_Package.log (This.name, ImmutableBasicArrayList_Access'(This'Unchecked_Access));
   end addAt;

   function toString (This : in out ImmutableBasicArrayList) return Unbounded_String is
   begin
        return This.name;
   end toString;

   procedure add (This : in out ImmutableBasicArrayList; e_Param : access Java_Object'Class) is
      Java_Result : constant Boolean := ImmutableBasicArrayList'Class (This).add (e_Param => e_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end add;

   function add (This : in out ImmutableBasicArrayList; Value : Unbounded_String) return Boolean is
   begin
      return ImmutableBasicArrayList'Class (This).add (Java_Box (Value));
   end add;

   procedure add (This : in out ImmutableBasicArrayList; Value : Unbounded_String) is
      Java_Result : constant Boolean := ImmutableBasicArrayList'Class (This).add (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end add;

end org.allbinary.util.ImmutableBasicArrayList_Package;


