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


with javax.microedition.khronos.opengles.GL10_Package; use javax.microedition.khronos.opengles.GL10_Package;
with javax.microedition.khronos.opengles.GL10_Package_References;

package body org.allbinary.device.LoadTextures_Package is

   subtype GL10_Access is Standard.javax.microedition.khronos.opengles.GL10_Package_References.GL10_Access;
   function "=" (Left, Right : GL10_Access) return Boolean renames Standard.javax.microedition.khronos.opengles.GL10_Package_References."=";
   subtype GL10_Access_Array is Standard.javax.microedition.khronos.opengles.GL10_Package_References.GL10_Access_Array;
   function "=" (Left, Right : GL10_Access_Array) return Boolean renames Standard.javax.microedition.khronos.opengles.GL10_Package_References."=";
   subtype GL10_Access_Array_Access is Standard.javax.microedition.khronos.opengles.GL10_Package_References.GL10_Access_Array_Access;
   function "=" (Left, Right : GL10_Access_Array_Access) return Boolean renames Standard.javax.microedition.khronos.opengles.GL10_Package_References."=";
   subtype GL10_Access_Array_Access_Array is Standard.javax.microedition.khronos.opengles.GL10_Package_References.GL10_Access_Array_Access_Array;
   function "=" (Left, Right : GL10_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.khronos.opengles.GL10_Package_References."=";
   subtype GL10_Access_Array_Access_Array_Access is Standard.javax.microedition.khronos.opengles.GL10_Package_References.GL10_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GL10_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.khronos.opengles.GL10_Package_References."=";
   procedure Initialize_Fields (This : in out LoadTextures'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out LoadTextures'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return LoadTextures_Access is
      This : constant LoadTextures_Access := new LoadTextures;
   begin
      LoadTextures_Package.Initialize (This.all);
      return This;
   end Create;


   --  throws Exception
   procedure load (This : in out LoadTextures; gl_Param : access GL10_Package.GL10'Class) is
      gl : constant GL10_Access := GL10_Access (gl_Param);
   begin
        null;
   end load;

end org.allbinary.device.LoadTextures_Package;


