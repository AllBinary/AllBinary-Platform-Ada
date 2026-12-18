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


with java.io.BufferedInputStream_Package; use java.io.BufferedInputStream_Package;
with java.io.ByteArrayInputStream_Package; use java.io.ByteArrayInputStream_Package;
with java.io.InputStream_Package; use java.io.InputStream_Package;
with javax.microedition.media.Manager_Package; use javax.microedition.media.Manager_Package;
with javax.microedition.media.MediaException_Package; use javax.microedition.media.MediaException_Package;
with javax.microedition.media.Player_Package; use javax.microedition.media.Player_Package;
with javax.microedition.media.Player_Package_References;
with org.allbinary.TsUtil_Package; use org.allbinary.TsUtil_Package;
with org.allbinary.audio.AudioContentTypeDataFactory_Package; use org.allbinary.audio.AudioContentTypeDataFactory_Package;
with org.allbinary.data.resource.ResourceUtil_Package; use org.allbinary.data.resource.ResourceUtil_Package;
with org.allbinary.game.configuration.feature.Features_Package; use org.allbinary.game.configuration.feature.Features_Package;
with org.allbinary.game.configuration.feature.GameFeatureFactory_Package; use org.allbinary.game.configuration.feature.GameFeatureFactory_Package;
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package; use org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.media.audio.Sounds_Package; use org.allbinary.media.audio.Sounds_Package;
with org.allbinary.media.audio.SoundsFactoryInterface_Package; use org.allbinary.media.audio.SoundsFactoryInterface_Package;
with org.allbinary.media.audio.SoundsFactoryInterface_Package_References;
with org.allbinary.media.audio.NoPlayer_Package; use org.allbinary.media.audio.NoPlayer_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package; use org.allbinary.media.audio.PCClipWavPlayer_Package;
with org.allbinary.thread.ARunnable_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package;
with org.allbinary.audio.AudioContentTypeData_Package;
with org.allbinary.media.audio.BasicPlayer_Package;
with javax.microedition.lcdui.Canvas_Package;
with javax.microedition.media.Control_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.game.configuration.feature.GameFeature_Package;
with javax.microedition.lcdui.Graphics_Package;
with javax.microedition.midlet.MIDlet_Package;
with org.allbinary.graphics.displayable.MyCanvas_Package;
with org.allbinary.graphics.font.MyFontProcessor_Package;
with org.allbinary.media.audio.NoPlayer_Package;
with org.allbinary.media.audio.PCClipWavPlayer_Package;
with org.allbinary.canvas.RunnableCanvas_Package;
with org.allbinary.media.audio.SoundStrings_Package;
with org.allbinary.media.audio.Sounds_Package;
with org.allbinary.media.audio.SoundsFactoryInterface_Package;
with org.allbinary.logic.string_Id.StringUtil_Package;
with javax.microedition.media.Manager_Package; pragma Elaborate (javax.microedition.media.Manager_Package);
with javax.microedition.media.MediaException_Package; pragma Elaborate (javax.microedition.media.MediaException_Package);
with org.allbinary.TsUtil_Package; pragma Elaborate (org.allbinary.TsUtil_Package);
with org.allbinary.audio.AudioContentTypeDataFactory_Package; pragma Elaborate (org.allbinary.audio.AudioContentTypeDataFactory_Package);
with org.allbinary.data.resource.ResourceUtil_Package; pragma Elaborate (org.allbinary.data.resource.ResourceUtil_Package);
with org.allbinary.game.configuration.feature.Features_Package; pragma Elaborate (org.allbinary.game.configuration.feature.Features_Package);
with org.allbinary.game.configuration.feature.GameFeatureFactory_Package; pragma Elaborate (org.allbinary.game.configuration.feature.GameFeatureFactory_Package);
with org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package; pragma Elaborate (org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.media.audio.NoPlayer_Package; pragma Elaborate (org.allbinary.media.audio.NoPlayer_Package);
with org.allbinary.media.audio.PCClipWavPlayer_Package; pragma Elaborate (org.allbinary.media.audio.PCClipWavPlayer_Package);
with org.allbinary.media.audio.Sounds_Package; pragma Elaborate (org.allbinary.media.audio.Sounds_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.media.audio.AllBinaryMediaManager_Package is

   package BufferedInputStream_Package renames Standard.java.io.BufferedInputStream_Package;
   package ByteArrayInputStream_Package renames Standard.java.io.ByteArrayInputStream_Package;
   package Manager_Package renames Standard.javax.microedition.media.Manager_Package;
   package MediaException_Package renames Standard.javax.microedition.media.MediaException_Package;
   package TsUtil_Package renames Standard.org.allbinary.TsUtil_Package;
   package AudioContentTypeDataFactory_Package renames Standard.org.allbinary.audio.AudioContentTypeDataFactory_Package;
   package ResourceUtil_Package renames Standard.org.allbinary.data.resource.ResourceUtil_Package;
   package Features_Package renames Standard.org.allbinary.game.configuration.feature.Features_Package;
   package GameFeatureFactory_Package renames Standard.org.allbinary.game.configuration.feature.GameFeatureFactory_Package;
   package ProgressCanvasFactory_Package renames Standard.org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package LogUtil_Package renames Standard.org.allbinary.logic.communication.log.LogUtil_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype Player_Access is Standard.javax.microedition.media.Player_Package_References.Player_Access;
   function "=" (Left, Right : Player_Access) return Boolean renames Standard.javax.microedition.media.Player_Package_References."=";
   subtype Player_Access_Array is Standard.javax.microedition.media.Player_Package_References.Player_Access_Array;
   function "=" (Left, Right : Player_Access_Array) return Boolean renames Standard.javax.microedition.media.Player_Package_References."=";
   subtype Player_Access_Array_Access is Standard.javax.microedition.media.Player_Package_References.Player_Access_Array_Access;
   function "=" (Left, Right : Player_Access_Array_Access) return Boolean renames Standard.javax.microedition.media.Player_Package_References."=";
   subtype Player_Access_Array_Access_Array is Standard.javax.microedition.media.Player_Package_References.Player_Access_Array_Access_Array;
   function "=" (Left, Right : Player_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.media.Player_Package_References."=";
   subtype Player_Access_Array_Access_Array_Access is Standard.javax.microedition.media.Player_Package_References.Player_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Player_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.media.Player_Package_References."=";
   subtype SoundsFactoryInterface_Access is org.allbinary.media.audio.SoundsFactoryInterface_Package_References.SoundsFactoryInterface_Access;
   function "=" (Left, Right : SoundsFactoryInterface_Access) return Boolean renames org.allbinary.media.audio.SoundsFactoryInterface_Package_References."=";
   subtype SoundsFactoryInterface_Access_Array is org.allbinary.media.audio.SoundsFactoryInterface_Package_References.SoundsFactoryInterface_Access_Array;
   function "=" (Left, Right : SoundsFactoryInterface_Access_Array) return Boolean renames org.allbinary.media.audio.SoundsFactoryInterface_Package_References."=";
   subtype SoundsFactoryInterface_Access_Array_Access is org.allbinary.media.audio.SoundsFactoryInterface_Package_References.SoundsFactoryInterface_Access_Array_Access;
   function "=" (Left, Right : SoundsFactoryInterface_Access_Array_Access) return Boolean renames org.allbinary.media.audio.SoundsFactoryInterface_Package_References."=";
   subtype SoundsFactoryInterface_Access_Array_Access_Array is org.allbinary.media.audio.SoundsFactoryInterface_Package_References.SoundsFactoryInterface_Access_Array_Access_Array;
   function "=" (Left, Right : SoundsFactoryInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.media.audio.SoundsFactoryInterface_Package_References."=";
   subtype SoundsFactoryInterface_Access_Array_Access_Array_Access is org.allbinary.media.audio.SoundsFactoryInterface_Package_References.SoundsFactoryInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SoundsFactoryInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.media.audio.SoundsFactoryInterface_Package_References."=";
   procedure Initialize_Fields (This : in out AllBinaryMediaManager'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out AllBinaryMediaManager'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return AllBinaryMediaManager_Access is
      This : constant AllBinaryMediaManager_Access := new AllBinaryMediaManager;
   begin
      AllBinaryMediaManager_Package.Initialize (This.all);
      return This;
   end Create;

   function isMuted return Boolean is
   begin
        return False;
   end isMuted;

   procedure setMuted (aMuted : Boolean) is
   begin
        null;
   end setMuted;

   function update return Boolean is
   begin
        return True;
   end update;

   --  throws Exception
   procedure init (soundsFactoryInterface_Param : access SoundsFactoryInterface_Package.SoundsFactoryInterface'Class) is
      soundsFactoryInterface : constant SoundsFactoryInterface_Access := SoundsFactoryInterface_Access (soundsFactoryInterface_Param);
      logUtil : LogUtil_Access;
      commonString : CommonStrings_Access;
   begin
        logUtil := LogUtil_Package.getInstance;
        commonString := CommonStrings_Package.getInstance;
        logUtil.putF (commonString.START, Java_Box (AllBinaryMediaManager_Package.THIS_Id), commonString.INIT);
        ProgressCanvasFactory_Package.getInstance.addNormalPortion (50, To_Unbounded_String ("Media Manager"));
        Sounds_Package.Create (soundsFactoryInterface).init;
   end init;

   --  throws Exception
   procedure shutdown (soundsFactoryInterface_Param : access SoundsFactoryInterface_Package.SoundsFactoryInterface'Class) is
      soundsFactoryInterface : constant SoundsFactoryInterface_Access := SoundsFactoryInterface_Access (soundsFactoryInterface_Param);
   begin
        Sounds_Package.Create (soundsFactoryInterface).stopAll;
        Sounds_Package.Create (soundsFactoryInterface).closeAll;
        TsUtil_Package.getInstance.gc;
   end shutdown;

   --  throws Exception
   function createPlayer (resource : Unbounded_String) return Player_Access is
      inputStream : InputStream_Access;
      bufferedInputStream : BufferedInputStream_Access;
      logUtil : LogUtil_Access;
      commonString : CommonStrings_Access;
   begin
        if (((resource) /= (Null_Unbounded_String)) and then ((Manager_Package.TONE_DEVICE_LOCATOR) /= (Null_Unbounded_String))) and then (Java_Starts_With (resource, Manager_Package.TONE_DEVICE_LOCATOR)) then
            return Player_Access (AllBinaryMediaManager_Package.createPlayerFromInputStream (ByteArrayInputStream_Package.Create (NullUtil_Package.getInstance.NULL_BYTE_ARRAY), AudioContentTypeDataFactory_Package.getInstance.MIME_AUDIO_TONE.getName));
        elsif Features_Package.getInstance.isFeature (GameFeatureFactory_Package.getInstance.SOUND) then
            begin
                inputStream := ResourceUtil_Package.getInstance.getResourceAsStream (resource);
                bufferedInputStream := BufferedInputStream_Package.Create (inputStream);
                return Player_Access (PCClipWavPlayer_Package.Create (bufferedInputStream));
            exception
                when Java_Occurrence : others =>
                    declare
                        e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                    begin
                logUtil := LogUtil_Package.getInstance;
                commonString := CommonStrings_Package.getInstance;
                logUtil.put (commonString.EXCEPTION_Id, Java_Box (AllBinaryMediaManager_Package.THIS_Id), CREATE_PLAYER, e);
                return Player_Access (NoPlayer_Package.NO_PLAYER);
                    end;
            end;
        else
            return Player_Access (NoPlayer_Package.NO_PLAYER);
        end if;
   end createPlayer;

   --  throws IOException, MediaException
   function createPlayerFromInputStream (stream_Param : access InputStream_Package.InputStream'Class; type_Id : Unbounded_String) return Player_Access is
      stream : constant InputStream_Access := InputStream_Access (stream_Param);
   begin
        Java_Throw (Java_New_Exception ("MediaException", To_Unbounded_String ("No Impl")));
        return null;
   end createPlayerFromInputStream;

   --  throws MediaException
   procedure playTone (frequency : Integer; time : Integer; volume : Integer) is
   begin
        Java_Throw (Java_New_Exception ("MediaException", To_Unbounded_String ("No Impl")));
   end playTone;

   function isInitialized return Boolean is
   begin
        return True;
   end isInitialized;

   procedure createPlayer (resource : Unbounded_String) is
      Java_Result : constant Player_Access := createPlayer (resource => resource);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createPlayer;

   procedure createPlayerFromInputStream (stream_Param : access InputStream_Package.InputStream'Class; type_Id : Unbounded_String) is
      Java_Result : constant Player_Access := createPlayerFromInputStream (stream_Param => stream_Param, type_Id => type_Id);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createPlayerFromInputStream;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.media.audio.AllBinaryMediaManager_Package");
   THIS_Id := To_Unbounded_String ("AllBinaryMediaManagerPC");
   CREATE_PLAYER := To_Unbounded_String ("createPlayer");
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.media.audio.AllBinaryMediaManager_Package", Java_Static_Initializer_Error);

end org.allbinary.media.audio.AllBinaryMediaManager_Package;


