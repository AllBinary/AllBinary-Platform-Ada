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


with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.BasicArrayList_Package_References;
with org.allbinary.util.BasicArrayListD_Package; use org.allbinary.util.BasicArrayListD_Package;
with org.allbinary.business.user.role.BasicUserRoleFactory_Package; use org.allbinary.business.user.role.BasicUserRoleFactory_Package;
with org.allbinary.util.BasicArrayListS_Package;
with org.allbinary.business.user.role.BasicUserRole_Package;
with org.allbinary.business.user.role.BasicUserRoleFactory_Package;
with org.allbinary.business.user.role.BasicUserRoleFactory_Package; pragma Elaborate (org.allbinary.business.user.role.BasicUserRoleFactory_Package);
with org.allbinary.util.BasicArrayListD_Package; pragma Elaborate (org.allbinary.util.BasicArrayListD_Package);

package body org.allbinary.business.user.role.StoreRoleFactory_Package is

   package BasicArrayListD_Package renames Standard.org.allbinary.util.BasicArrayListD_Package;
   subtype BasicArrayList_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access;
   function "=" (Left, Right : BasicArrayList_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array;
   function "=" (Left, Right : BasicArrayList_Access_Array) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access_Array is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access_Array;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access_Array) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   subtype BasicArrayList_Access_Array_Access_Array_Access is org.allbinary.util.BasicArrayList_Package_References.BasicArrayList_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicArrayList_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.BasicArrayList_Package_References."=";
   procedure Initialize_Fields (This : in out StoreRoleFactory'Class) is
   begin
      null;
      This.roles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.subscriberRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.wholesaleRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
   end Initialize_Fields;


   function getInstance return StoreRoleFactory_Access is
   begin
        return StoreRoleFactory_Package.instance;
   end getInstance;

   procedure Initialize (This : in out StoreRoleFactory'Class) is
      basicUserRoleFactory : BasicUserRoleFactory_Access;
   begin
      Initialize_Fields (This);
        basicUserRoleFactory := BasicUserRoleFactory_Package.getInstance;
        This.roles.add (basicUserRoleFactory.CUSTOMER);
        This.roles.add (basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        This.roles.add (basicUserRoleFactory.WHOLESALECUSTOMER);
        This.subscriberRoles.add (basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        This.wholesaleRoles.add (basicUserRoleFactory.WHOLESALECUSTOMER);
   end Initialize;

   function Create return StoreRoleFactory_Access is
      This : constant StoreRoleFactory_Access := new StoreRoleFactory;
   begin
      StoreRoleFactory_Package.Initialize (This.all);
      return This;
   end Create;

   function getRoles (This : in out StoreRoleFactory) return BasicArrayList_Access is
   begin
        return This.roles;
   end getRoles;

   function getSubscriberRoles (This : in out StoreRoleFactory) return BasicArrayList_Access is
   begin
        return This.subscriberRoles;
   end getSubscriberRoles;

   function getWholesaleRoles (This : in out StoreRoleFactory) return BasicArrayList_Access is
   begin
        return This.wholesaleRoles;
   end getWholesaleRoles;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.business.user.role.StoreRoleFactory_Package");
   instance := StoreRoleFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.business.user.role.StoreRoleFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.business.user.role.StoreRoleFactory_Package;


