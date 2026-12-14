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


with org.allbinary.media.audio.CompositeSound_Package; use org.allbinary.media.audio.CompositeSound_Package;
with org.allbinary.media.audio.Sound_Package; use org.allbinary.media.audio.Sound_Package;
with org.allbinary.media.audio.CompositeSound_Package; pragma Elaborate (org.allbinary.media.audio.CompositeSound_Package);

package body org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package is

   procedure Initialize_Fields (This : in out DropWeaponSound'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out DropWeaponSound'Class) is
   begin
        CompositeSound_Package.Initialize (This, To_Unbounded_String ("resource:/wav/mine.wav"));
   end Initialize;

   function Create return DropWeaponSound_Access is
      This : constant DropWeaponSound_Access := new DropWeaponSound;
   begin
      DropWeaponSound_Package.Initialize (This.all);
      return This;
   end Create;

   function getInstance return Sound_Access is
   begin
        return DropWeaponSound_Package.soundInterface;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package");
   soundInterface := Sound_Access (DropWeaponSound_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package", Java_Static_Initializer_Error);

end org.allbinary.ag.weapon.media.audio.DropWeaponSound_Package;


