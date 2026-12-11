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
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package; use org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.logic.util.event.AllBinaryEventObject_Package; pragma Elaborate (org.allbinary.logic.util.event.AllBinaryEventObject_Package);

package body org.allbinary.game.input.event.GameKeyEvent_Package is

   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   procedure Initialize_Fields (This : in out GameKeyEvent'Class) is
   begin
      null;
      
      This.repeated := False;
      
      This.gameActionKey := 0;
      This.originalKey := 0;
   end Initialize_Fields;


   function createEvent (anyType_Param : access Java_Object'Class; sourceId : Integer; key : Integer) return GameKeyEvent_Access is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        return GameKeyEvent_Package.Create (anyType, sourceId, 0, 0, key, False);
   end createEvent;

   procedure Initialize (This : in out GameKeyEvent'Class; anyType_Param : access Java_Object'Class; sourceId : Integer; originalKey : Integer; gameActionKey : Integer; key : Integer; repeated : Boolean) is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        AllBinaryEventObject_Package.Initialize (This, anyType);
        Initialize_Fields (This);
        This.sourceId := sourceId;
        GameKeyEvent'Class (This).setOriginalKey (originalKey);
        This.key := key;
        GameKeyEvent'Class (This).setGameActionKey (gameActionKey);
        GameKeyEvent'Class (This).setRepeatEvents (repeated);
   end Initialize;

   function Create (anyType_Param : access Java_Object'Class; sourceId : Integer; originalKey : Integer; gameActionKey : Integer; key : Integer; repeated : Boolean) return GameKeyEvent_Access is
      This : constant GameKeyEvent_Access := new GameKeyEvent;
   begin
      GameKeyEvent_Package.Initialize (This.all, anyType_Param, sourceId, originalKey, gameActionKey, key, repeated);
      return This;
   end Create;

   procedure init (This : in out GameKeyEvent; anyType_Param : access Java_Object'Class) is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        GameKeyEvent'Class (This).setSource (anyType);
   end init;

   procedure setRepeatEvents (This : in out GameKeyEvent; repeated : Boolean) is
   begin
        This.repeated := repeated;
   end setRepeatEvents;

   function hasRepeatEvents (This : in out GameKeyEvent) return Boolean is
   begin
        return This.repeated;
   end hasRepeatEvents;

   function getKey (This : in out GameKeyEvent) return Integer is
   begin
        return This.key;
   end getKey;

   function toString (This : in out GameKeyEvent) return Unbounded_String is
      stringBuffer : StringMaker_Access;
   begin
        stringBuffer := StringMaker_Package.Create;
        stringBuffer.append (To_Unbounded_String ("" & ASCII.LF & "Key: "));
        stringBuffer.appendint (GameKeyEvent'Class (This).getKey);
        return stringBuffer.toString;
   end toString;

   function getOriginalKey (This : in out GameKeyEvent) return Integer is
   begin
        return This.originalKey;
   end getOriginalKey;

   procedure setOriginalKey (This : in out GameKeyEvent; originalKey : Integer) is
   begin
        This.originalKey := originalKey;
   end setOriginalKey;

   function getGameActionKey (This : in out GameKeyEvent) return Integer is
   begin
        return This.gameActionKey;
   end getGameActionKey;

   procedure setGameActionKey (This : in out GameKeyEvent; gameActionKey : Integer) is
   begin
        This.gameActionKey := gameActionKey;
   end setGameActionKey;

   function getSourceId (This : in out GameKeyEvent) return Integer is
   begin
        return This.sourceId;
   end getSourceId;

   procedure createEvent (anyType_Param : access Java_Object'Class; sourceId : Integer; key : Integer) is
      Java_Result : constant GameKeyEvent_Access := createEvent (anyType_Param => anyType_Param, sourceId => sourceId, key => key);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createEvent;

   procedure init (This : in out GameKeyEvent; Value : Unbounded_String) is
   begin
      GameKeyEvent'Class (This).init (Java_Box (Value));
   end init;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.input.event.GameKeyEvent_Package");
   NONE := GameKeyEvent_Package.Create (NullUtil_Package.getInstance.NULL_OBJECT, -(1), -(1), -(1), -(1), False);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.input.event.GameKeyEvent_Package", Java_Static_Initializer_Error);

end org.allbinary.game.input.event.GameKeyEvent_Package;


