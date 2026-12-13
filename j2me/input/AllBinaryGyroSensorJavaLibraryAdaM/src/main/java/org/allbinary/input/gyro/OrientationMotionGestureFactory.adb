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


with org.allbinary.game.input.InputFactory_Package; use org.allbinary.game.input.InputFactory_Package;
with org.allbinary.input.motion.gesture.MotionGestureInput_Package; use org.allbinary.input.motion.gesture.MotionGestureInput_Package;
with org.allbinary.input.motion.gesture.MotionGestureInput_Package_References;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.game.input.InputFactory_Package; pragma Elaborate (org.allbinary.game.input.InputFactory_Package);
with org.allbinary.input.motion.gesture.MotionGestureInput_Package; pragma Elaborate (org.allbinary.input.motion.gesture.MotionGestureInput_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);

package body org.allbinary.input.gyro.OrientationMotionGestureFactory_Package is

   package InputFactory_Package renames Standard.org.allbinary.game.input.InputFactory_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   subtype MotionGestureInput_Access is org.allbinary.input.motion.gesture.MotionGestureInput_Package_References.MotionGestureInput_Access;
   function "=" (Left, Right : MotionGestureInput_Access) return Boolean renames org.allbinary.input.motion.gesture.MotionGestureInput_Package_References."=";
   subtype MotionGestureInput_Access_Array is org.allbinary.input.motion.gesture.MotionGestureInput_Package_References.MotionGestureInput_Access_Array;
   function "=" (Left, Right : MotionGestureInput_Access_Array) return Boolean renames org.allbinary.input.motion.gesture.MotionGestureInput_Package_References."=";
   subtype MotionGestureInput_Access_Array_Access is org.allbinary.input.motion.gesture.MotionGestureInput_Package_References.MotionGestureInput_Access_Array_Access;
   function "=" (Left, Right : MotionGestureInput_Access_Array_Access) return Boolean renames org.allbinary.input.motion.gesture.MotionGestureInput_Package_References."=";
   subtype MotionGestureInput_Access_Array_Access_Array is org.allbinary.input.motion.gesture.MotionGestureInput_Package_References.MotionGestureInput_Access_Array_Access_Array;
   function "=" (Left, Right : MotionGestureInput_Access_Array_Access_Array) return Boolean renames org.allbinary.input.motion.gesture.MotionGestureInput_Package_References."=";
   subtype MotionGestureInput_Access_Array_Access_Array_Access is org.allbinary.input.motion.gesture.MotionGestureInput_Package_References.MotionGestureInput_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MotionGestureInput_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.input.motion.gesture.MotionGestureInput_Package_References."=";
   procedure Initialize_Fields (This : in out OrientationMotionGestureFactory'Class) is
   begin
      null;
      
      
      
      
      
      
   end Initialize_Fields;


   function getInstance return OrientationMotionGestureFactory_Access is
   begin
        if (Java_Object_Access (OrientationMotionGestureFactory_Package.instance)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            OrientationMotionGestureFactory_Package.instance := Java_Object_Access (OrientationMotionGestureFactory_Package.Create);
        end if;
        return OrientationMotionGestureFactory_Access (OrientationMotionGestureFactory_Package.instance);
   end getInstance;

   procedure Initialize (This : in out OrientationMotionGestureFactory'Class) is
      MAX : Integer;
   begin
      Initialize_Fields (This);
        MAX := InputFactory_Package.getInstance.MAX;
        This.LEFT := MotionGestureInput_Package.Create ((MAX) - (20), To_Unbounded_String ("Left Orient"));
        This.RIGHT := MotionGestureInput_Package.Create ((MAX) - (21), To_Unbounded_String ("Right Orient"));
        This.UP := MotionGestureInput_Package.Create ((MAX) - (22), To_Unbounded_String ("Up Orient"));
        This.DOWN := MotionGestureInput_Package.Create ((MAX) - (23), To_Unbounded_String ("Down Orient"));
        This.ROLL_LEFT := MotionGestureInput_Package.Create ((MAX) - (24), To_Unbounded_String ("Roll Left"));
        This.ROLL_RIGHT := MotionGestureInput_Package.Create ((MAX) - (25), To_Unbounded_String ("Roll Right"));
   end Initialize;

   function Create return OrientationMotionGestureFactory_Access is
      This : constant OrientationMotionGestureFactory_Access := new OrientationMotionGestureFactory;
   begin
      OrientationMotionGestureFactory_Package.Initialize (This.all);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.gyro.OrientationMotionGestureFactory_Package");
   instance := NullUtil_Package.getInstance.NULL_OBJECT;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.gyro.OrientationMotionGestureFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.input.gyro.OrientationMotionGestureFactory_Package;


