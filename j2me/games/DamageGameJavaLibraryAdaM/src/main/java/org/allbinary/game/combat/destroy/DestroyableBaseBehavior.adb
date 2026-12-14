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


with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.layer.NamedInterface_Package;
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.game.combat.destroy.DestroyableBaseBehavior_Package is

   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   procedure Initialize_Fields (This : in out DestroyableBaseBehavior'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out DestroyableBaseBehavior'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return DestroyableBaseBehavior_Access is
      This : constant DestroyableBaseBehavior_Access := new DestroyableBaseBehavior;
   begin
      DestroyableBaseBehavior_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return DestroyableBaseBehavior_Access is
   begin
        return DestroyableBaseBehavior_Package.instance;
   end getInstance;

   function getName (This : in out DestroyableBaseBehavior) return Unbounded_String is
   begin
        return To_Unbounded_String (Ada.Tags.Expanded_Name (Java_Object'Class (This)'Tag));
   end getName;

   --  throws Exception
   function isDestroyed (This : in out DestroyableBaseBehavior) return Boolean is
   begin
        Java_Throw (Java_New_Exception ("Exception", CommonStrings_Package.getInstance.NOT_IMPLEMENTED));
        return False;
   end isDestroyed;

   procedure setDestroyed (This : in out DestroyableBaseBehavior; destroyed : Boolean) is
   begin
        null;
   end setDestroyed;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.combat.destroy.DestroyableBaseBehavior_Package");
   instance := DestroyableBaseBehavior_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.combat.destroy.DestroyableBaseBehavior_Package", Java_Static_Initializer_Error);

end org.allbinary.game.combat.destroy.DestroyableBaseBehavior_Package;


