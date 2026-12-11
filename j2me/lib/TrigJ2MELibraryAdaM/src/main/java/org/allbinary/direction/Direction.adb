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


with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);

package body org.allbinary.direction.Direction_Package is

   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   procedure Initialize_Fields (This : in out Direction'Class) is
   begin
      null;
      
      
      
      
   end Initialize_Fields;


   procedure Initialize (This : in out Direction'Class; name : Unbounded_String; otherName : Unbounded_String; value : Integer; frameFactor : Integer) is
   begin
      Initialize_Fields (This);
        This.name := name;
        This.otherName := otherName;
        This.value := value;
        This.frameFactor := frameFactor;
        Direction_Package.directionArray (value) := Direction_Access'(This'Unchecked_Access);
   end Initialize;

   function Create (name : Unbounded_String; otherName : Unbounded_String; value : Integer; frameFactor : Integer) return Direction_Access is
      This : constant Direction_Access := new Direction;
   begin
      Direction_Package.Initialize (This.all, name, otherName, value, frameFactor);
      return This;
   end Create;

   function getInstance (direction_Var : Integer) return Direction_Access is
   begin
        return Direction_Package.directionArray (direction_Var);
   end getInstance;

   function getValue (This : in out Direction) return Integer is
   begin
        return This.value;
   end getValue;

   function getFrameFactor (This : in out Direction) return Integer is
   begin
        return This.frameFactor;
   end getFrameFactor;

   function getOtherName (This : in out Direction) return Unbounded_String is
   begin
        return This.otherName;
   end getOtherName;

   function getName (This : in out Direction) return Unbounded_String is
   begin
        return This.name;
   end getName;

   function toString (This : in out Direction) return Unbounded_String is
      stringBuffer : StringMaker_Access;
   begin
        stringBuffer := StringMaker_Package.Create;
        stringBuffer.append (To_Unbounded_String ("Direction: "));
        stringBuffer.append (Direction'Class (This).getName);
        stringBuffer.append (To_Unbounded_String (" Or: "));
        stringBuffer.append (Direction'Class (This).getOtherName);
        stringBuffer.append (To_Unbounded_String (" Value: "));
        stringBuffer.appendint (This.value);
        return stringBuffer.toString;
   end toString;

   procedure getInstance (direction_Var : Integer) is
      Java_Result : constant Direction_Access := getInstance (direction_Var => direction_Var);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.direction.Direction_Package");
   directionArray := new Direction_Access_Array'(0 .. (13) - 1 => null);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.direction.Direction_Package", Java_Static_Initializer_Error);

end org.allbinary.direction.Direction_Package;


