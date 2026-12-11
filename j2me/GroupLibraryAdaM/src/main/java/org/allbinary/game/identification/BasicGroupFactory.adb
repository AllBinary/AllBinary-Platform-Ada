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
with org.allbinary.game.identification.Group_Package; use org.allbinary.game.identification.Group_Package;
with org.allbinary.game.identification.Group_Package_References;
with org.allbinary.game.identification.Group_Package;
with org.allbinary.game.identification.GroupInterface_Package;
with org.allbinary.game.identification.Group_Package; pragma Elaborate (org.allbinary.game.identification.Group_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);

package body org.allbinary.game.identification.BasicGroupFactory_Package is

   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   subtype Group_Access is org.allbinary.game.identification.Group_Package_References.Group_Access;
   function "=" (Left, Right : Group_Access) return Boolean renames org.allbinary.game.identification.Group_Package_References."=";
   subtype Group_Access_Array is org.allbinary.game.identification.Group_Package_References.Group_Access_Array;
   function "=" (Left, Right : Group_Access_Array) return Boolean renames org.allbinary.game.identification.Group_Package_References."=";
   subtype Group_Access_Array_Access is org.allbinary.game.identification.Group_Package_References.Group_Access_Array_Access;
   function "=" (Left, Right : Group_Access_Array_Access) return Boolean renames org.allbinary.game.identification.Group_Package_References."=";
   subtype Group_Access_Array_Access_Array is org.allbinary.game.identification.Group_Package_References.Group_Access_Array_Access_Array;
   function "=" (Left, Right : Group_Access_Array_Access_Array) return Boolean renames org.allbinary.game.identification.Group_Package_References."=";
   subtype Group_Access_Array_Access_Array_Access is org.allbinary.game.identification.Group_Package_References.Group_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Group_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.identification.Group_Package_References."=";
   procedure Initialize_Fields (This : in out BasicGroupFactory'Class) is
   begin
      null;
      This.NAME := To_Unbounded_String ("GROUP_NAME");
      This.NO_SUCH_GROUP := To_Unbounded_String ("No Such Group: ");
      This.GOOD := Group_Package.Create (To_Unbounded_String ("Good Guys"), Java_To_Short (Long_Long_Integer (0)));
      This.ENEMY := Group_Package.Create (To_Unbounded_String ("Bad Guys"), Java_To_Short (Long_Long_Integer (1)));
      This.ENEMY_ON_LEVEL := Group_Package.Create (To_Unbounded_String ("Bad Guys on Level"), Java_To_Short (Long_Long_Integer (2)));
      This.NONE := Group_Package.Create (To_Unbounded_String ("Not On A Team"), Java_To_Short (Long_Long_Integer (3)));
      This.GOOD_ARRAY := new Group_Access_Array'(0 => This.GOOD);
      This.ENEMY_ARRAY := new Group_Access_Array'(0 => This.ENEMY);
      This.ENEMY_ON_LEVEL_ARRAY := new Group_Access_Array'(This.ENEMY, This.ENEMY_ON_LEVEL);
      This.NONE_ARRAY := new Group_Access_Array'(0 => This.NONE);
   end Initialize_Fields;

   procedure Initialize (This : in out BasicGroupFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return BasicGroupFactory_Access is
      This : constant BasicGroupFactory_Access := new BasicGroupFactory;
   begin
      BasicGroupFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return BasicGroupFactory_Access is
   begin
        if (Java_Object_Access (BasicGroupFactory_Package.instance)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            BasicGroupFactory_Package.instance := Java_Object_Access (BasicGroupFactory_Package.Create);
        end if;
        return BasicGroupFactory_Access (BasicGroupFactory_Package.instance);
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.identification.BasicGroupFactory_Package");
   instance := NullUtil_Package.getInstance.NULL_OBJECT;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.identification.BasicGroupFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.identification.BasicGroupFactory_Package;


