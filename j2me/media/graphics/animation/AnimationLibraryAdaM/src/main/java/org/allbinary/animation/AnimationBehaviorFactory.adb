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


with org.allbinary.animation.AnimationBehavior_Package; use org.allbinary.animation.AnimationBehavior_Package;
with org.allbinary.animation.AnimationBehavior_Package_References;
with org.allbinary.animation.AnimationBehavior_Package;
with org.allbinary.animation.AnimationBehavior_Package; pragma Elaborate (org.allbinary.animation.AnimationBehavior_Package);

package body org.allbinary.animation.AnimationBehaviorFactory_Package is

   subtype AnimationBehavior_Access is org.allbinary.animation.AnimationBehavior_Package_References.AnimationBehavior_Access;
   function "=" (Left, Right : AnimationBehavior_Access) return Boolean renames org.allbinary.animation.AnimationBehavior_Package_References."=";
   subtype AnimationBehavior_Access_Array is org.allbinary.animation.AnimationBehavior_Package_References.AnimationBehavior_Access_Array;
   function "=" (Left, Right : AnimationBehavior_Access_Array) return Boolean renames org.allbinary.animation.AnimationBehavior_Package_References."=";
   subtype AnimationBehavior_Access_Array_Access is org.allbinary.animation.AnimationBehavior_Package_References.AnimationBehavior_Access_Array_Access;
   function "=" (Left, Right : AnimationBehavior_Access_Array_Access) return Boolean renames org.allbinary.animation.AnimationBehavior_Package_References."=";
   subtype AnimationBehavior_Access_Array_Access_Array is org.allbinary.animation.AnimationBehavior_Package_References.AnimationBehavior_Access_Array_Access_Array;
   function "=" (Left, Right : AnimationBehavior_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.AnimationBehavior_Package_References."=";
   subtype AnimationBehavior_Access_Array_Access_Array_Access is org.allbinary.animation.AnimationBehavior_Package_References.AnimationBehavior_Access_Array_Access_Array_Access;
   function "=" (Left, Right : AnimationBehavior_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.AnimationBehavior_Package_References."=";
   procedure Initialize_Fields (This : in out AnimationBehaviorFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out AnimationBehaviorFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return AnimationBehaviorFactory_Access is
      This : constant AnimationBehaviorFactory_Access := new AnimationBehaviorFactory;
   begin
      AnimationBehaviorFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return AnimationBehaviorFactory_Access is
   begin
        return AnimationBehaviorFactory_Package.instance;
   end getInstance;

   function getOrCreateInstance (This : in out AnimationBehaviorFactory) return AnimationBehavior_Access is
   begin
        return AnimationBehavior_Package.getInstance;
   end getOrCreateInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.animation.AnimationBehaviorFactory_Package");
   instance := AnimationBehaviorFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.animation.AnimationBehaviorFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.animation.AnimationBehaviorFactory_Package;


