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


with org.allbinary.game.configuration.event.ChangedGameFeatureListener_Package; use org.allbinary.game.configuration.event.ChangedGameFeatureListener_Package;
with org.allbinary.logic.StdUtil_Package; use org.allbinary.logic.StdUtil_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.util.ABHashtable_Package_References;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.game.configuration.event.BaseChangedGameFeatureListener_Package;
with org.allbinary.util.BasicArrayList_Package;
with javax.microedition.lcdui.ChoiceGroup_Package;
with org.allbinary.util.EnumerationUtil_Package;
with org.allbinary.logic.util.event.EventListenerInterface_Package;
with org.allbinary.game.configuration.GameConfiguration_Package;
with org.allbinary.game.configuration.event.GameFeatureEvent_Package;
with org.allbinary.game.configuration.event.GameFeatureListenerInterface_Package;
with org.allbinary.game.configuration.feature.GameFeatureUtil_Package;
with javax.microedition.lcdui.Item_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.TsUtil_Package;
with org.allbinary.logic.StdUtil_Package; pragma Elaborate (org.allbinary.logic.StdUtil_Package);

package body org.allbinary.game.configuration.feature.Feature_Package is

   pragma Suppress (Elaboration_Check);

   package ChangedGameFeatureListener_Package renames Standard.org.allbinary.game.configuration.event.ChangedGameFeatureListener_Package;
   package StdUtil_Package renames Standard.org.allbinary.logic.StdUtil_Package;
   subtype ABHashtable_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access;
   function "=" (Left, Right : ABHashtable_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array;
   function "=" (Left, Right : ABHashtable_Access_Array) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access;
   function "=" (Left, Right : ABHashtable_Access_Array_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access_Array is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access_Array;
   function "=" (Left, Right : ABHashtable_Access_Array_Access_Array) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access_Array_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ABHashtable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   procedure Initialize_Fields (This : in out Feature'Class) is
   begin
      null;
      
   end Initialize_Fields;


   procedure Initialize (This : in out Feature'Class; name : Unbounded_String) is
   begin
      Initialize_Fields (This);
        This.name := name;
        Feature_Package.add (name, Feature_Access'(This'Unchecked_Access));
        ChangedGameFeatureListener_Package.getInstance.add (Feature_Access'(This'Unchecked_Access));
   end Initialize;

   function Create (name : Unbounded_String) return Feature_Access is
      This : constant Feature_Access := new Feature;
   begin
      Feature_Package.Initialize (This.all, name);
      return This;
   end Create;

   function getInstance (name : Unbounded_String) return Feature_Access is
   begin
        return Feature_Access (Feature_Package.hashtable.get (Java_Box (name)));
   end getInstance;

   procedure add (name : Unbounded_String; gameFeature_Param : access Feature_Package.Feature'Class) is
      gameFeature : constant Feature_Access := Feature_Access (gameFeature_Param);
   begin
        Feature_Package.hashtable.put (Java_Box (name), gameFeature);
   end add;

   function toString (This : in out Feature) return Unbounded_String is
   begin
        return Feature'Class (This).getName;
   end toString;

   function getName (This : in out Feature) return Unbounded_String is
   begin
        return This.name;
   end getName;

   procedure getInstance (name : Unbounded_String) is
      Java_Result : constant Feature_Access := getInstance (name => name);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.configuration.feature.Feature_Package");
   hashtable := StdUtil_Package.getInstance.createHashtable;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.configuration.feature.Feature_Package", Java_Static_Initializer_Error);

end org.allbinary.game.configuration.feature.Feature_Package;


