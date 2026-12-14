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


with org.allbinary.physics.movement.Movement_Package; use org.allbinary.physics.movement.Movement_Package;
with org.allbinary.physics.movement.Movement_Package_References;
with org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.logic.math.BasicDecimal_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.physics.movement.Movement_Package;
with org.allbinary.physics.movement.MovementInterface_Package;
with org.allbinary.physics.movement.Movement_Package; pragma Elaborate (org.allbinary.physics.movement.Movement_Package);

package body org.allbinary.physics.movement.NoMovementFactory_Package is

   subtype Movement_Access is org.allbinary.physics.movement.Movement_Package_References.Movement_Access;
   function "=" (Left, Right : Movement_Access) return Boolean renames org.allbinary.physics.movement.Movement_Package_References."=";
   subtype Movement_Access_Array is org.allbinary.physics.movement.Movement_Package_References.Movement_Access_Array;
   function "=" (Left, Right : Movement_Access_Array) return Boolean renames org.allbinary.physics.movement.Movement_Package_References."=";
   subtype Movement_Access_Array_Access is org.allbinary.physics.movement.Movement_Package_References.Movement_Access_Array_Access;
   function "=" (Left, Right : Movement_Access_Array_Access) return Boolean renames org.allbinary.physics.movement.Movement_Package_References."=";
   subtype Movement_Access_Array_Access_Array is org.allbinary.physics.movement.Movement_Package_References.Movement_Access_Array_Access_Array;
   function "=" (Left, Right : Movement_Access_Array_Access_Array) return Boolean renames org.allbinary.physics.movement.Movement_Package_References."=";
   subtype Movement_Access_Array_Access_Array_Access is org.allbinary.physics.movement.Movement_Package_References.Movement_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Movement_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.physics.movement.Movement_Package_References."=";
   procedure Initialize_Fields (This : in out NoMovementFactory'Class) is
   begin
      null;
      This.movement := Movement_Package.Create;
   end Initialize_Fields;

   procedure Initialize (This : in out NoMovementFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NoMovementFactory_Access is
      This : constant NoMovementFactory_Access := new NoMovementFactory;
   begin
      NoMovementFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return NoMovementFactory_Access is
   begin
        return NoMovementFactory_Package.instance;
   end getInstance;

   function getMovmentInstance (This : in out NoMovementFactory) return Movement_Access is
   begin
        return This.movement;
   end getMovmentInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.physics.movement.NoMovementFactory_Package");
   instance := NoMovementFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.physics.movement.NoMovementFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.physics.movement.NoMovementFactory_Package;


