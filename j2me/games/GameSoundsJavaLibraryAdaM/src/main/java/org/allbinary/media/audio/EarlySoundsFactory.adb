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


with org.allbinary.media.audio.Sound_Package; use org.allbinary.media.audio.Sound_Package;
with org.allbinary.media.audio.Sound_Package_References;
with org.allbinary.media.audio.SelectSound_Package; use org.allbinary.media.audio.SelectSound_Package;
with org.allbinary.media.audio.ErrorSound_Package; use org.allbinary.media.audio.ErrorSound_Package;
with org.allbinary.media.audio.CompositeSound_Package;
with org.allbinary.media.audio.ErrorSound_Package;
with org.allbinary.media.audio.SelectSound_Package;
with org.allbinary.media.audio.Sound_Package;
with org.allbinary.media.audio.BaseSoundsFactory_Package; pragma Elaborate (org.allbinary.media.audio.BaseSoundsFactory_Package);
with org.allbinary.media.audio.ErrorSound_Package; pragma Elaborate (org.allbinary.media.audio.ErrorSound_Package);
with org.allbinary.media.audio.SelectSound_Package; pragma Elaborate (org.allbinary.media.audio.SelectSound_Package);

package body org.allbinary.media.audio.EarlySoundsFactory_Package is

   subtype Sound_Access is org.allbinary.media.audio.Sound_Package_References.Sound_Access;
   function "=" (Left, Right : Sound_Access) return Boolean renames org.allbinary.media.audio.Sound_Package_References."=";
   subtype Sound_Access_Array is org.allbinary.media.audio.Sound_Package_References.Sound_Access_Array;
   function "=" (Left, Right : Sound_Access_Array) return Boolean renames org.allbinary.media.audio.Sound_Package_References."=";
   subtype Sound_Access_Array_Access is org.allbinary.media.audio.Sound_Package_References.Sound_Access_Array_Access;
   function "=" (Left, Right : Sound_Access_Array_Access) return Boolean renames org.allbinary.media.audio.Sound_Package_References."=";
   subtype Sound_Access_Array_Access_Array is org.allbinary.media.audio.Sound_Package_References.Sound_Access_Array_Access_Array;
   function "=" (Left, Right : Sound_Access_Array_Access_Array) return Boolean renames org.allbinary.media.audio.Sound_Package_References."=";
   subtype Sound_Access_Array_Access_Array_Access is org.allbinary.media.audio.Sound_Package_References.Sound_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Sound_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.audio.Sound_Package_References."=";
   procedure Initialize_Fields (This : in out EarlySoundsFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out EarlySoundsFactory'Class) is
   begin
      BaseSoundsFactory_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return EarlySoundsFactory_Access is
      This : constant EarlySoundsFactory_Access := new EarlySoundsFactory;
   begin
      EarlySoundsFactory_Package.Initialize (This.all);
      return This;
   end Create;


   --  throws Exception
   function getSoundInterfaceArray (This : in out EarlySoundsFactory) return Sound_Access_Array_Access is
      soundInterfaceArray : Sound_Access_Array_Access;
      index : Integer;
   begin
        soundInterfaceArray := new Sound_Access_Array'(0 .. (2) - 1 => null);
        index := 0;
        soundInterfaceArray (Java_Post_Increment (index)) := SelectSound_Package.getInstance;
        soundInterfaceArray (Java_Post_Increment (index)) := ErrorSound_Package.getInstance;
        return soundInterfaceArray;
   end getSoundInterfaceArray;

   function getInstance return EarlySoundsFactory_Access is
   begin
        return EarlySoundsFactory_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.media.audio.EarlySoundsFactory_Package");
   instance := EarlySoundsFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.media.audio.EarlySoundsFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.media.audio.EarlySoundsFactory_Package;


