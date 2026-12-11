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


with org.allbinary.MIDPUtil_Package; use org.allbinary.MIDPUtil_Package;
with org.allbinary.MIDPUtil_Package_References;
with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
with javax.microedition.lcdui.Image_Package;
with org.allbinary.MIDPUtil_Package; pragma Elaborate (org.allbinary.MIDPUtil_Package);

package body javax.microedition.lcdui.ChoiceGroupImageFactory_Package is

   subtype MIDPUtil_Access is Standard.org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access;
   function "=" (Left, Right : MIDPUtil_Access) return Boolean renames Standard.org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array is Standard.org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array;
   function "=" (Left, Right : MIDPUtil_Access_Array) return Boolean renames Standard.org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access is Standard.org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access) return Boolean renames Standard.org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access_Array is Standard.org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access_Array;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access_Array) return Boolean renames Standard.org.allbinary.MIDPUtil_Package_References."=";
   subtype MIDPUtil_Access_Array_Access_Array_Access is Standard.org.allbinary.MIDPUtil_Package_References.MIDPUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MIDPUtil_Access_Array_Access_Array_Access) return Boolean renames Standard.org.allbinary.MIDPUtil_Package_References."=";
   subtype Image_Access is javax.microedition.lcdui.Image_Package_References.Image_Access;
   function "=" (Left, Right : Image_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array is javax.microedition.lcdui.Image_Package_References.Image_Access_Array;
   function "=" (Left, Right : Image_Access_Array) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array;
   function "=" (Left, Right : Image_Access_Array_Access_Array) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array_Access is javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access_Array_Access) return Boolean renames javax.microedition.lcdui.Image_Package_References."=";
   procedure Initialize_Fields (This : in out ChoiceGroupImageFactory'Class) is
   begin
      null;
      This.multiOff := new Short_Short_Integer_Array'(Short_Short_Integer (-(119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, Short_Short_Integer (-(12)), Short_Short_Integer (-(117)), 0, 0, 0, 6, 80, 76, 84, 69, Short_Short_Integer (-(1)), Short_Short_Integer (-(1)), Short_Short_Integer (-(1)), Short_Short_Integer (-(69)), Short_Short_Integer (-(69)), Short_Short_Integer (-(69)), Short_Short_Integer (-(57)), 75, Short_Short_Integer (-(33)), Short_Short_Integer (-(8)), 0, 0, 0, 30, 73, 68, 65, 84, 120, Short_Short_Integer (-(38)), 99, 96, 96, 96, 96, 12, 101, Short_Short_Integer (-(8)), Short_Short_Integer (-(51)), Short_Short_Integer (-(32)), Short_Short_Integer (-(64)), 32, Short_Short_Integer (-(64)), Short_Short_Integer (-(60)), Short_Short_Integer (-(64)), Short_Short_Integer (-(64)), Short_Short_Integer (-(128)), 11, 51, Short_Short_Integer (-(122)), 50, Short_Short_Integer (-(4)), 6, 0, 63, 116, 3, 1, 53, Short_Short_Integer (-(108)), 39, Short_Short_Integer (-(26)), 0, 0, 0, 0, 73, 69, 78, 68, Short_Short_Integer (-(82)), 66, 96, Short_Short_Integer (-(126)));
      This.multiOn := new Short_Short_Integer_Array'(Short_Short_Integer (-(119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, Short_Short_Integer (-(12)), Short_Short_Integer (-(117)), 0, 0, 0, 12, 80, 76, 84, 69, Short_Short_Integer (-(1)), Short_Short_Integer (-(1)), Short_Short_Integer (-(1)), Short_Short_Integer (-(69)), Short_Short_Integer (-(69)), Short_Short_Integer (-(69)), 106, 106, 106, 2, 2, 2, 106, Short_Short_Integer (-(103)), 14, Short_Short_Integer (-(47)), 0, 0, 0, 53, 73, 68, 65, 84, 120, Short_Short_Integer (-(38)), 99, 96, 96, 124, Short_Short_Integer (-(64)), Short_Short_Integer (-(16)), Short_Short_Integer (-(1)), Short_Short_Integer (-(77)), 3, Short_Short_Integer (-(45)), 65, Short_Short_Integer (-(111)), 15, 76, 12, 108, 12, 76, 12, Short_Short_Integer (-(4)), 12, 76, 12, 18, 12, 76, Short_Short_Integer (-(68)), 127, 24, Short_Short_Integer (-(104)), 126, 45, 96, 96, Short_Short_Integer (-(7)), Short_Short_Integer (-(11)), Short_Short_Integer (-(109)), Short_Short_Integer (-(127)), Short_Short_Integer (-(23)), Short_Short_Integer (-(65)), 3, 3, Short_Short_Integer (-(29)), 127, Short_Short_Integer (-(122)), Short_Short_Integer (-(113)), 0, 5, 37, 12, Short_Short_Integer (-(34)), 1, Short_Short_Integer (-(99)), Short_Short_Integer (-(83)), 100, 0, 0, 0, 0, 73, 69, 78, 68, Short_Short_Integer (-(82)), 66, 96, Short_Short_Integer (-(126)));
      This.radioOff := new Short_Short_Integer_Array'(Short_Short_Integer (-(119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, Short_Short_Integer (-(44)), Short_Short_Integer (-(62)), Short_Short_Integer (-(97)), Short_Short_Integer (-(75)), 0, 0, 0, 9, 80, 76, 84, 69, Short_Short_Integer (-(1)), Short_Short_Integer (-(1)), Short_Short_Integer (-(1)), Short_Short_Integer (-(69)), Short_Short_Integer (-(69)), Short_Short_Integer (-(69)), 106, 106, 106, Short_Short_Integer (-(44)), 13, Short_Short_Integer (-(1)), Short_Short_Integer (-(24)), 0, 0, 0, 42, 73, 68, 65, 84, 120, Short_Short_Integer (-(38)), 99, 96, 90, Short_Short_Integer (-(59)), Short_Short_Integer (-(64)), 32, Short_Short_Integer (-(63)), 48, Short_Short_Integer (-(127)), 65, Short_Short_Integer (-(127)), 65, Short_Short_Integer (-(127)), 41, Short_Short_Integer (-(127)), Short_Short_Integer (-(31)), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, Short_Short_Integer (-(6)), Short_Short_Integer (-(63)), 80, Short_Short_Integer (-(64)), Short_Short_Integer (-(64)), Short_Short_Integer (-(76)), Short_Short_Integer (-(118)), 1, 0, 113, 24, 5, 61, 73, Short_Short_Integer (-(68)), Short_Short_Integer (-(100)), 98, 0, 0, 0, 0, 73, 69, 78, 68, Short_Short_Integer (-(82)), 66, 96, Short_Short_Integer (-(126)));
      This.radioOn := new Short_Short_Integer_Array'(Short_Short_Integer (-(119)), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, Short_Short_Integer (-(44)), Short_Short_Integer (-(62)), Short_Short_Integer (-(97)), Short_Short_Integer (-(75)), 0, 0, 0, 12, 80, 76, 84, 69, Short_Short_Integer (-(1)), Short_Short_Integer (-(1)), Short_Short_Integer (-(1)), Short_Short_Integer (-(69)), Short_Short_Integer (-(69)), Short_Short_Integer (-(69)), 106, 106, 106, 2, 2, 2, 106, Short_Short_Integer (-(103)), 14, Short_Short_Integer (-(47)), 0, 0, 0, 50, 73, 68, 65, 84, 120, Short_Short_Integer (-(38)), 5, Short_Short_Integer (-(63)), 65, 13, 0, 32, 12, 4, Short_Short_Integer (-(63)), Short_Short_Integer (-(19)), Short_Short_Integer (-(11)), Short_Short_Integer (-(117)), 1, 18, 68, Short_Short_Integer (-(100)), 10, 52, 19, 94, 72, 64, 17, 101, Short_Short_Integer (-(122)), 44, Short_Short_Integer (-(44)), Short_Short_Integer (-(29)), 98, Short_Short_Integer (-(52)), 89, 77, Short_Short_Integer (-(102)), 40, 2, 85, Short_Short_Integer (-(95)), Short_Short_Integer (-(73)), Short_Short_Integer (-(63)), Short_Short_Integer (-(104)), Short_Short_Integer (-(63)), 37, Short_Short_Integer (-(117)), 15, Short_Short_Integer (-(40)), 119, 10, 41, 78, 26, Short_Short_Integer (-(79)), 59, 0, 0, 0, 0, 73, 69, 78, 68, Short_Short_Integer (-(82)), 66, 96, Short_Short_Integer (-(126)));
      This.midpUtil := MIDPUtil_Package.getInstance;
      This.imgMultiOffO := This.midpUtil.createImageFromByteArray (This.multiOff, 0, This.multiOff'Length);
      This.imgMultiOnO := This.midpUtil.createImageFromByteArray (This.multiOn, 0, This.multiOn'Length);
      This.imgRadioOffO := This.midpUtil.createImageFromByteArray (This.radioOff, 0, This.radioOff'Length);
      This.imgRadioOnO := This.midpUtil.createImageFromByteArray (This.radioOn, 0, This.radioOn'Length);
      This.imgMultiOff := This.imgMultiOffO;
      This.imgMultiOn := This.imgMultiOnO;
      This.imgRadioOff := This.imgRadioOffO;
      This.imgRadioOn := This.imgRadioOnO;
      This.imageArray := new Image_Access_Array'(This.imgMultiOff, This.imgMultiOn, This.imgRadioOff, This.imgRadioOn);
   end Initialize_Fields;

   procedure Initialize (This : in out ChoiceGroupImageFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return ChoiceGroupImageFactory_Access is
      This : constant ChoiceGroupImageFactory_Access := new ChoiceGroupImageFactory;
   begin
      ChoiceGroupImageFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return ChoiceGroupImageFactory_Access is
   begin
        return ChoiceGroupImageFactory_Package.instance;
   end getInstance;

   function getImageArray (This : in out ChoiceGroupImageFactory) return Image_Access_Array_Access is
   begin
        return This.imageArray;
   end getImageArray;

   procedure init (This : in out ChoiceGroupImageFactory; imageArray : Image_Access_Array_Access) is
   begin
        This.imgMultiOff := imageArray (0);
        This.imageArray (0) := This.imgMultiOff;
        This.imgMultiOn := imageArray (1);
        This.imageArray (1) := This.imgMultiOn;
        This.imgRadioOff := imageArray (2);
        This.imageArray (2) := This.imgRadioOff;
        This.imgRadioOn := imageArray (3);
        This.imageArray (3) := This.imgRadioOn;
   end init;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("javax.microedition.lcdui.ChoiceGroupImageFactory_Package");
   instance := ChoiceGroupImageFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("javax.microedition.lcdui.ChoiceGroupImageFactory_Package", Java_Static_Initializer_Error);

end javax.microedition.lcdui.ChoiceGroupImageFactory_Package;


