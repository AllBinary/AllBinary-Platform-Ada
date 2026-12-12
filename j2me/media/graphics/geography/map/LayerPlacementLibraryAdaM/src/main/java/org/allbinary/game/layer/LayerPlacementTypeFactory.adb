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


with org.allbinary.direction.DirectionFactory_Package; use org.allbinary.direction.DirectionFactory_Package;
with org.allbinary.game.layer.LayerPlacementType_Package; use org.allbinary.game.layer.LayerPlacementType_Package;
with org.allbinary.game.layer.LayerPlacementType_Package_References;
with org.allbinary.direction.Direction_Package;
with org.allbinary.game.layer.LayerPlacementType_Package;
with org.allbinary.direction.DirectionFactory_Package; pragma Elaborate (org.allbinary.direction.DirectionFactory_Package);
with org.allbinary.game.layer.LayerPlacementType_Package; pragma Elaborate (org.allbinary.game.layer.LayerPlacementType_Package);

package body org.allbinary.game.layer.LayerPlacementTypeFactory_Package is

   package DirectionFactory_Package renames Standard.org.allbinary.direction.DirectionFactory_Package;
   subtype LayerPlacementType_Access is org.allbinary.game.layer.LayerPlacementType_Package_References.LayerPlacementType_Access;
   function "=" (Left, Right : LayerPlacementType_Access) return Boolean renames org.allbinary.game.layer.LayerPlacementType_Package_References."=";
   subtype LayerPlacementType_Access_Array is org.allbinary.game.layer.LayerPlacementType_Package_References.LayerPlacementType_Access_Array;
   function "=" (Left, Right : LayerPlacementType_Access_Array) return Boolean renames org.allbinary.game.layer.LayerPlacementType_Package_References."=";
   subtype LayerPlacementType_Access_Array_Access is org.allbinary.game.layer.LayerPlacementType_Package_References.LayerPlacementType_Access_Array_Access;
   function "=" (Left, Right : LayerPlacementType_Access_Array_Access) return Boolean renames org.allbinary.game.layer.LayerPlacementType_Package_References."=";
   subtype LayerPlacementType_Access_Array_Access_Array is org.allbinary.game.layer.LayerPlacementType_Package_References.LayerPlacementType_Access_Array_Access_Array;
   function "=" (Left, Right : LayerPlacementType_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.LayerPlacementType_Package_References."=";
   subtype LayerPlacementType_Access_Array_Access_Array_Access is org.allbinary.game.layer.LayerPlacementType_Package_References.LayerPlacementType_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LayerPlacementType_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.LayerPlacementType_Package_References."=";
   procedure Initialize_Fields (This : in out LayerPlacementTypeFactory'Class) is
   begin
      null;
      This.MAP := LayerPlacementType_Package.Create (Integer'Last);
      This.LEFT := LayerPlacementType_Package.Create (DirectionFactory_Package.getInstance.LEFT.getValue);
      This.DOWN := LayerPlacementType_Package.Create (DirectionFactory_Package.getInstance.DOWN.getValue);
      This.UP := LayerPlacementType_Package.Create (DirectionFactory_Package.getInstance.UP.getValue);
      This.RIGHT := LayerPlacementType_Package.Create (DirectionFactory_Package.getInstance.RIGHT.getValue);
   end Initialize_Fields;

   procedure Initialize (This : in out LayerPlacementTypeFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return LayerPlacementTypeFactory_Access is
      This : constant LayerPlacementTypeFactory_Access := new LayerPlacementTypeFactory;
   begin
      LayerPlacementTypeFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return LayerPlacementTypeFactory_Access is
   begin
        return LayerPlacementTypeFactory_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.layer.LayerPlacementTypeFactory_Package");
   instance := LayerPlacementTypeFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.layer.LayerPlacementTypeFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.layer.LayerPlacementTypeFactory_Package;


