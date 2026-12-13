--  Generated Code Do Not Modify


with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.business.advertisement.AdConfiguration_Package; pragma Elaborate (org.allbinary.business.advertisement.AdConfiguration_Package);
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.business.advertisement.AppNameLicensingAdConfiguration_Package is

   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   procedure Initialize_Fields (This : in out AppNameLicensingAdConfiguration'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out AppNameLicensingAdConfiguration'Class) is
   begin
        AdConfiguration_Package.Initialize (This, new Java_Object_Access_Array'(Java_Box (StringUtil_Package.getInstance.EMPTY_STRING), Java_Box (StringUtil_Package.getInstance.EMPTY_STRING), Java_Box (StringUtil_Package.getInstance.EMPTY_STRING)));
   end Initialize;

   function Create return AppNameLicensingAdConfiguration_Access is
      This : constant AppNameLicensingAdConfiguration_Access := new AppNameLicensingAdConfiguration;
   begin
      AppNameLicensingAdConfiguration_Package.Initialize (This.all);
      return This;
   end Create;

end org.allbinary.business.advertisement.AppNameLicensingAdConfiguration_Package;


