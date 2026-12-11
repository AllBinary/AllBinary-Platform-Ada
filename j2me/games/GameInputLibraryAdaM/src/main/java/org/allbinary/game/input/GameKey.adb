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
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.game.input.Input_Package; pragma Elaborate (org.allbinary.game.input.Input_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.game.input.GameKey_Package is

   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   procedure Initialize_Fields (This : in out GameKey'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out GameKey'Class; key : Integer; name : Unbounded_String) is
   begin
        Input_Package.Initialize (This, key, name);
   end Initialize;

   function Create (key : Integer; name : Unbounded_String) return GameKey_Access is
      This : constant GameKey_Access := new GameKey;
   begin
      GameKey_Package.Initialize (This.all, key, name);
      return This;
   end Create;

   function toString (This : in out GameKey) return Unbounded_String is
   begin
        return StringMaker_Package.Create.append (To_Unbounded_String ("GameKey ")).append (Input_Package.Input (This).toString).toString;
   end toString;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.input.GameKey_Package");
   NULL_GAME_KEY := GameKey_Package.Create (-(1), StringUtil_Package.getInstance.NULL_STRING);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.input.GameKey_Package", Java_Static_Initializer_Error);

end org.allbinary.game.input.GameKey_Package;


