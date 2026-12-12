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
with org.allbinary.media.audio.Sound_Package;
with org.allbinary.media.audio.CompositeSound_Package; pragma Elaborate (org.allbinary.media.audio.CompositeSound_Package);

package body org.allbinary.media.audio.GameYouLoseSound_Package is

   procedure Initialize_Fields (This : in out GameYouLoseSound'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out GameYouLoseSound'Class) is
   begin
        CompositeSound_Package.Initialize (This, To_Unbounded_String ("resource:/wav/youlose.wav"));
   end Initialize;

   function Create return GameYouLoseSound_Access is
      This : constant GameYouLoseSound_Access := new GameYouLoseSound;
   begin
      GameYouLoseSound_Package.Initialize (This.all);
      return This;
   end Create;

   function getInstance return Sound_Access is
   begin
        return GameYouLoseSound_Package.soundInterface;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.media.audio.GameYouLoseSound_Package");
   soundInterface := Sound_Access (GameYouLoseSound_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.media.audio.GameYouLoseSound_Package", Java_Static_Initializer_Error);

end org.allbinary.media.audio.GameYouLoseSound_Package;


