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


with org.allbinary.thread.ARunnable_Package; use org.allbinary.thread.ARunnable_Package;
with java.io.ByteArrayInputStream_Package; use java.io.ByteArrayInputStream_Package;
with java.io.InputStream_Package; use java.io.InputStream_Package;
with javax.microedition.media.Control_Package; use javax.microedition.media.Control_Package;
with javax.microedition.media.MediaException_Package; use javax.microedition.media.MediaException_Package;
with javax.microedition.media.PlayerListener_Package; use javax.microedition.media.PlayerListener_Package;
with javax.sound.sampled.AudioInputStream_Package; use javax.sound.sampled.AudioInputStream_Package;
with javax.sound.sampled.AudioSystem_Package; use javax.sound.sampled.AudioSystem_Package;
with javax.sound.sampled.Clip_Package; use javax.sound.sampled.Clip_Package;
with javax.sound.sampled.FloatControl_Package; use javax.sound.sampled.FloatControl_Package;
with javax.sound.sampled.LineEvent_Package; use javax.sound.sampled.LineEvent_Package;
with javax.sound.sampled.LineListener_Package; use javax.sound.sampled.LineListener_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.thread.MusicThreadPool_Package; use org.allbinary.thread.MusicThreadPool_Package;
with javax.sound.sampled.FloatControl_Type_Package; use javax.sound.sampled.FloatControl_Type_Package;
with javax.sound.sampled.LineEvent_Type_Package; use javax.sound.sampled.LineEvent_Type_Package;
with org.allbinary.media.audio.NullAudioFormat_Package; use org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullClip_Package; use org.allbinary.media.audio.NullClip_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package;
with org.allbinary.media.audio.NullControl_Package; use org.allbinary.media.audio.NullControl_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullClip_Package;
with org.allbinary.media.audio.NullControl_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package;
with javax.microedition.media.Player_Package;
with org.allbinary.thread.PriorityRunnable_Package;
with org.allbinary.thread.ThreadPool_Package;
with javax.microedition.media.PlayerListener_Package; pragma Elaborate (javax.microedition.media.PlayerListener_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);
with org.allbinary.media.audio.BasicPlayer_Package; pragma Elaborate (org.allbinary.media.audio.BasicPlayer_Package);
with org.allbinary.media.audio.NullAudioFormat_Package; pragma Elaborate (org.allbinary.media.audio.NullAudioFormat_Package);
with org.allbinary.media.audio.NullClip_Package; pragma Elaborate (org.allbinary.media.audio.NullClip_Package);
with org.allbinary.media.audio.NullControl_Package; pragma Elaborate (org.allbinary.media.audio.NullControl_Package);
with org.allbinary.thread.MusicThreadPool_Package; pragma Elaborate (org.allbinary.thread.MusicThreadPool_Package);

package body org.allbinary.media.audio.PCClipWavPlayer_Package is

   package ByteArrayInputStream_Package renames Standard.java.io.ByteArrayInputStream_Package;
   package MediaException_Package renames Standard.javax.microedition.media.MediaException_Package;
   package PlayerListener_Package renames Standard.javax.microedition.media.PlayerListener_Package;
   package AudioSystem_Package renames Standard.javax.sound.sampled.AudioSystem_Package;
   package FloatControl_Package renames Standard.javax.sound.sampled.FloatControl_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package MusicThreadPool_Package renames Standard.org.allbinary.thread.MusicThreadPool_Package;
   package FloatControl_Type_Package renames Standard.javax.sound.sampled.FloatControl_Type_Package;
   package LineEvent_Type_Package renames Standard.javax.sound.sampled.LineEvent_Type_Package;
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
   procedure Initialize_Fields (This : in out PCClipWavPlayer'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      
      
   end Initialize_Fields;


   procedure Initialize (This : in out PCClipWavPlayer'Class; inputStream_Param : access InputStream_Package.InputStream'Class) is
      inputStream : constant InputStream_Access := InputStream_Access (inputStream_Param);
      audioInputStream : AudioInputStream_Access;
      clip : Clip_Access;
   begin
      BasicPlayer_Package.Initialize (This);
      Initialize_Fields (This);
        audioInputStream := AudioInputStream_Package.Create (ByteArrayInputStream_Package.Create (NullUtil_Package.getInstance.NULL_BYTE_ARRAY), NullAudioFormat_Package.NULL_AUDIO_FORMAT, 0);
        clip := Clip_Access (NullClip_Package.Create);
        begin
            audioInputStream := AudioSystem_Package.getAudioInputStream (inputStream);
            clip := PCClipWavPlayer'Class (This).create (audioInputStream);
            if (clip) = (null) then
                This.logUtil.put (To_Unbounded_String ("Clip was null"), PCClipWavPlayer_Access'(This'Unchecked_Access), This.commonStrings.CONSTRUCTOR, Java_New_Exception ("Exception"));
                Java_Throw (Java_New_Exception ("RuntimeException"));
            end if;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            This.logUtil.put (This.commonStrings.EXCEPTION_Id, PCClipWavPlayer_Access'(This'Unchecked_Access), This.commonStrings.CONSTRUCTOR, e);
                end;
        end;
        This.audioInputStream := audioInputStream;
        This.clip := clip;
   end Initialize;

   function Create (inputStream_Param : access InputStream_Package.InputStream'Class) return PCClipWavPlayer_Access is
      This : constant PCClipWavPlayer_Access := new PCClipWavPlayer;
   begin
      PCClipWavPlayer_Package.Initialize (This.all, inputStream_Param);
      return This;
   end Create;

   procedure close (This : in out PCClipWavPlayer) is
   begin
        MusicThreadPool_Package.getInstance.runTask (PCClipWavPlayer_Anon_close_1_Package.Create (PCClipWavPlayer_Access'(This'Unchecked_Access)));
   end close;

   --  throws Exception
   procedure close2 (This : in out PCClipWavPlayer) is
   begin
        This.clip.drain;
        This.clip.flush;
        This.clip.close;
   end close2;

   function getContentType (This : in out PCClipWavPlayer) return Unbounded_String is
   begin
        return StringUtil_Package.getInstance.EMPTY_STRING;
   end getContentType;

   --  throws MediaException
   procedure start (This : in out PCClipWavPlayer) is
   begin
        MusicThreadPool_Package.getInstance.runTask (PCClipWavPlayer_Anon_start_1_Package.Create (PCClipWavPlayer_Access'(This'Unchecked_Access)));
   end start;

   --  throws Exception
   procedure start2 (This : in out PCClipWavPlayer) is
   begin
        This.clip.setFramePosition (0);
        This.clip.loop_Id (PCClipWavPlayer'Class (This).getLoopCount);
        This.clip.start;
        BasicPlayer_Package.BasicPlayer (This).start;
   end start2;

   --  throws Exception
   function create (This : in out PCClipWavPlayer; audioInputStream_Param : access AudioInputStream_Package.AudioInputStream'Class) return Clip_Access is
      audioInputStream : constant AudioInputStream_Access := AudioInputStream_Access (audioInputStream_Param);
      clip : Clip_Access;
   begin
        clip := AudioSystem_Package.getClip;
        clip.addLineListener (PCClipWavPlayer_Access'(This'Unchecked_Access));
        clip.open (audioInputStream);
        return clip;
   end create;

   --  throws MediaException
   procedure stop (This : in out PCClipWavPlayer) is
   begin
        MusicThreadPool_Package.getInstance.runTask (PCClipWavPlayer_Anon_stop_1_Package.Create (PCClipWavPlayer_Access'(This'Unchecked_Access)));
   end stop;

   --  throws Exception
   procedure stop2 (This : in out PCClipWavPlayer) is
   begin
        This.clip.stop;
        BasicPlayer_Package.BasicPlayer (This).stop;
   end stop2;

   function getControl (This : in out PCClipWavPlayer; controlType : Unbounded_String) return Control_Access is
   begin
        return Control_Access (NullControl_Package.Create);
   end getControl;

   function getControls (This : in out PCClipWavPlayer) return Control_Access_Array_Access is
   begin
        return new Control_Access_Array'(0 .. (0) - 1 => null);
   end getControls;

   procedure setVolume (This : in out PCClipWavPlayer; leftVolume : Integer; rightVolume : Integer) is
   begin
        PCClipWavPlayer'Class (This).setVolumeF (((Float (leftVolume))) / (100.0));
   end setVolume;

   function getVolume (This : in out PCClipWavPlayer) return Float is
      masterGainFloatControl : FloatControl_Access;
   begin
        masterGainFloatControl := FloatControl_Access (This.clip.getControl (FloatControl_Type_Package.MASTER_GAIN));
        return Float ((10.0) ** Natural ((masterGainFloatControl.getValue) / (20.0)));
   end getVolume;

   procedure setVolumeF (This : in out PCClipWavPlayer; volume : Float) is
      masterGainFloatControl : FloatControl_Access;
   begin
        if ((volume) < (0.0)) or else ((volume) > (1.0)) then
            Java_Throw (Java_New_Exception ("IllegalArgumentException", To_Unbounded_String ("Volume: ") & Java_Image (volume)));
        end if;
        masterGainFloatControl := FloatControl_Access (This.clip.getControl (FloatControl_Type_Package.MASTER_GAIN));
        masterGainFloatControl.setValue ((20.0) * (Float (Ada.Numerics.Long_Elementary_Functions.Log10 (Long_Float (volume)))));
   end setVolumeF;

   function getDuration (This : in out PCClipWavPlayer) return Long_Long_Integer is
   begin
        return (This.clip.getMicrosecondLength) / (1000);
   end getDuration;

   procedure update (This : in out PCClipWavPlayer; event_Param : access LineEvent_Package.LineEvent'Class) is
      event : constant LineEvent_Access := LineEvent_Access (event_Param);
      size : Integer;
      listener : PlayerListener_Access;
      index : Integer;
   begin
        if event.getType.equals (LineEvent_Type_Package.STOP) then
            size := This.listenersList.size;
            for index in 0 .. (size) - 1 loop
                listener := PlayerListener_Access (This.listenersList.get (size));
                listener.playerUpdate (PCClipWavPlayer_Access'(This'Unchecked_Access), PlayerListener_Package.END_OF_MEDIA, null);
            end loop;
        end if;
   end update;

   procedure create (This : in out PCClipWavPlayer; audioInputStream_Param : access AudioInputStream_Package.AudioInputStream'Class) is
      Java_Result : constant Clip_Access := PCClipWavPlayer'Class (This).create (audioInputStream_Param => audioInputStream_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end create;

   procedure getControl (This : in out PCClipWavPlayer; controlType : Unbounded_String) is
      Java_Result : constant Control_Access := PCClipWavPlayer'Class (This).getControl (controlType => controlType);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getControl;

end org.allbinary.media.audio.PCClipWavPlayer_Package;


with org.allbinary.thread.ARunnable_Package; use org.allbinary.thread.ARunnable_Package;
with java.io.ByteArrayInputStream_Package; use java.io.ByteArrayInputStream_Package;
with java.io.InputStream_Package; use java.io.InputStream_Package;
with javax.microedition.media.Control_Package; use javax.microedition.media.Control_Package;
with javax.microedition.media.MediaException_Package; use javax.microedition.media.MediaException_Package;
with javax.microedition.media.PlayerListener_Package; use javax.microedition.media.PlayerListener_Package;
with javax.sound.sampled.AudioInputStream_Package; use javax.sound.sampled.AudioInputStream_Package;
with javax.sound.sampled.AudioSystem_Package; use javax.sound.sampled.AudioSystem_Package;
with javax.sound.sampled.Clip_Package; use javax.sound.sampled.Clip_Package;
with javax.sound.sampled.FloatControl_Package; use javax.sound.sampled.FloatControl_Package;
with javax.sound.sampled.LineEvent_Package; use javax.sound.sampled.LineEvent_Package;
with javax.sound.sampled.LineListener_Package; use javax.sound.sampled.LineListener_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.thread.MusicThreadPool_Package; use org.allbinary.thread.MusicThreadPool_Package;
with javax.sound.sampled.FloatControl_Type_Package; use javax.sound.sampled.FloatControl_Type_Package;
with javax.sound.sampled.LineEvent_Type_Package; use javax.sound.sampled.LineEvent_Type_Package;
with org.allbinary.media.audio.BasicPlayer_Package; use org.allbinary.media.audio.BasicPlayer_Package;
with org.allbinary.media.audio.NullAudioFormat_Package; use org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullClip_Package; use org.allbinary.media.audio.NullClip_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package;
with org.allbinary.media.audio.NullControl_Package; use org.allbinary.media.audio.NullControl_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package; use org.allbinary.media.audio.PCClipWavPlayer_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package_References;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.media.audio.BasicPlayer_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullClip_Package;
with org.allbinary.media.audio.NullControl_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package;
with javax.microedition.media.Player_Package;
with org.allbinary.thread.PriorityRunnable_Package;
with org.allbinary.thread.ThreadPool_Package;

package body org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package is

   package ByteArrayInputStream_Package renames Standard.java.io.ByteArrayInputStream_Package;
   package MediaException_Package renames Standard.javax.microedition.media.MediaException_Package;
   package PlayerListener_Package renames Standard.javax.microedition.media.PlayerListener_Package;
   package AudioSystem_Package renames Standard.javax.sound.sampled.AudioSystem_Package;
   package FloatControl_Package renames Standard.javax.sound.sampled.FloatControl_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package MusicThreadPool_Package renames Standard.org.allbinary.thread.MusicThreadPool_Package;
   package FloatControl_Type_Package renames Standard.javax.sound.sampled.FloatControl_Type_Package;
   package LineEvent_Type_Package renames Standard.javax.sound.sampled.LineEvent_Type_Package;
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
   subtype PCClipWavPlayer_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access_Array is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access_Array;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access_Array) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access_Array_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   procedure Initialize_Fields (This : in out PCClipWavPlayer_Anon_close_1'Class) is
   begin
      null;
      
   end Initialize_Fields;

    
   procedure Initialize (This : in out PCClipWavPlayer_Anon_close_1'Class; jouter_Param : access PCClipWavPlayer_Package.PCClipWavPlayer'Class) is
      jouter : constant PCClipWavPlayer_Access := PCClipWavPlayer_Access (jouter_Param);
   begin
            ARunnable_Package.Initialize (This);
            Initialize_Fields (This);
            This.jouter := jouter;
   end Initialize;

   function Create (jouter_Param : access PCClipWavPlayer_Package.PCClipWavPlayer'Class) return PCClipWavPlayer_Anon_close_1_Access is
      This : constant PCClipWavPlayer_Anon_close_1_Access := new PCClipWavPlayer_Anon_close_1;
   begin
      PCClipWavPlayer_Anon_close_1_Package.Initialize (This.all, jouter_Param);
      return This;
   end Create;
    
   procedure run (This : in out PCClipWavPlayer_Anon_close_1) is
   begin
            begin
                This.jouter.close2;
            exception
                when Java_Occurrence : others =>
                    declare
                        e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                    begin
                PreLogUtil_Package.putOE (This.commonStrings.EXCEPTION_Id, PCClipWavPlayer_Anon_close_1_Access'(This'Unchecked_Access), This.commonStrings.PROCESS, e);
                    end;
            end;
   end run;

end org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package;


with org.allbinary.thread.ARunnable_Package; use org.allbinary.thread.ARunnable_Package;
with java.io.ByteArrayInputStream_Package; use java.io.ByteArrayInputStream_Package;
with java.io.InputStream_Package; use java.io.InputStream_Package;
with javax.microedition.media.Control_Package; use javax.microedition.media.Control_Package;
with javax.microedition.media.MediaException_Package; use javax.microedition.media.MediaException_Package;
with javax.microedition.media.PlayerListener_Package; use javax.microedition.media.PlayerListener_Package;
with javax.sound.sampled.AudioInputStream_Package; use javax.sound.sampled.AudioInputStream_Package;
with javax.sound.sampled.AudioSystem_Package; use javax.sound.sampled.AudioSystem_Package;
with javax.sound.sampled.Clip_Package; use javax.sound.sampled.Clip_Package;
with javax.sound.sampled.FloatControl_Package; use javax.sound.sampled.FloatControl_Package;
with javax.sound.sampled.LineEvent_Package; use javax.sound.sampled.LineEvent_Package;
with javax.sound.sampled.LineListener_Package; use javax.sound.sampled.LineListener_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.thread.MusicThreadPool_Package; use org.allbinary.thread.MusicThreadPool_Package;
with javax.sound.sampled.FloatControl_Type_Package; use javax.sound.sampled.FloatControl_Type_Package;
with javax.sound.sampled.LineEvent_Type_Package; use javax.sound.sampled.LineEvent_Type_Package;
with org.allbinary.media.audio.BasicPlayer_Package; use org.allbinary.media.audio.BasicPlayer_Package;
with org.allbinary.media.audio.NullAudioFormat_Package; use org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullClip_Package; use org.allbinary.media.audio.NullClip_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package;
with org.allbinary.media.audio.NullControl_Package; use org.allbinary.media.audio.NullControl_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package; use org.allbinary.media.audio.PCClipWavPlayer_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package_References;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.media.audio.BasicPlayer_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullClip_Package;
with org.allbinary.media.audio.NullControl_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package;
with javax.microedition.media.Player_Package;
with org.allbinary.thread.PriorityRunnable_Package;
with org.allbinary.thread.ThreadPool_Package;

package body org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package is

   package ByteArrayInputStream_Package renames Standard.java.io.ByteArrayInputStream_Package;
   package MediaException_Package renames Standard.javax.microedition.media.MediaException_Package;
   package PlayerListener_Package renames Standard.javax.microedition.media.PlayerListener_Package;
   package AudioSystem_Package renames Standard.javax.sound.sampled.AudioSystem_Package;
   package FloatControl_Package renames Standard.javax.sound.sampled.FloatControl_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package MusicThreadPool_Package renames Standard.org.allbinary.thread.MusicThreadPool_Package;
   package FloatControl_Type_Package renames Standard.javax.sound.sampled.FloatControl_Type_Package;
   package LineEvent_Type_Package renames Standard.javax.sound.sampled.LineEvent_Type_Package;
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
   subtype PCClipWavPlayer_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access_Array is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access_Array;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access_Array) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access_Array_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   procedure Initialize_Fields (This : in out PCClipWavPlayer_Anon_start_1'Class) is
   begin
      null;
      
   end Initialize_Fields;

    
   procedure Initialize (This : in out PCClipWavPlayer_Anon_start_1'Class; jouter_Param : access PCClipWavPlayer_Package.PCClipWavPlayer'Class) is
      jouter : constant PCClipWavPlayer_Access := PCClipWavPlayer_Access (jouter_Param);
   begin
            ARunnable_Package.Initialize (This);
            Initialize_Fields (This);
            This.jouter := jouter;
   end Initialize;

   function Create (jouter_Param : access PCClipWavPlayer_Package.PCClipWavPlayer'Class) return PCClipWavPlayer_Anon_start_1_Access is
      This : constant PCClipWavPlayer_Anon_start_1_Access := new PCClipWavPlayer_Anon_start_1;
   begin
      PCClipWavPlayer_Anon_start_1_Package.Initialize (This.all, jouter_Param);
      return This;
   end Create;
    
   procedure run (This : in out PCClipWavPlayer_Anon_start_1) is
   begin
            begin
                This.jouter.start2;
            exception
                when Java_Occurrence : others =>
                    declare
                        e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                    begin
                PreLogUtil_Package.putOE (This.commonStrings.EXCEPTION_Id, PCClipWavPlayer_Anon_start_1_Access'(This'Unchecked_Access), This.commonStrings.PROCESS, e);
                    end;
            end;
   end run;

end org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package;


with org.allbinary.thread.ARunnable_Package; use org.allbinary.thread.ARunnable_Package;
with java.io.ByteArrayInputStream_Package; use java.io.ByteArrayInputStream_Package;
with java.io.InputStream_Package; use java.io.InputStream_Package;
with javax.microedition.media.Control_Package; use javax.microedition.media.Control_Package;
with javax.microedition.media.MediaException_Package; use javax.microedition.media.MediaException_Package;
with javax.microedition.media.PlayerListener_Package; use javax.microedition.media.PlayerListener_Package;
with javax.sound.sampled.AudioInputStream_Package; use javax.sound.sampled.AudioInputStream_Package;
with javax.sound.sampled.AudioSystem_Package; use javax.sound.sampled.AudioSystem_Package;
with javax.sound.sampled.Clip_Package; use javax.sound.sampled.Clip_Package;
with javax.sound.sampled.FloatControl_Package; use javax.sound.sampled.FloatControl_Package;
with javax.sound.sampled.LineEvent_Package; use javax.sound.sampled.LineEvent_Package;
with javax.sound.sampled.LineListener_Package; use javax.sound.sampled.LineListener_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.communication.log.PreLogUtil_Package; use org.allbinary.logic.communication.log.PreLogUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.thread.MusicThreadPool_Package; use org.allbinary.thread.MusicThreadPool_Package;
with javax.sound.sampled.FloatControl_Type_Package; use javax.sound.sampled.FloatControl_Type_Package;
with javax.sound.sampled.LineEvent_Type_Package; use javax.sound.sampled.LineEvent_Type_Package;
with org.allbinary.media.audio.BasicPlayer_Package; use org.allbinary.media.audio.BasicPlayer_Package;
with org.allbinary.media.audio.NullAudioFormat_Package; use org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullClip_Package; use org.allbinary.media.audio.NullClip_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package; use org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package;
with org.allbinary.media.audio.NullControl_Package; use org.allbinary.media.audio.NullControl_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package; use org.allbinary.media.audio.PCClipWavPlayer_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package_References;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.media.audio.BasicPlayer_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullClip_Package;
with org.allbinary.media.audio.NullControl_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_close_1_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Anon_start_1_Package;
with javax.microedition.media.Player_Package;
with org.allbinary.thread.PriorityRunnable_Package;
with org.allbinary.thread.ThreadPool_Package;

package body org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package is

   package ByteArrayInputStream_Package renames Standard.java.io.ByteArrayInputStream_Package;
   package MediaException_Package renames Standard.javax.microedition.media.MediaException_Package;
   package PlayerListener_Package renames Standard.javax.microedition.media.PlayerListener_Package;
   package AudioSystem_Package renames Standard.javax.sound.sampled.AudioSystem_Package;
   package FloatControl_Package renames Standard.javax.sound.sampled.FloatControl_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package PreLogUtil_Package renames Standard.org.allbinary.logic.communication.log.PreLogUtil_Package;
   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   package MusicThreadPool_Package renames Standard.org.allbinary.thread.MusicThreadPool_Package;
   package FloatControl_Type_Package renames Standard.javax.sound.sampled.FloatControl_Type_Package;
   package LineEvent_Type_Package renames Standard.javax.sound.sampled.LineEvent_Type_Package;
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
   subtype PCClipWavPlayer_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access_Array is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access_Array;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access_Array) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   subtype PCClipWavPlayer_Access_Array_Access_Array_Access is org.allbinary.media.audio.PCClipWavPlayer_Package_References.PCClipWavPlayer_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PCClipWavPlayer_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.audio.PCClipWavPlayer_Package_References."=";
   procedure Initialize_Fields (This : in out PCClipWavPlayer_Anon_stop_1'Class) is
   begin
      null;
      
   end Initialize_Fields;

    
   procedure Initialize (This : in out PCClipWavPlayer_Anon_stop_1'Class; jouter_Param : access PCClipWavPlayer_Package.PCClipWavPlayer'Class) is
      jouter : constant PCClipWavPlayer_Access := PCClipWavPlayer_Access (jouter_Param);
   begin
            ARunnable_Package.Initialize (This);
            Initialize_Fields (This);
            This.jouter := jouter;
   end Initialize;

   function Create (jouter_Param : access PCClipWavPlayer_Package.PCClipWavPlayer'Class) return PCClipWavPlayer_Anon_stop_1_Access is
      This : constant PCClipWavPlayer_Anon_stop_1_Access := new PCClipWavPlayer_Anon_stop_1;
   begin
      PCClipWavPlayer_Anon_stop_1_Package.Initialize (This.all, jouter_Param);
      return This;
   end Create;
    
   procedure run (This : in out PCClipWavPlayer_Anon_stop_1) is
   begin
            begin
                This.jouter.stop2;
            exception
                when Java_Occurrence : others =>
                    declare
                        e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                    begin
                PreLogUtil_Package.putOE (This.commonStrings.EXCEPTION_Id, PCClipWavPlayer_Anon_stop_1_Access'(This'Unchecked_Access), This.commonStrings.PROCESS, e);
                    end;
            end;
   end run;

end org.allbinary.media.audio.PCClipWavPlayer_Anon_stop_1_Package;


