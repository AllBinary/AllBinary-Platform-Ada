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

with AllBinary_Java;
limited with org.allbinary.game.input.TestingInputSingleton_Package;
package org.allbinary.game.input.TestingInputSingleton_Package_References is
   type TestingInputSingleton_Access is access all org.allbinary.game.input.TestingInputSingleton_Package.TestingInputSingleton'Class;
   type TestingInputSingleton_Access_Array is array (Natural range <>) of TestingInputSingleton_Access;
   type TestingInputSingleton_Access_Array_Access is access all TestingInputSingleton_Access_Array;
   type TestingInputSingleton_Access_Array_Access_Array is array (Natural range <>) of TestingInputSingleton_Access_Array_Access;
   type TestingInputSingleton_Access_Array_Access_Array_Access is access all TestingInputSingleton_Access_Array_Access_Array;
   type TestingInputSingleton_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Access_Array_Object'Class then TestingInputSingleton_Access_Array_Object'Class (Value.all).Value else null);
   type TestingInputSingleton_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Access_Array_Access_Array_Object'Class then TestingInputSingleton_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.input.TestingInputSingleton_Package_References;

with org.allbinary.game.input.TestingInputSingleton_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package; use org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.input.GameInputInterface_Package; use org.allbinary.game.input.GameInputInterface_Package;
with org.allbinary.game.input.GameInputProcessor_Package; use org.allbinary.game.input.GameInputProcessor_Package;
limited with org.allbinary.game.input.TestInputInterface_Package;
with org.allbinary.game.input.TestInputInterface_Package_References;

package org.allbinary.game.input.TestingInputSingleton_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GameKeyEvent_Package renames Standard.org.allbinary.game.input.event.GameKeyEvent_Package;
   package AllBinaryGameLayer_Package renames Standard.org.allbinary.game.layer.AllBinaryGameLayer_Package;
   package PaintableInterface_Package renames Standard.org.allbinary.graphics.paint.PaintableInterface_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype TestInputInterface_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access;
   use type TestInputInterface_Access;
   subtype TestInputInterface_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array;
   use type TestInputInterface_Access_Array;
   subtype TestInputInterface_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access;
   subtype TestInputInterface_Access_Array_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array;
   use type TestInputInterface_Access_Array_Access_Array;
   subtype TestInputInterface_Access_Array_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype TestingInputSingleton_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access;
   function "=" (Left, Right : TestingInputSingleton_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Package_References."=";
   subtype TestingInputSingleton_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Package_References."=";
   subtype TestingInputSingleton_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Package_References.Java_Unbox_TestingInputSingleton_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Access_Array_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Package_References."=";
   subtype TestingInputSingleton_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Access_Array_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Access_Array_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Package_References.Java_Unbox_TestingInputSingleton_Access_Array_Access_Array;

   type TestingInputSingleton is new AllBinaryGameLayer and GameInputInterface with record
      inputProcessorArray : GameInputProcessor_Access_Array_Access;
      testInputPaintable : PaintableInterface_Access;
   end record;
   instance : TestingInputSingleton_Access;

   procedure Initialize (This : in out TestingInputSingleton'Class);
   function Create return TestingInputSingleton_Access;
   function getInstance return TestingInputSingleton_Access;
   procedure initInputProcessors (This : in out TestingInputSingleton);
   procedure initInputProcessorsForTestInput (This : in out TestingInputSingleton; aTestInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class);
   procedure processInputList (This : in out TestingInputSingleton; allbinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class; list_Param : access BasicArrayList_Package.BasicArrayList'Class);
   procedure processInput (This : in out TestingInputSingleton; allbinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class);
   procedure paint (This : in out TestingInputSingleton; graphics_Param : access Graphics_Package.Graphics'Class);
   function implmentsGameInputInterface (This : in out TestingInputSingleton) return Boolean;

end org.allbinary.game.input.TestingInputSingleton_Package;

with AllBinary_Java;
limited with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package;
package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References is
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access is access all org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1'Class;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Object'Class (Value.all).Value else null);
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References;

with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package; use org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.input.GameInputProcessor_Package; use org.allbinary.game.input.GameInputProcessor_Package;
with org.allbinary.game.input.GameInputInterface_Package; use org.allbinary.game.input.GameInputInterface_Package;
limited with org.allbinary.game.input.TestingInputSingleton_Package;
with org.allbinary.game.input.TestingInputSingleton_Package_References;
limited with org.allbinary.game.input.TestInputInterface_Package;
with org.allbinary.game.input.TestInputInterface_Package_References;

package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GameKeyEvent_Package renames Standard.org.allbinary.game.input.event.GameKeyEvent_Package;
   package AllBinaryGameLayer_Package renames Standard.org.allbinary.game.layer.AllBinaryGameLayer_Package;
   package PaintableInterface_Package renames Standard.org.allbinary.graphics.paint.PaintableInterface_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype TestingInputSingleton_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access;
   use type TestingInputSingleton_Access;
   subtype TestingInputSingleton_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array;
   use type TestingInputSingleton_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access;
   subtype TestingInputSingleton_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array;
   use type TestingInputSingleton_Access_Array_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access_Array_Access;
   subtype TestInputInterface_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access;
   use type TestInputInterface_Access;
   subtype TestInputInterface_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array;
   use type TestInputInterface_Access_Array;
   subtype TestInputInterface_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access;
   subtype TestInputInterface_Access_Array_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array;
   use type TestInputInterface_Access_Array_Access_Array;
   subtype TestInputInterface_Access_Array_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array;
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access_Array_Access_Array;

   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_1 is new GameInputProcessor with record
      testInputInterface : TestInputInterface_Access;
   end record;

   procedure Initialize (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_1'Class; testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class);
   function Create (testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Access;
   procedure processEvent (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_1; allbinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class);

end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_1_Package;

with AllBinary_Java;
limited with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package;
package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References is
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access is access all org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2'Class;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Object'Class (Value.all).Value else null);
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References;

with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package; use org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.input.GameInputProcessor_Package; use org.allbinary.game.input.GameInputProcessor_Package;
with org.allbinary.game.input.GameInputInterface_Package; use org.allbinary.game.input.GameInputInterface_Package;
limited with org.allbinary.game.input.TestingInputSingleton_Package;
with org.allbinary.game.input.TestingInputSingleton_Package_References;
limited with org.allbinary.game.input.TestInputInterface_Package;
with org.allbinary.game.input.TestInputInterface_Package_References;

package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GameKeyEvent_Package renames Standard.org.allbinary.game.input.event.GameKeyEvent_Package;
   package AllBinaryGameLayer_Package renames Standard.org.allbinary.game.layer.AllBinaryGameLayer_Package;
   package PaintableInterface_Package renames Standard.org.allbinary.graphics.paint.PaintableInterface_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype TestingInputSingleton_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access;
   use type TestingInputSingleton_Access;
   subtype TestingInputSingleton_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array;
   use type TestingInputSingleton_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access;
   subtype TestingInputSingleton_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array;
   use type TestingInputSingleton_Access_Array_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access_Array_Access;
   subtype TestInputInterface_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access;
   use type TestInputInterface_Access;
   subtype TestInputInterface_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array;
   use type TestInputInterface_Access_Array;
   subtype TestInputInterface_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access;
   subtype TestInputInterface_Access_Array_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array;
   use type TestInputInterface_Access_Array_Access_Array;
   subtype TestInputInterface_Access_Array_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array;
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access_Array_Access_Array;

   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_2 is new GameInputProcessor with record
      testInputInterface : TestInputInterface_Access;
   end record;

   procedure Initialize (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_2'Class; testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class);
   function Create (testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Access;
   procedure processEvent (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_2; allbinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class);

end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_2_Package;

with AllBinary_Java;
limited with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package;
package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References is
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access is access all org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3'Class;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Object'Class (Value.all).Value else null);
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References;

with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package; use org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.input.GameInputProcessor_Package; use org.allbinary.game.input.GameInputProcessor_Package;
with org.allbinary.game.input.GameInputInterface_Package; use org.allbinary.game.input.GameInputInterface_Package;
limited with org.allbinary.game.input.TestingInputSingleton_Package;
with org.allbinary.game.input.TestingInputSingleton_Package_References;
limited with org.allbinary.game.input.TestInputInterface_Package;
with org.allbinary.game.input.TestInputInterface_Package_References;

package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GameKeyEvent_Package renames Standard.org.allbinary.game.input.event.GameKeyEvent_Package;
   package AllBinaryGameLayer_Package renames Standard.org.allbinary.game.layer.AllBinaryGameLayer_Package;
   package PaintableInterface_Package renames Standard.org.allbinary.graphics.paint.PaintableInterface_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype TestingInputSingleton_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access;
   use type TestingInputSingleton_Access;
   subtype TestingInputSingleton_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array;
   use type TestingInputSingleton_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access;
   subtype TestingInputSingleton_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array;
   use type TestingInputSingleton_Access_Array_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access_Array_Access;
   subtype TestInputInterface_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access;
   use type TestInputInterface_Access;
   subtype TestInputInterface_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array;
   use type TestInputInterface_Access_Array;
   subtype TestInputInterface_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access;
   subtype TestInputInterface_Access_Array_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array;
   use type TestInputInterface_Access_Array_Access_Array;
   subtype TestInputInterface_Access_Array_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array;
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access_Array_Access_Array;

   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_3 is new GameInputProcessor with record
      testInputInterface : TestInputInterface_Access;
   end record;

   procedure Initialize (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_3'Class; testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class);
   function Create (testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Access;
   procedure processEvent (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_3; allbinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class);

end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_3_Package;

with AllBinary_Java;
limited with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package;
package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References is
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access is access all org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4'Class;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Object'Class (Value.all).Value else null);
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References;

with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package; use org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.input.GameInputProcessor_Package; use org.allbinary.game.input.GameInputProcessor_Package;
with org.allbinary.game.input.GameInputInterface_Package; use org.allbinary.game.input.GameInputInterface_Package;
limited with org.allbinary.game.input.TestingInputSingleton_Package;
with org.allbinary.game.input.TestingInputSingleton_Package_References;
limited with org.allbinary.game.input.TestInputInterface_Package;
with org.allbinary.game.input.TestInputInterface_Package_References;

package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GameKeyEvent_Package renames Standard.org.allbinary.game.input.event.GameKeyEvent_Package;
   package AllBinaryGameLayer_Package renames Standard.org.allbinary.game.layer.AllBinaryGameLayer_Package;
   package PaintableInterface_Package renames Standard.org.allbinary.graphics.paint.PaintableInterface_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype TestingInputSingleton_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access;
   use type TestingInputSingleton_Access;
   subtype TestingInputSingleton_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array;
   use type TestingInputSingleton_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access;
   subtype TestingInputSingleton_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array;
   use type TestingInputSingleton_Access_Array_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access_Array_Access;
   subtype TestInputInterface_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access;
   use type TestInputInterface_Access;
   subtype TestInputInterface_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array;
   use type TestInputInterface_Access_Array;
   subtype TestInputInterface_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access;
   subtype TestInputInterface_Access_Array_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array;
   use type TestInputInterface_Access_Array_Access_Array;
   subtype TestInputInterface_Access_Array_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array;
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access_Array_Access_Array;

   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_4 is new GameInputProcessor with record
      testInputInterface : TestInputInterface_Access;
   end record;

   procedure Initialize (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_4'Class; testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class);
   function Create (testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Access;
   procedure processEvent (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_4; allbinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class);

end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_4_Package;

with AllBinary_Java;
limited with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package;
package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References is
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access is access all org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5'Class;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Object'Class (Value.all).Value else null);
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References;

with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package; use org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.input.GameInputProcessor_Package; use org.allbinary.game.input.GameInputProcessor_Package;
with org.allbinary.game.input.GameInputInterface_Package; use org.allbinary.game.input.GameInputInterface_Package;
limited with org.allbinary.game.input.TestingInputSingleton_Package;
with org.allbinary.game.input.TestingInputSingleton_Package_References;
limited with org.allbinary.game.input.TestInputInterface_Package;
with org.allbinary.game.input.TestInputInterface_Package_References;

package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GameKeyEvent_Package renames Standard.org.allbinary.game.input.event.GameKeyEvent_Package;
   package AllBinaryGameLayer_Package renames Standard.org.allbinary.game.layer.AllBinaryGameLayer_Package;
   package PaintableInterface_Package renames Standard.org.allbinary.graphics.paint.PaintableInterface_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype TestingInputSingleton_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access;
   use type TestingInputSingleton_Access;
   subtype TestingInputSingleton_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array;
   use type TestingInputSingleton_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access;
   subtype TestingInputSingleton_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array;
   use type TestingInputSingleton_Access_Array_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access_Array_Access;
   subtype TestInputInterface_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access;
   use type TestInputInterface_Access;
   subtype TestInputInterface_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array;
   use type TestInputInterface_Access_Array;
   subtype TestInputInterface_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access;
   subtype TestInputInterface_Access_Array_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array;
   use type TestInputInterface_Access_Array_Access_Array;
   subtype TestInputInterface_Access_Array_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array;
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access_Array_Access_Array;

   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_5 is new GameInputProcessor with record
      testInputInterface : TestInputInterface_Access;
   end record;

   procedure Initialize (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_5'Class; testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class);
   function Create (testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Access;
   procedure processEvent (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_5; allbinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class);

end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_5_Package;

with AllBinary_Java;
limited with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package;
package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References is
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access is access all org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6'Class;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array is array (Natural range <>) of TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access is access all TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array;
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Object'Class (Value.all).Value else null);
   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Object is new AllBinary_Java.Java_Object with record
      Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access;
   end record;
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access) return AllBinary_Java.Java_Object_Access is (if Value = null then null else new TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Object'(AllBinary_Java.Java_Object with Value => Value));
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array (Value : access AllBinary_Java.Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access is (if Value /= null and then Value.all in TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Object'Class then TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Object'Class (Value.all).Value else null);
end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References;

with org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Strings.Maps.Constants;
with Ada.Characters.Handling;
with Ada.Exceptions;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Tags;
with Ada.Text_IO;
with AllBinary_Java; use AllBinary_Java;
with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.input.event.GameKeyEvent_Package; use org.allbinary.game.input.event.GameKeyEvent_Package;
with org.allbinary.game.layer.AllBinaryGameLayer_Package; use org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package; use org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.game.input.GameInputProcessor_Package; use org.allbinary.game.input.GameInputProcessor_Package;
with org.allbinary.game.input.GameInputInterface_Package; use org.allbinary.game.input.GameInputInterface_Package;
limited with org.allbinary.game.input.TestingInputSingleton_Package;
with org.allbinary.game.input.TestingInputSingleton_Package_References;
limited with org.allbinary.game.input.TestInputInterface_Package;
with org.allbinary.game.input.TestInputInterface_Package_References;

package org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package is

   package Graphics_Package renames Standard.javax.microedition.lcdui.Graphics_Package;
   package GameKeyEvent_Package renames Standard.org.allbinary.game.input.event.GameKeyEvent_Package;
   package AllBinaryGameLayer_Package renames Standard.org.allbinary.game.layer.AllBinaryGameLayer_Package;
   package PaintableInterface_Package renames Standard.org.allbinary.graphics.paint.PaintableInterface_Package;
   package AllBinaryLayerManager_Package renames Standard.org.allbinary.layer.AllBinaryLayerManager_Package;
   package BasicArrayList_Package renames Standard.org.allbinary.util.BasicArrayList_Package;
   package Reference_Types is
   subtype TestingInputSingleton_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access;
   use type TestingInputSingleton_Access;
   subtype TestingInputSingleton_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array;
   use type TestingInputSingleton_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access;
   subtype TestingInputSingleton_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array;
   use type TestingInputSingleton_Access_Array_Access_Array;
   subtype TestingInputSingleton_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Package_References.TestingInputSingleton_Access_Array_Access_Array_Access;
   use type TestingInputSingleton_Access_Array_Access_Array_Access;
   subtype TestInputInterface_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access;
   use type TestInputInterface_Access;
   subtype TestInputInterface_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array;
   use type TestInputInterface_Access_Array;
   subtype TestInputInterface_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access;
   subtype TestInputInterface_Access_Array_Access_Array is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array;
   use type TestInputInterface_Access_Array_Access_Array;
   subtype TestInputInterface_Access_Array_Access_Array_Access is org.allbinary.game.input.TestInputInterface_Package_References.TestInputInterface_Access_Array_Access_Array_Access;
   use type TestInputInterface_Access_Array_Access_Array_Access;
   end Reference_Types;
   use Reference_Types;


   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array;
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References."=";
   subtype TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access is org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access;
   function "=" (Left, Right : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References."=";
   function Java_Box (Value : TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access) return Java_Object_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.Java_Box;
   function Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array (Value : access Java_Object'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array_Access renames org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package_References.Java_Unbox_TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access_Array_Access_Array;

   type TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 is new GameInputProcessor with record
      testInputInterface : TestInputInterface_Access;
   end record;

   procedure Initialize (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_6'Class; testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class);
   function Create (testInputInterface_Param : access TestInputInterface_Package.TestInputInterface'Class) return TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Access;
   procedure processEvent (This : in out TestingInputSingleton_Anon_initInputProcessorsForTestInput_6; allbinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class; gameKeyEvent_Param : access GameKeyEvent_Package.GameKeyEvent'Class);

end org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6_Package;


