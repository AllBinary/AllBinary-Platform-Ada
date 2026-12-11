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


with org.allbinary.logic.util.event.AllBinaryEventObject_Package; use org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package; pragma Elaborate (org.allbinary.logic.util.event.AllBinaryEventObject_Package);

package body org.allbinary.android.input.motion.event.AnalogControllerConfigurationEvent_Package is

   procedure Initialize_Fields (This : in out AnalogControllerConfigurationEvent'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out AnalogControllerConfigurationEvent'Class; anyType_Param : access Java_Object'Class) is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        AllBinaryEventObject_Package.Initialize (This, anyType);
   end Initialize;

   function Create (anyType_Param : access Java_Object'Class) return AnalogControllerConfigurationEvent_Access is
      This : constant AnalogControllerConfigurationEvent_Access := new AnalogControllerConfigurationEvent;
   begin
      AnalogControllerConfigurationEvent_Package.Initialize (This.all, anyType_Param);
      return This;
   end Create;

end org.allbinary.android.input.motion.event.AnalogControllerConfigurationEvent_Package;


