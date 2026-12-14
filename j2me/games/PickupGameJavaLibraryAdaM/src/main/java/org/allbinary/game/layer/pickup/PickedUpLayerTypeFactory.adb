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
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package; use org.allbinary.game.layer.pickup.PickedUpLayerType_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References;
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package;
with org.allbinary.game.layer.pickup.PickedUpLayerType_Package; pragma Elaborate (org.allbinary.game.layer.pickup.PickedUpLayerType_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package is

   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   subtype PickedUpLayerType_Access is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access;
   function "=" (Left, Right : PickedUpLayerType_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype PickedUpLayerType_Access_Array is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access_Array;
   function "=" (Left, Right : PickedUpLayerType_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype PickedUpLayerType_Access_Array_Access is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access_Array_Access;
   function "=" (Left, Right : PickedUpLayerType_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype PickedUpLayerType_Access_Array_Access_Array is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access_Array_Access_Array;
   function "=" (Left, Right : PickedUpLayerType_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   subtype PickedUpLayerType_Access_Array_Access_Array_Access is org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References.PickedUpLayerType_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PickedUpLayerType_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.pickup.PickedUpLayerType_Package_References."=";
   procedure Initialize_Fields (This : in out PickedUpLayerTypeFactory'Class) is
   begin
      null;
      This.NONE := PickedUpLayerType_Package.Create (StringUtil_Package.getInstance.NULL_STRING);
      This.BEAM := PickedUpLayerType_Package.Create (To_Unbounded_String ("BEAM"));
      This.MINE := PickedUpLayerType_Package.Create (To_Unbounded_String ("MINE"));
      This.PROJECTILE := PickedUpLayerType_Package.Create (To_Unbounded_String ("PROJECTILE"));
      This.ENHANCEMENT := PickedUpLayerType_Package.Create (To_Unbounded_String ("Enhancement"));
      This.MORPH := PickedUpLayerType_Package.Create (To_Unbounded_String ("Morph"));
      This.PART := PickedUpLayerType_Package.Create (To_Unbounded_String ("Part"));
      This.HEAL := PickedUpLayerType_Package.Create (To_Unbounded_String ("Heal"));
      This.LIFE := PickedUpLayerType_Package.Create (To_Unbounded_String ("Life"));
      This.POINTS := PickedUpLayerType_Package.Create (To_Unbounded_String ("Points"));
   end Initialize_Fields;

   procedure Initialize (This : in out PickedUpLayerTypeFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return PickedUpLayerTypeFactory_Access is
      This : constant PickedUpLayerTypeFactory_Access := new PickedUpLayerTypeFactory;
   begin
      PickedUpLayerTypeFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return PickedUpLayerTypeFactory_Access is
   begin
        return PickedUpLayerTypeFactory_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package");
   instance := PickedUpLayerTypeFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory_Package;


