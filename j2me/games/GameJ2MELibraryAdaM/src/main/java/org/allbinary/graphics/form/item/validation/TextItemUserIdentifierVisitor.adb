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


with org.allbinary.game.input.TextNotificationUtil_Package; use org.allbinary.game.input.TextNotificationUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.java.bool.BooleanFactory_Package; use org.allbinary.logic.java.bool.BooleanFactory_Package;
with org.allbinary.logic.string_Id.StringValidationUtil_Package; use org.allbinary.logic.string_Id.StringValidationUtil_Package;
with org.allbinary.logic.util.visitor.Visitor_Package; use org.allbinary.logic.util.visitor.Visitor_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package;
with org.allbinary.game.layer.hud.event.GameNotificationEventHandler_Package;
with org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.game.input.TextNotificationUtil_Package; pragma Elaborate (org.allbinary.game.input.TextNotificationUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.java.bool.BooleanFactory_Package; pragma Elaborate (org.allbinary.logic.java.bool.BooleanFactory_Package);
with org.allbinary.logic.string_Id.StringValidationUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringValidationUtil_Package);
with org.allbinary.logic.util.visitor.Visitor_Package; pragma Elaborate (org.allbinary.logic.util.visitor.Visitor_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.graphics.form.item.validation.TextItemUserIdentifierVisitor_Package is

   package TextNotificationUtil_Package renames Standard.org.allbinary.game.input.TextNotificationUtil_Package;
   package BooleanFactory_Package renames Standard.org.allbinary.logic.java.bool.BooleanFactory_Package;
   package StringValidationUtil_Package renames Standard.org.allbinary.logic.string_Id.StringValidationUtil_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   procedure Initialize_Fields (This : in out TextItemUserIdentifierVisitor'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
   end Initialize_Fields;


   procedure Initialize (This : in out TextItemUserIdentifierVisitor'Class) is
   begin
      Visitor_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return TextItemUserIdentifierVisitor_Access is
      This : constant TextItemUserIdentifierVisitor_Access := new TextItemUserIdentifierVisitor;
   begin
      TextItemUserIdentifierVisitor_Package.Initialize (This.all);
      return This;
   end Create;

   function visit (This : in out TextItemUserIdentifierVisitor; anyType_Param : access Java_Object'Class) return Java_Object_Access is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
      value : Unbounded_String;
      charValue : Character;
      stringValidationUtil : StringValidationUtil_Access;
      commonStrings : CommonStrings_Access;
   begin
        value := Java_Unbox (anyType);
        if (Ada.Strings.Unbounded.Length (value)) < (2) then
            charValue := Element (value, (0) + 1);
            stringValidationUtil := StringValidationUtil_Package.getInstance;
            if stringValidationUtil.isNumber (value) then
                return Java_Box (BooleanFactory_Package.getInstance.TRUE);
            elsif TextItemUserIdentifierVisitor'Class (This).isLetter (charValue) then
                return Java_Box (BooleanFactory_Package.getInstance.TRUE);
            else
                begin
                    TextNotificationUtil_Package.getInstance.fireError (To_Unbounded_String ("Only Letters & Numbers Allowed"));
                exception
                    when Java_Occurrence : others =>
                        declare
                            e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                        begin
                    commonStrings := CommonStrings_Package.getInstance;
                    This.logUtil.put (commonStrings.EXCEPTION_Id, TextItemUserIdentifierVisitor_Access'(This'Unchecked_Access), commonStrings.VISIT, e);
                        end;
                end;
                return Java_Box (BooleanFactory_Package.getInstance.FALSE);
            end if;
        else
            return Java_Box (BooleanFactory_Package.getInstance.FALSE);
        end if;
   end visit;

   function isLetter (This : in out TextItemUserIdentifierVisitor; charValue : Character) return Boolean is
      value : Integer;
   begin
        value := Integer (Character'Pos (charValue));
        return ((((value) > (64)) and then ((value) < (91)))) or else ((((value) > (96)) and then ((value) < (123))));
   end isLetter;

   procedure visit (This : in out TextItemUserIdentifierVisitor; anyType_Param : access Java_Object'Class) is
      Java_Result : constant Java_Object_Access := TextItemUserIdentifierVisitor'Class (This).visit (anyType_Param => anyType_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end visit;

   procedure isLetter (This : in out TextItemUserIdentifierVisitor; charValue : Character) is
      Java_Result : constant Boolean := TextItemUserIdentifierVisitor'Class (This).isLetter (charValue => charValue);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isLetter;

   function visit (This : in out TextItemUserIdentifierVisitor; Value : Unbounded_String) return Java_Object_Access is
   begin
      return TextItemUserIdentifierVisitor'Class (This).visit (Java_Box (Value));
   end visit;

   procedure visit (This : in out TextItemUserIdentifierVisitor; Value : Unbounded_String) is
      Java_Result : constant Java_Object_Access := TextItemUserIdentifierVisitor'Class (This).visit (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end visit;

end org.allbinary.graphics.form.item.validation.TextItemUserIdentifierVisitor_Package;


