-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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


with org.allbinary.game.layer.special.SpecialGameInput_Package; use org.allbinary.game.layer.special.SpecialGameInput_Package;
with org.allbinary.game.layer.special.SpecialGameInput_Package_References;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.game.layer.special.SpecialGameInput_Package;
with org.allbinary.game.layer.special.SpecialGameInputInterface_Package;
with org.allbinary.game.layer.special.SpecialGameInput_Package; pragma Elaborate (org.allbinary.game.layer.special.SpecialGameInput_Package);

package body org.allbinary.game.layer.special.SpecialGameInputFactory_Package is

   subtype SpecialGameInput_Access is org.allbinary.game.layer.special.SpecialGameInput_Package_References.SpecialGameInput_Access;
   function "=" (Left, Right : SpecialGameInput_Access) return Boolean renames org.allbinary.game.layer.special.SpecialGameInput_Package_References."=";
   subtype SpecialGameInput_Access_Array is org.allbinary.game.layer.special.SpecialGameInput_Package_References.SpecialGameInput_Access_Array;
   function "=" (Left, Right : SpecialGameInput_Access_Array) return Boolean renames org.allbinary.game.layer.special.SpecialGameInput_Package_References."=";
   subtype SpecialGameInput_Access_Array_Access is org.allbinary.game.layer.special.SpecialGameInput_Package_References.SpecialGameInput_Access_Array_Access;
   function "=" (Left, Right : SpecialGameInput_Access_Array_Access) return Boolean renames org.allbinary.game.layer.special.SpecialGameInput_Package_References."=";
   subtype SpecialGameInput_Access_Array_Access_Array is org.allbinary.game.layer.special.SpecialGameInput_Package_References.SpecialGameInput_Access_Array_Access_Array;
   function "=" (Left, Right : SpecialGameInput_Access_Array_Access_Array) return Boolean renames org.allbinary.game.layer.special.SpecialGameInput_Package_References."=";
   subtype SpecialGameInput_Access_Array_Access_Array_Access is org.allbinary.game.layer.special.SpecialGameInput_Package_References.SpecialGameInput_Access_Array_Access_Array_Access;
   function "=" (Left, Right : SpecialGameInput_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.layer.special.SpecialGameInput_Package_References."=";
   procedure Initialize_Fields (This : in out SpecialGameInputFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out SpecialGameInputFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return SpecialGameInputFactory_Access is
      This : constant SpecialGameInputFactory_Access := new SpecialGameInputFactory;
   begin
      SpecialGameInputFactory_Package.Initialize (This.all);
      return This;
   end Create;


begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.layer.special.SpecialGameInputFactory_Package");
   NO_SPECIAL_GAME_INPUT := SpecialGameInput_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.layer.special.SpecialGameInputFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.game.layer.special.SpecialGameInputFactory_Package;


