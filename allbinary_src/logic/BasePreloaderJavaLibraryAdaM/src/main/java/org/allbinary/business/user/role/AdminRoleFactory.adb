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

package body org.allbinary.business.user.role.AdminRoleFactory_Package is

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
   procedure Initialize_Fields (This : in out AdminRoleFactory'Class) is
   begin
      null;
      This.adminRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.storeAdminRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.storeManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.productManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.reviewManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.customerManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.workflowManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.orderManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.adjusterManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.shippingManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
      This.webManagementRoles := BasicArrayList_Access (BasicArrayListD_Package.Create);
   end Initialize_Fields;


   function getInstance return AdminRoleFactory_Access is
   begin
        return AdminRoleFactory_Package.instance;
   end getInstance;

   procedure Initialize (This : in out AdminRoleFactory'Class) is
      basicUserRoleFactory : BasicUserRoleFactory_Access;
   begin
      Initialize_Fields (This);
        basicUserRoleFactory := BasicUserRoleFactory_Package.getInstance;
        This.adminRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.storeAdminRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.storeAdminRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.storeManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.storeManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.storeManagementRoles.add (basicUserRoleFactory.CUSTOMERMANAGER);
        This.storeManagementRoles.add (basicUserRoleFactory.ADJUSTER);
        This.storeManagementRoles.add (basicUserRoleFactory.PRODUCTMANAGER);
        This.storeManagementRoles.add (basicUserRoleFactory.REVIEWER);
        This.storeManagementRoles.add (basicUserRoleFactory.SHIPPING);
        This.productManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.productManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.productManagementRoles.add (basicUserRoleFactory.PRODUCTMANAGER);
        This.reviewManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.reviewManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.reviewManagementRoles.add (basicUserRoleFactory.REVIEWER);
        This.customerManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.customerManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.customerManagementRoles.add (basicUserRoleFactory.CUSTOMERMANAGER);
        This.workflowManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.workflowManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.workflowManagementRoles.add (basicUserRoleFactory.WORKFLOWEDITOR);
        This.orderManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.orderManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.adjusterManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.adjusterManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.adjusterManagementRoles.add (basicUserRoleFactory.ADJUSTER);
        This.shippingManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.shippingManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.shippingManagementRoles.add (basicUserRoleFactory.SHIPPING);
        This.webManagementRoles.add (basicUserRoleFactory.ADMINISTRATOR);
        This.webManagementRoles.add (basicUserRoleFactory.STOREMANAGER);
        This.webManagementRoles.add (basicUserRoleFactory.WEBMANAGER);
        This.webManagementRoles.add (basicUserRoleFactory.WORKFLOWEDITOR);
        This.webManagementRoles.add (basicUserRoleFactory.VIEWEDITOR);
   end Initialize;

   function Create return AdminRoleFactory_Access is
      This : constant AdminRoleFactory_Access := new AdminRoleFactory;
   begin
      AdminRoleFactory_Package.Initialize (This.all);
      return This;
   end Create;

   function getProductManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.productManagementRoles;
   end getProductManagementRoles;

   function getAdminRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.adminRoles;
   end getAdminRoles;

   function getStoreAdminRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.storeAdminRoles;
   end getStoreAdminRoles;

   function getStoreManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.storeManagementRoles;
   end getStoreManagementRoles;

   function getReviewManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.reviewManagementRoles;
   end getReviewManagementRoles;

   function getCustomerManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.customerManagementRoles;
   end getCustomerManagementRoles;

   function getWorkflowManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.workflowManagementRoles;
   end getWorkflowManagementRoles;

   function getWebManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.webManagementRoles;
   end getWebManagementRoles;

   function getShippingManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.shippingManagementRoles;
   end getShippingManagementRoles;

   function getAdjusterManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.adjusterManagementRoles;
   end getAdjusterManagementRoles;

   function getOrderManagementRoles (This : in out AdminRoleFactory) return BasicArrayList_Access is
   begin
        return This.orderManagementRoles;
   end getOrderManagementRoles;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.business.user.role.AdminRoleFactory_Package");
   instance := AdminRoleFactory_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.business.user.role.AdminRoleFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.business.user.role.AdminRoleFactory_Package;


