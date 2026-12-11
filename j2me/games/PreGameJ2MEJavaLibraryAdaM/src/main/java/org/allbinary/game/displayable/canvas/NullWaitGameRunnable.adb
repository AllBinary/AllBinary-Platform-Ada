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


with org.allbinary.game.displayable.canvas.GameRunnable_Package; pragma Elaborate (org.allbinary.game.displayable.canvas.GameRunnable_Package);

package body org.allbinary.game.displayable.canvas.NullWaitGameRunnable_Package is

   procedure Initialize_Fields (This : in out NullWaitGameRunnable'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullWaitGameRunnable'Class) is
   begin
      GameRunnable_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return NullWaitGameRunnable_Access is
      This : constant NullWaitGameRunnable_Access := new NullWaitGameRunnable;
   begin
      NullWaitGameRunnable_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return GameRunnable_Access is
   begin
        return NullWaitGameRunnable_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.displayable.canvas.NullWaitGameRunnable_Package");
   instance := GameRunnable_Access (NullWaitGameRunnable_Package.Create);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.displayable.canvas.NullWaitGameRunnable_Package", Java_Static_Initializer_Error);

end org.allbinary.game.displayable.canvas.NullWaitGameRunnable_Package;


