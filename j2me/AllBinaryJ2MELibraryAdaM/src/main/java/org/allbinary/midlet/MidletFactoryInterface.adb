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


with javax.microedition.midlet.MIDlet_Package; use javax.microedition.midlet.MIDlet_Package;
with javax.microedition.midlet.MIDlet_Package_References;
with org.allbinary.midlet.AllBinaryMidlet_Package; use org.allbinary.midlet.AllBinaryMidlet_Package;
with org.allbinary.util.ABHashtable_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package;
with javax.microedition.lcdui.BaseDisplay_Package;
with javax.microedition.lcdui.Command_Package;
with javax.microedition.lcdui.CommandListener_Package;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.lcdui.Display_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with javax.microedition.midlet.MIDletStateChangeException_Package;
with org.allbinary.midlet.AllBinaryMidlet_Package; pragma Elaborate (org.allbinary.midlet.AllBinaryMidlet_Package);

package body org.allbinary.midlet.MidletFactoryInterface_Package is

   subtype MIDlet_Access is Standard.javax.microedition.midlet.MIDlet_Package_References.MIDlet_Access;
   function "=" (Left, Right : MIDlet_Access) return Boolean renames Standard.javax.microedition.midlet.MIDlet_Package_References."=";
   subtype MIDlet_Access_Array is Standard.javax.microedition.midlet.MIDlet_Package_References.MIDlet_Access_Array;
   function "=" (Left, Right : MIDlet_Access_Array) return Boolean renames Standard.javax.microedition.midlet.MIDlet_Package_References."=";
   subtype MIDlet_Access_Array_Access is Standard.javax.microedition.midlet.MIDlet_Package_References.MIDlet_Access_Array_Access;
   function "=" (Left, Right : MIDlet_Access_Array_Access) return Boolean renames Standard.javax.microedition.midlet.MIDlet_Package_References."=";
   subtype MIDlet_Access_Array_Access_Array is Standard.javax.microedition.midlet.MIDlet_Package_References.MIDlet_Access_Array_Access_Array;
   function "=" (Left, Right : MIDlet_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.midlet.MIDlet_Package_References."=";
   subtype MIDlet_Access_Array_Access_Array_Access is Standard.javax.microedition.midlet.MIDlet_Package_References.MIDlet_Access_Array_Access_Array_Access;
   function "=" (Left, Right : MIDlet_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.midlet.MIDlet_Package_References."=";
   procedure Initialize_Fields (This : in out MidletFactoryInterface'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out MidletFactoryInterface'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return MidletFactoryInterface_Access is
      This : constant MidletFactoryInterface_Access := new MidletFactoryInterface;
   begin
      MidletFactoryInterface_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance (This : in out MidletFactoryInterface) return MIDlet_Access is
   begin
        return MIDlet_Access (AllBinaryMidlet_Package.getNullInstance);
   end getInstance;

end org.allbinary.midlet.MidletFactoryInterface_Package;


