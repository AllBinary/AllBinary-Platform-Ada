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


with org.allbinary.graphics.color.BasicColor_Package; use org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.graphics.color.BasicColor_Package_References;
with org.allbinary.graphics.color.BasicColorFactory_Package; use org.allbinary.graphics.color.BasicColorFactory_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package; use org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.graphics.color.BasicColorFactory_Package; pragma Elaborate (org.allbinary.graphics.color.BasicColorFactory_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.logic.util.event.AllBinaryEventObject_Package; pragma Elaborate (org.allbinary.logic.util.event.AllBinaryEventObject_Package);

package body org.allbinary.game.layer.hud.event.GameNotificationEvent_Package is

   package BasicColorFactory_Package renames Standard.org.allbinary.graphics.color.BasicColorFactory_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype BasicColor_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access;
   function "=" (Left, Right : BasicColor_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   subtype BasicColor_Access_Array_Access_Array_Access is org.allbinary.graphics.color.BasicColor_Package_References.BasicColor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicColor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.color.BasicColor_Package_References."=";
   procedure Initialize_Fields (This : in out GameNotificationEvent'Class) is
   begin
      null;
      This.string_Id := StringUtil_Package.getInstance.EMPTY_STRING;
      
      This.basicColor := BasicColor_Access (BasicColorFactory_Package.getInstance.BLACK);
      
   end Initialize_Fields;


   procedure Initialize (This : in out GameNotificationEvent'Class; anyType_Param : access Java_Object'Class; string_Id : Unbounded_String; seconds : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class; permanent : Boolean) is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
      basicColor : constant BasicColor_Access := BasicColor_Access (basicColor_Param);
   begin
        AllBinaryEventObject_Package.Initialize (This, anyType);
        Initialize_Fields (This);
        GameNotificationEvent'Class (This).setString (string_Id);
        This.seconds := seconds;
        GameNotificationEvent'Class (This).setBasicColorP (basicColor);
        This.removeable := permanent;
   end Initialize;

   function Create (anyType_Param : access Java_Object'Class; string_Id : Unbounded_String; seconds : Integer; basicColor_Param : access BasicColor_Package.BasicColor'Class; permanent : Boolean) return GameNotificationEvent_Access is
      This : constant GameNotificationEvent_Access := new GameNotificationEvent;
   begin
      GameNotificationEvent_Package.Initialize (This.all, anyType_Param, string_Id, seconds, basicColor_Param, permanent);
      return This;
   end Create;

   function getString (This : in out GameNotificationEvent) return Unbounded_String is
   begin
        return This.string_Id;
   end getString;

   function getSeconds (This : in out GameNotificationEvent) return Integer is
   begin
        return This.seconds;
   end getSeconds;

   function getBasicColorP (This : in out GameNotificationEvent) return BasicColor_Access is
   begin
        return This.basicColor;
   end getBasicColorP;

   function getPermanent (This : in out GameNotificationEvent) return Boolean is
   begin
        return This.removeable;
   end getPermanent;

   procedure setString (This : in out GameNotificationEvent; string_Id : Unbounded_String) is
   begin
        This.string_Id := string_Id;
   end setString;

   procedure setBasicColorP (This : in out GameNotificationEvent; basicColor_Param : access BasicColor_Package.BasicColor'Class) is
      basicColor : constant BasicColor_Access := BasicColor_Access (basicColor_Param);
   begin
        This.basicColor := basicColor;
   end setBasicColorP;

end org.allbinary.game.layer.hud.event.GameNotificationEvent_Package;


