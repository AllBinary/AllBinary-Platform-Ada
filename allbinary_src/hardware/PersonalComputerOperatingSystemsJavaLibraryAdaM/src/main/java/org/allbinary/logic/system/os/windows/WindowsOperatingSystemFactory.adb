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


with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.communication.log.config.type_Id.LogConfigTypeFactory_Package; use org.allbinary.logic.communication.log.config.type_Id.LogConfigTypeFactory_Package;
with org.allbinary.logic.communication.log.config.type_Id.LogConfigTypes_Package; use org.allbinary.logic.communication.log.config.type_Id.LogConfigTypes_Package;
with org.allbinary.logic.system.os.GenericOperatingSystem_Package; use org.allbinary.logic.system.os.GenericOperatingSystem_Package;
with org.allbinary.logic.system.os.GenericOperatingSystem_Package_References;
with org.allbinary.logic.system.os.NoOperatingSystem_Package; use org.allbinary.logic.system.os.NoOperatingSystem_Package;
with org.allbinary.logic.system.os.OperatingSystems_Package; use org.allbinary.logic.system.os.OperatingSystems_Package;
with org.allbinary.logic.system.os.SystemProperties_Package; use org.allbinary.logic.system.os.SystemProperties_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.logic.system.os.windows.WindowsOS_Package; use org.allbinary.logic.system.os.windows.WindowsOS_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.logic.communication.log.config.type_Id.LogConfigType_Package;
with org.allbinary.logic.system.os.windows.WindowsOS_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.communication.log.config.type_Id.LogConfigTypeFactory_Package; pragma Elaborate (org.allbinary.logic.communication.log.config.type_Id.LogConfigTypeFactory_Package);
with org.allbinary.logic.communication.log.config.type_Id.LogConfigTypes_Package; pragma Elaborate (org.allbinary.logic.communication.log.config.type_Id.LogConfigTypes_Package);
with org.allbinary.logic.system.os.NoOperatingSystem_Package; pragma Elaborate (org.allbinary.logic.system.os.NoOperatingSystem_Package);
with org.allbinary.logic.system.os.OperatingSystems_Package; pragma Elaborate (org.allbinary.logic.system.os.OperatingSystems_Package);
with org.allbinary.logic.system.os.SystemProperties_Package; pragma Elaborate (org.allbinary.logic.system.os.SystemProperties_Package);
with org.allbinary.logic.system.os.windows.WindowsOS_Package; pragma Elaborate (org.allbinary.logic.system.os.windows.WindowsOS_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory_Package is

   package LogConfigTypeFactory_Package renames Standard.org.allbinary.logic.communication.log.config.type_Id.LogConfigTypeFactory_Package;
   package LogConfigTypes_Package renames Standard.org.allbinary.logic.communication.log.config.type_Id.LogConfigTypes_Package;
   package NoOperatingSystem_Package renames Standard.org.allbinary.logic.system.os.NoOperatingSystem_Package;
   package OperatingSystems_Package renames Standard.org.allbinary.logic.system.os.OperatingSystems_Package;
   package SystemProperties_Package renames Standard.org.allbinary.logic.system.os.SystemProperties_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype LogUtil_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access;
   function "=" (Left, Right : LogUtil_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype LogUtil_Access_Array_Access_Array_Access is org.allbinary.logic.communication.log.LogUtil_Package_References.LogUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LogUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.communication.log.LogUtil_Package_References."=";
   subtype GenericOperatingSystem_Access is org.allbinary.logic.system.os.GenericOperatingSystem_Package_References.GenericOperatingSystem_Access;
   function "=" (Left, Right : GenericOperatingSystem_Access) return Boolean renames org.allbinary.logic.system.os.GenericOperatingSystem_Package_References."=";
   subtype GenericOperatingSystem_Access_Array is org.allbinary.logic.system.os.GenericOperatingSystem_Package_References.GenericOperatingSystem_Access_Array;
   function "=" (Left, Right : GenericOperatingSystem_Access_Array) return Boolean renames org.allbinary.logic.system.os.GenericOperatingSystem_Package_References."=";
   subtype GenericOperatingSystem_Access_Array_Access is org.allbinary.logic.system.os.GenericOperatingSystem_Package_References.GenericOperatingSystem_Access_Array_Access;
   function "=" (Left, Right : GenericOperatingSystem_Access_Array_Access) return Boolean renames org.allbinary.logic.system.os.GenericOperatingSystem_Package_References."=";
   subtype GenericOperatingSystem_Access_Array_Access_Array is org.allbinary.logic.system.os.GenericOperatingSystem_Package_References.GenericOperatingSystem_Access_Array_Access_Array;
   function "=" (Left, Right : GenericOperatingSystem_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.system.os.GenericOperatingSystem_Package_References."=";
   subtype GenericOperatingSystem_Access_Array_Access_Array_Access is org.allbinary.logic.system.os.GenericOperatingSystem_Package_References.GenericOperatingSystem_Access_Array_Access_Array_Access;
   function "=" (Left, Right : GenericOperatingSystem_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.system.os.GenericOperatingSystem_Package_References."=";
   procedure Initialize_Fields (This : in out WindowsOperatingSystemFactory'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
   end Initialize_Fields;


   function getInstance return WindowsOperatingSystemFactory_Access is
   begin
        return WindowsOperatingSystemFactory_Package.instance;
   end getInstance;

   procedure Initialize (This : in out WindowsOperatingSystemFactory'Class) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return WindowsOperatingSystemFactory_Access is
      This : constant WindowsOperatingSystemFactory_Access := new WindowsOperatingSystemFactory;
   begin
      WindowsOperatingSystemFactory_Package.Initialize (This.all);
      return This;
   end Create;

   function getOperatingSystemInstance (This : in out WindowsOperatingSystemFactory) return GenericOperatingSystem_Access is
      operatingSystems : OperatingSystems_Access;
      osName : Unbounded_String;
      operatingSystemInterface : GenericOperatingSystem_Access;
      commonStrings : CommonStrings_Access;
   begin
        begin
            operatingSystems := OperatingSystems_Package.getInstance;
            osName := SystemProperties_Package.getInstance.getName;
            operatingSystemInterface := null;
            if (Java_Compare_To (osName, operatingSystems.WINDOWS_NT)) = (0) then
                operatingSystemInterface := GenericOperatingSystem_Access (WindowsOS_Package.Create);
            elsif (Java_Compare_To (osName, operatingSystems.WINDOWS_10)) = (0) then
                operatingSystemInterface := GenericOperatingSystem_Access (WindowsOS_Package.Create);
            elsif (Java_Compare_To (osName, operatingSystems.WINDOWS_11)) = (0) then
                operatingSystemInterface := GenericOperatingSystem_Access (WindowsOS_Package.Create);
            elsif (Java_Compare_To (osName, operatingSystems.WINDOWS2000)) = (0) then
                operatingSystemInterface := GenericOperatingSystem_Access (WindowsOS_Package.Create);
            elsif (Java_Compare_To (osName, operatingSystems.WINDOWS_XP)) = (0) then
                operatingSystemInterface := GenericOperatingSystem_Access (WindowsOS_Package.Create);
            elsif (Java_Compare_To (osName, operatingSystems.WINDOWS_VISTA)) = (0) then
                operatingSystemInterface := GenericOperatingSystem_Access (WindowsOS_Package.Create);
            else
                if operatingSystems.isUnknownSpecificOSAllowed then
                    operatingSystemInterface := GenericOperatingSystem_Access (WindowsOS_Package.Create);
                else
                    Java_Throw (Java_New_Exception ("Exception", To_Unbounded_String ("Specific Windows OS Not Supported: ") & osName));
                end if;
            end if;
            return operatingSystemInterface;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            if LogConfigTypes_Package.LOGGING.contains (LogConfigTypeFactory_Package.getInstance.FACTORYERROR) then
                commonStrings := CommonStrings_Package.getInstance;
                This.logUtil.put (commonStrings.EXCEPTION_Id, WindowsOperatingSystemFactory_Access'(This'Unchecked_Access), commonStrings.GET_INSTANCE, e);
            end if;
            return GenericOperatingSystem_Access (NoOperatingSystem_Package.NO_OPERATING_SYSTEM);
                end;
        end;
   end getOperatingSystemInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory_Package");
   instance := WindowsOperatingSystemFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory_Package;


