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


with jsinterop.annotations.JsType_Package; use jsinterop.annotations.JsType_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.string_Id.CommonStrings_Package_References;
with jsinterop.annotations.JsMethod_Package; use jsinterop.annotations.JsMethod_Package;
with jsinterop.annotations.JsConstructor_Package; use jsinterop.annotations.JsConstructor_Package;
with jsinterop.annotations.JsProperty_Package; use jsinterop.annotations.JsProperty_Package;
with org.allbinary.logic.util.cache.CacheableInterface_Package; use org.allbinary.logic.util.cache.CacheableInterface_Package;
with org.allbinary.logic.util.cache.CacheableInterface_Package_References;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.logic.util.cache.CacheableInterface_Package;
with org.allbinary.logic.util.cache.BaseBasicArrayListCache_Package; pragma Elaborate (org.allbinary.logic.util.cache.BaseBasicArrayListCache_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.logic.util.cache.IndexedBasicArrayListCache_Package is

   package JsType_Package renames Standard.jsinterop.annotations.JsType_Package;
   package JsMethod_Package renames Standard.jsinterop.annotations.JsMethod_Package;
   package JsConstructor_Package renames Standard.jsinterop.annotations.JsConstructor_Package;
   package JsProperty_Package renames Standard.jsinterop.annotations.JsProperty_Package;
   subtype CommonStrings_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access;
   function "=" (Left, Right : CommonStrings_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array;
   function "=" (Left, Right : CommonStrings_Access_Array) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access;
   function "=" (Left, Right : CommonStrings_Access_Array_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access_Array is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access_Array;
   function "=" (Left, Right : CommonStrings_Access_Array_Access_Array) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CommonStrings_Access_Array_Access_Array_Access is org.allbinary.string_Id.CommonStrings_Package_References.CommonStrings_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CommonStrings_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.string_Id.CommonStrings_Package_References."=";
   subtype CacheableInterface_Access is org.allbinary.logic.util.cache.CacheableInterface_Package_References.CacheableInterface_Access;
   function "=" (Left, Right : CacheableInterface_Access) return Boolean renames org.allbinary.logic.util.cache.CacheableInterface_Package_References."=";
   subtype CacheableInterface_Access_Array is org.allbinary.logic.util.cache.CacheableInterface_Package_References.CacheableInterface_Access_Array;
   function "=" (Left, Right : CacheableInterface_Access_Array) return Boolean renames org.allbinary.logic.util.cache.CacheableInterface_Package_References."=";
   subtype CacheableInterface_Access_Array_Access is org.allbinary.logic.util.cache.CacheableInterface_Package_References.CacheableInterface_Access_Array_Access;
   function "=" (Left, Right : CacheableInterface_Access_Array_Access) return Boolean renames org.allbinary.logic.util.cache.CacheableInterface_Package_References."=";
   subtype CacheableInterface_Access_Array_Access_Array is org.allbinary.logic.util.cache.CacheableInterface_Package_References.CacheableInterface_Access_Array_Access_Array;
   function "=" (Left, Right : CacheableInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.logic.util.cache.CacheableInterface_Package_References."=";
   subtype CacheableInterface_Access_Array_Access_Array_Access is org.allbinary.logic.util.cache.CacheableInterface_Package_References.CacheableInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CacheableInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.logic.util.cache.CacheableInterface_Package_References."=";
   procedure Initialize_Fields (This : in out IndexedBasicArrayListCache'Class) is
   begin
      null;
      This.commonStrings := CommonStrings_Package.getInstance;
      This.size := 0;
      This.index := 0;
   end Initialize_Fields;


   --  throws Exception
   function createCache (size : Integer) return IndexedBasicArrayListCache_Access is
      indexedBasicArrayListCache_Var : IndexedBasicArrayListCache_Access;
   begin
        indexedBasicArrayListCache_Var := IndexedBasicArrayListCache_Package.Create;
        indexedBasicArrayListCache_Var.init (size);
        return indexedBasicArrayListCache_Var;
   end createCache;

   procedure Initialize (This : in out IndexedBasicArrayListCache'Class) is
   begin
      BaseBasicArrayListCache_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return IndexedBasicArrayListCache_Access is
      This : constant IndexedBasicArrayListCache_Access := new IndexedBasicArrayListCache;
   begin
      IndexedBasicArrayListCache_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure init (This : in out IndexedBasicArrayListCache; size : Integer) is
      index : Integer;
   begin
        if (This.size) < (size) then
            This.list.ensureCapacity (size);
            for index in reverse This.size .. (size) - (1) loop
                IndexedBasicArrayListCache'Class (This).addDefault;
            end loop;
            This.size := size;
        end if;
   end init;

   function getAt (This : in out IndexedBasicArrayListCache; index : Integer) return Java_Object_Access is
   begin
        return Java_Object_Access (This.list.objectArray (index));
   end getAt;

   --  throws Exception
   procedure addDefault (This : in out IndexedBasicArrayListCache) is
   begin
        null;
   end addDefault;

   --  throws Exception
   procedure addObject (This : in out IndexedBasicArrayListCache; anyType_Param : access Java_Object'Class) is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        This.list.add (anyType);
   end addObject;

   --  throws Exception
   procedure add (This : in out IndexedBasicArrayListCache; cacheableInterface_Param : access CacheableInterface_Package.CacheableInterface'Class) is
      cacheableInterface : constant CacheableInterface_Access := CacheableInterface_Access (cacheableInterface_Param);
   begin
        This.list.add (CacheableInterface_Package.Java_Object_Access_From_CacheableInterface (cacheableInterface));
   end add;

   --  throws Exception
   procedure addArray (This : in out IndexedBasicArrayListCache; cacheableInterfaces : CacheableInterface_Access_Array_Access) is
   begin
        Java_Throw (Java_New_Exception ("Exception", To_Unbounded_String ("No Imple")));
   end addArray;

   procedure clear (This : in out IndexedBasicArrayListCache) is
   begin
        This.index := 0;
   end clear;

   procedure createCache (size : Integer) is
      Java_Result : constant IndexedBasicArrayListCache_Access := createCache (size => size);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createCache;

   procedure getAt (This : in out IndexedBasicArrayListCache; index : Integer) is
      Java_Result : constant Java_Object_Access := IndexedBasicArrayListCache'Class (This).getAt (index => index);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getAt;

   procedure addObject (This : in out IndexedBasicArrayListCache; Value : Unbounded_String) is
   begin
      IndexedBasicArrayListCache'Class (This).addObject (Java_Box (Value));
   end addObject;

end org.allbinary.logic.util.cache.IndexedBasicArrayListCache_Package;


