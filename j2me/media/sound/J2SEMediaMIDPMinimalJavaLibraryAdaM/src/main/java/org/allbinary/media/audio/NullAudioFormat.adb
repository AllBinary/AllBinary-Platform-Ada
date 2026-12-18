-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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


with javax.sound.sampled.AudioFormat_Package; use javax.sound.sampled.AudioFormat_Package;
with javax.sound.sampled.AudioFormat_Encoding_Package; use javax.sound.sampled.AudioFormat_Encoding_Package;

package body org.allbinary.media.audio.NullAudioFormat_Package is

   package AudioFormat_Encoding_Package renames Standard.javax.sound.sampled.AudioFormat_Encoding_Package;
   procedure Initialize_Fields (This : in out NullAudioFormat'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullAudioFormat'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullAudioFormat_Access is
      This : constant NullAudioFormat_Access := new NullAudioFormat;
   begin
      NullAudioFormat_Package.Initialize (This.all);
      return This;
   end Create;


begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.media.audio.NullAudioFormat_Package");
   NULL_AUDIO_FORMAT := AudioFormat_Package.Create (AudioFormat_Encoding_Package.PCM_UNSIGNED, 0.0, 0, 0, 0, 0.0, False);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.media.audio.NullAudioFormat_Package", Java_Static_Initializer_Error);

end org.allbinary.media.audio.NullAudioFormat_Package;


