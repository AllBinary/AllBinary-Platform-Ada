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


with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.game.configuration.feature.GraphicsFeature_Package; use org.allbinary.game.configuration.feature.GraphicsFeature_Package;
with org.allbinary.game.configuration.feature.GraphicsFeature_Package_References;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.game.configuration.feature.GraphicsFeature_Package;
with org.allbinary.game.configuration.feature.GraphicsFeature_Package; pragma Elaborate (org.allbinary.game.configuration.feature.GraphicsFeature_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package is

   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype GraphicsFeature_Access is org.allbinary.game.configuration.feature.GraphicsFeature_Package_References.GraphicsFeature_Access;
   function "=" (Left, Right : GraphicsFeature_Access) return Boolean renames org.allbinary.game.configuration.feature.GraphicsFeature_Package_References."=";
   subtype GraphicsFeature_Access_Array is org.allbinary.game.configuration.feature.GraphicsFeature_Package_References.GraphicsFeature_Access_Array;
   function "=" (Left, Right : GraphicsFeature_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.GraphicsFeature_Package_References."=";
   subtype GraphicsFeature_Access_Array_Access is org.allbinary.game.configuration.feature.GraphicsFeature_Package_References.GraphicsFeature_Access_Array_Access;
   function "=" (Left, Right : GraphicsFeature_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.GraphicsFeature_Package_References."=";
   subtype GraphicsFeature_Access_Array_Access_Array is org.allbinary.game.configuration.feature.GraphicsFeature_Package_References.GraphicsFeature_Access_Array_Access_Array;
   function "=" (Left, Right : GraphicsFeature_Access_Array_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.GraphicsFeature_Package_References."=";
   subtype GraphicsFeature_Access_Array_Access_Array_Access is org.allbinary.game.configuration.feature.GraphicsFeature_Package_References.GraphicsFeature_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GraphicsFeature_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.GraphicsFeature_Package_References."=";
   procedure Initialize_Fields (This : in out GraphicsFeatureFactory'Class) is
   begin
      null;
      This.NONE := GraphicsFeature_Package.Create (StringUtil_Package.getInstance.NULL_STRING);
      This.TRANSPARENT_IMAGE_CREATION := GraphicsFeature_Package.Create (To_Unbounded_String ("Transparent Image Creation"));
      This.IMAGE_GRAPHICS := GraphicsFeature_Package.Create (To_Unbounded_String ("Image Graphics"));
      This.IMAGE_ROTATION_ON_THE_FLY := GraphicsFeature_Package.Create (To_Unbounded_String ("Image Rotated On The Fly"));
      This.IMAGE_TO_ARRAY_GRAPHICS := GraphicsFeature_Package.Create (To_Unbounded_String ("Image To Array Graphics"));
      This.SPRITE_QUARTER_ROTATION_GRAPHICS := GraphicsFeature_Package.Create (To_Unbounded_String ("Sprite Quarter Rotation Graphics"));
      This.SPRITE_FULL_GRAPHICS := GraphicsFeature_Package.Create (To_Unbounded_String ("Sprite Full Rotation Graphics"));
      This.VECTOR_GRAPHICS := GraphicsFeature_Package.Create (To_Unbounded_String ("BasicArrayList Graphics"));
      This.VECTOR_TO_IMAGE_GRAPHICS := GraphicsFeature_Package.Create (To_Unbounded_String ("BasicArrayList To Image Graphics"));
   end Initialize_Fields;


   function getInstance return GraphicsFeatureFactory_Access is
   begin
        return GraphicsFeatureFactory_Package.instance;
   end getInstance;

   procedure Initialize (This : in out GraphicsFeatureFactory'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return GraphicsFeatureFactory_Access is
      This : constant GraphicsFeatureFactory_Access := new GraphicsFeatureFactory;
   begin
      GraphicsFeatureFactory_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package");
   instance := GraphicsFeatureFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.configuration.feature.GraphicsFeatureFactory_Package;


