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


with org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package; use org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package;
with org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References;
with org.allbinary.graphics.form.item.LimitCommandsVisitor_Package; use org.allbinary.graphics.form.item.LimitCommandsVisitor_Package;
with org.allbinary.graphics.form.item.ABCustomItem_Package;
with org.allbinary.graphics.color.BasicColor_Package;
with org.allbinary.logic.util.visitor.Visitor_Package;
with org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package; pragma Elaborate (org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package);
with org.allbinary.graphics.form.item.LimitCommandsVisitor_Package; pragma Elaborate (org.allbinary.graphics.form.item.LimitCommandsVisitor_Package);

package body org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory_Package is

   package LimitCommandsVisitor_Package renames Standard.org.allbinary.graphics.form.item.LimitCommandsVisitor_Package;
   subtype CommandTextItemArrayFactory_Access is org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References.CommandTextItemArrayFactory_Access;
   function "=" (Left, Right : CommandTextItemArrayFactory_Access) return Boolean renames org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References."=";
   subtype CommandTextItemArrayFactory_Access_Array is org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References.CommandTextItemArrayFactory_Access_Array;
   function "=" (Left, Right : CommandTextItemArrayFactory_Access_Array) return Boolean renames org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References."=";
   subtype CommandTextItemArrayFactory_Access_Array_Access is org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References.CommandTextItemArrayFactory_Access_Array_Access;
   function "=" (Left, Right : CommandTextItemArrayFactory_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References."=";
   subtype CommandTextItemArrayFactory_Access_Array_Access_Array is org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References.CommandTextItemArrayFactory_Access_Array_Access_Array;
   function "=" (Left, Right : CommandTextItemArrayFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References."=";
   subtype CommandTextItemArrayFactory_Access_Array_Access_Array_Access is org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References.CommandTextItemArrayFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CommandTextItemArrayFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.form.item.CommandTextItemArrayFactory_Package_References."=";
   procedure Initialize_Fields (This : in out DemoLimitedCommandTextItemArrayFactory'Class) is
   begin
      null;
      This.commandTextItemArrayFactory := CommandTextItemArrayFactory_Package.Create (LimitCommandsVisitor_Package.Create);
   end Initialize_Fields;

   procedure Initialize (This : in out DemoLimitedCommandTextItemArrayFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return DemoLimitedCommandTextItemArrayFactory_Access is
      This : constant DemoLimitedCommandTextItemArrayFactory_Access := new DemoLimitedCommandTextItemArrayFactory;
   begin
      DemoLimitedCommandTextItemArrayFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return DemoLimitedCommandTextItemArrayFactory_Access is
   begin
        return DemoLimitedCommandTextItemArrayFactory_Package.instance;
   end getInstance;

   function getCommandTextItemArrayFactory (This : in out DemoLimitedCommandTextItemArrayFactory) return CommandTextItemArrayFactory_Access is
   begin
        return This.commandTextItemArrayFactory;
   end getCommandTextItemArrayFactory;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory_Package");
   instance := DemoLimitedCommandTextItemArrayFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory_Package;


