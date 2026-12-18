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
with javax.sound.sampled.AudioInputStream_Package; use javax.sound.sampled.AudioInputStream_Package;
with javax.sound.sampled.BooleanControl_Package; use javax.sound.sampled.BooleanControl_Package;
with javax.sound.sampled.Clip_Package; use javax.sound.sampled.Clip_Package;
with javax.sound.sampled.Control_Package; use javax.sound.sampled.Control_Package;
with javax.sound.sampled.Control_Type_Package; use javax.sound.sampled.Control_Type_Package;
with javax.sound.sampled.DataLine_Info_Package; use javax.sound.sampled.DataLine_Info_Package;
with javax.sound.sampled.LineListener_Package; use javax.sound.sampled.LineListener_Package;
with javax.sound.sampled.LineUnavailableException_Package; use javax.sound.sampled.LineUnavailableException_Package;
with javax.sound.sampled.BooleanControl_Type_Package; use javax.sound.sampled.BooleanControl_Type_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package; use org.allbinary.media.audio.NullJ2SEControl_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package_References;
with org.allbinary.media.audio.NullAudioFormat_Package; use org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullAudioFormat_Package;
with org.allbinary.media.audio.NullJ2SEControl_Package;
with org.allbinary.media.audio.NullAudioFormat_Package; pragma Elaborate (org.allbinary.media.audio.NullAudioFormat_Package);
with org.allbinary.media.audio.NullJ2SEControl_Package; pragma Elaborate (org.allbinary.media.audio.NullJ2SEControl_Package);

package body org.allbinary.media.audio.NullClip_Package is

   package LineUnavailableException_Package renames Standard.javax.sound.sampled.LineUnavailableException_Package;
   package BooleanControl_Type_Package renames Standard.javax.sound.sampled.BooleanControl_Type_Package;
   subtype NullJ2SEControl_Access is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access;
   function "=" (Left, Right : NullJ2SEControl_Access) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   subtype NullJ2SEControl_Access_Array is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access_Array;
   function "=" (Left, Right : NullJ2SEControl_Access_Array) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   subtype NullJ2SEControl_Access_Array_Access is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access_Array_Access;
   function "=" (Left, Right : NullJ2SEControl_Access_Array_Access) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   subtype NullJ2SEControl_Access_Array_Access_Array is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access_Array_Access_Array;
   function "=" (Left, Right : NullJ2SEControl_Access_Array_Access_Array) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   subtype NullJ2SEControl_Access_Array_Access_Array_Access is org.allbinary.media.audio.NullJ2SEControl_Package_References.NullJ2SEControl_Access_Array_Access_Array_Access;
   function "=" (Left, Right : NullJ2SEControl_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.audio.NullJ2SEControl_Package_References."=";
   procedure Initialize_Fields (This : in out NullClip'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullClip'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullClip_Access is
      This : constant NullClip_Access := new NullClip;
   begin
      NullClip_Package.Initialize (This.all);
      return This;
   end Create;


   --  throws LineUnavailableException
   procedure open (This : in out NullClip; format_Param : access AudioFormat_Package.AudioFormat'Class; data : Short_Short_Integer_Array_Access; offset : Integer; bufferSize : Integer) is
      format : constant AudioFormat_Access := AudioFormat_Access (format_Param);
   begin
        null;
   end open;

   --  throws LineUnavailableException, IOException
   procedure open (This : in out NullClip; stream_Param : access AudioInputStream_Package.AudioInputStream'Class) is
      stream : constant AudioInputStream_Access := AudioInputStream_Access (stream_Param);
   begin
        null;
   end open;

   function getFrameLength (This : in out NullClip) return Integer is
   begin
        return 0;
   end getFrameLength;

   function getMicrosecondLength (This : in out NullClip) return Long_Long_Integer is
   begin
        return 0;
   end getMicrosecondLength;

   procedure setFramePosition (This : in out NullClip; frames : Integer) is
   begin
        null;
   end setFramePosition;

   procedure setMicrosecondPosition (This : in out NullClip; microseconds : Long_Long_Integer) is
   begin
        null;
   end setMicrosecondPosition;

   procedure setLoopPoints (This : in out NullClip; start : Integer; end_Id : Integer) is
   begin
        null;
   end setLoopPoints;

   procedure loop_Id (This : in out NullClip; count : Integer) is
   begin
        null;
   end loop_Id;

   procedure drain (This : in out NullClip) is
   begin
        null;
   end drain;

   procedure flush (This : in out NullClip) is
   begin
        null;
   end flush;

   procedure start (This : in out NullClip) is
   begin
        null;
   end start;

   procedure stop (This : in out NullClip) is
   begin
        null;
   end stop;

   function isRunning (This : in out NullClip) return Boolean is
   begin
        return False;
   end isRunning;

   function isActive (This : in out NullClip) return Boolean is
   begin
        return False;
   end isActive;

   function getFormat (This : in out NullClip) return AudioFormat_Access is
   begin
        return AudioFormat_Access (NullAudioFormat_Package.NULL_AUDIO_FORMAT);
   end getFormat;

   function getBufferSize (This : in out NullClip) return Integer is
   begin
        return 0;
   end getBufferSize;

   function available (This : in out NullClip) return Integer is
   begin
        return 0;
   end available;

   function getFramePosition (This : in out NullClip) return Integer is
   begin
        return 0;
   end getFramePosition;

   function getLongFramePosition (This : in out NullClip) return Long_Long_Integer is
   begin
        return 0;
   end getLongFramePosition;

   function getMicrosecondPosition (This : in out NullClip) return Long_Long_Integer is
   begin
        return 0;
   end getMicrosecondPosition;

   function getLevel (This : in out NullClip) return Float is
   begin
        return 0.0;
   end getLevel;

   function getLineInfo (This : in out NullClip) return DataLine_Info_Access is
   begin
        return DataLine_Info_Package.Create (Java_Object'Class (This)'Tag, NullAudioFormat_Package.NULL_AUDIO_FORMAT);
   end getLineInfo;

   --  throws LineUnavailableException
   procedure open (This : in out NullClip) is
   begin
        null;
   end open;

   procedure close (This : in out NullClip) is
   begin
        null;
   end close;

   function isOpen (This : in out NullClip) return Boolean is
   begin
        return False;
   end isOpen;

   function getControls (This : in out NullClip) return Control_Access_Array_Access is
   begin
        return new Control_Access_Array'(0 .. (0) - 1 => null);
   end getControls;

   function isControlSupported (This : in out NullClip; control_Param : access Control_Type_Package.Control_Type'Class) return Boolean is
      control : constant Control_Type_Access := Control_Type_Access (control_Param);
   begin
        return False;
   end isControlSupported;

   function getControl (This : in out NullClip; control_Param : access Control_Type_Package.Control_Type'Class) return Control_Access is
      control : constant Control_Type_Access := Control_Type_Access (control_Param);
   begin
        return Control_Access (NullClip_Package.NULL_CONTROL);
   end getControl;

   procedure addLineListener (This : in out NullClip; listener_Param : access LineListener_Package.LineListener'Class) is
      listener : constant LineListener_Access := LineListener_Access (listener_Param);
   begin
        null;
   end addLineListener;

   procedure removeLineListener (This : in out NullClip; listener_Param : access LineListener_Package.LineListener'Class) is
      listener : constant LineListener_Access := LineListener_Access (listener_Param);
   begin
        null;
   end removeLineListener;

   procedure isControlSupported (This : in out NullClip; control_Param : access Control_Type_Package.Control_Type'Class) is
      Java_Result : constant Boolean := NullClip'Class (This).isControlSupported (control_Param => control_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end isControlSupported;

   procedure getControl (This : in out NullClip; control_Param : access Control_Type_Package.Control_Type'Class) is
      Java_Result : constant Control_Access := NullClip'Class (This).getControl (control_Param => control_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getControl;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.media.audio.NullClip_Package");
   NULL_CONTROL := NullJ2SEControl_Package.Create (BooleanControl_Type_Package.MUTE);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.media.audio.NullClip_Package", Java_Static_Initializer_Error);

end org.allbinary.media.audio.NullClip_Package;


