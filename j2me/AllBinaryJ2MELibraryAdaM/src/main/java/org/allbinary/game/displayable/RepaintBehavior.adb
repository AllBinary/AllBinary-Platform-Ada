-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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


with javax.microedition.lcdui.Canvas_Package; use javax.microedition.lcdui.Canvas_Package;
with javax.microedition.lcdui.Canvas_Package_References;
with org.allbinary.game.configuration.feature.Features_Package; use org.allbinary.game.configuration.feature.Features_Package;
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package; use org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
with org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package; use org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.thread.NullRunnable_Package; use org.allbinary.thread.NullRunnable_Package;
with java.lang.Thread_Package; use java.lang.Thread_Package;
with org.allbinary.game.displayable.RepaintRunnable_Package; use org.allbinary.game.displayable.RepaintRunnable_Package;
with org.allbinary.thread.ARunnable_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.graphics.displayable.BaseScalable_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.string_Id.CommonLabels_Package;
with org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.graphics.displayable.event.DisplayChangeEvent_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.graphics.opengles.OpenGLFeature_Package;
with org.allbinary.game.displayable.RepaintRunnable_Package;
with org.allbinary.graphics.displayable.ScalableListener_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.game.configuration.feature.Features_Package; pragma Elaborate (org.allbinary.game.configuration.feature.Features_Package);
with org.allbinary.game.displayable.RepaintRunnable_Package; pragma Elaborate (org.allbinary.game.displayable.RepaintRunnable_Package);
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package; pragma Elaborate (org.allbinary.graphics.displayable.DisplayInfoSingleton_Package);
with org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package; pragma Elaborate (org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);

package body org.allbinary.game.displayable.RepaintBehavior_Package is

   package Features_Package renames Standard.org.allbinary.game.configuration.feature.Features_Package;
   package DisplayInfoSingleton_Package renames Standard.org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
   package OpenGLFeatureFactory_Package renames Standard.org.allbinary.graphics.opengles.OpenGLFeatureFactory_Package;
   package Thread_Package renames Standard.java.lang.Thread_Package;
   subtype Canvas_Access is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access;
   function "=" (Left, Right : Canvas_Access) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
   subtype Canvas_Access_Array is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access_Array;
   function "=" (Left, Right : Canvas_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
   subtype Canvas_Access_Array_Access is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access_Array_Access;
   function "=" (Left, Right : Canvas_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
   subtype Canvas_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access_Array_Access_Array;
   function "=" (Left, Right : Canvas_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
   subtype Canvas_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Canvas_Package_References.Canvas_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Canvas_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Canvas_Package_References."=";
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
   procedure Initialize_Fields (This : in out RepaintBehavior'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.NAME := To_Unbounded_String ("RepaintBehavior");
   end Initialize_Fields;

   procedure Initialize (This : in out RepaintBehavior'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return RepaintBehavior_Access is
      This : constant RepaintBehavior_Access := new RepaintBehavior;
   begin
      RepaintBehavior_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return RepaintBehavior_Access is
   begin
        return RepaintBehavior_Package.instance;
   end getInstance;

   procedure repaint (This : in out RepaintBehavior; canvas_Param : access Canvas_Package.Canvas'Class) is
      canvas : constant Canvas_Access := Canvas_Access (canvas_Param);
   begin
        null;
   end repaint;

   procedure onChangeRepaint (This : in out RepaintBehavior; canvas_Param : access Canvas_Package.Canvas'Class) is
      canvas : constant Canvas_Access := Canvas_Access (canvas_Param);
      features : Features_Access;
      openGLFeatureFactory : OpenGLFeatureFactory_Access;
      thread : Thread_Access;
   begin
        features := Features_Package.getInstance;
        openGLFeatureFactory := OpenGLFeatureFactory_Package.getInstance;
        if features.isFeature (openGLFeatureFactory.OPENGL) then
            DisplayInfoSingleton_Package.getInstance.process;
        else
            thread := Thread_Package.Create (RepaintRunnable_Package.Create (canvas), This.NAME);
            thread.start;
        end if;
   end onChangeRepaint;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.displayable.RepaintBehavior_Package");
   instance := RepaintBehavior_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.displayable.RepaintBehavior_Package", Java_Static_Initializer_Error);

end org.allbinary.game.displayable.RepaintBehavior_Package;


