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


with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.game.paint.help.UpdateMyFontProperties_Package is

   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   procedure Initialize_Fields (This : in out UpdateMyFontProperties'Class) is
   begin
      null;
      This.actionStringArray := StringUtil_Package.getInstance.getArrayInstance;
      This.keymappingBeginWidthArray := NullUtil_Package.getInstance.NULL_INT_ARRAY;
      This.actionStringDeltaXArray := NullUtil_Package.getInstance.NULL_INT_ARRAY;
      This.inputDeltaXArray := NullUtil_Package.getInstance.NULL_INT_ARRAY_ARRAY;
      This.sepArray := StringUtil_Package.getInstance.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS;
      This.sepWidthArray := NullUtil_Package.getInstance.NULL_INT_ARRAY_ARRAY;
      This.charHeight := 0;
   end Initialize_Fields;

   procedure Initialize (This : in out UpdateMyFontProperties'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return UpdateMyFontProperties_Access is
      This : constant UpdateMyFontProperties_Access := new UpdateMyFontProperties;
   begin
      UpdateMyFontProperties_Package.Initialize (This.all);
      return This;
   end Create;


end org.allbinary.game.paint.help.UpdateMyFontProperties_Package;


