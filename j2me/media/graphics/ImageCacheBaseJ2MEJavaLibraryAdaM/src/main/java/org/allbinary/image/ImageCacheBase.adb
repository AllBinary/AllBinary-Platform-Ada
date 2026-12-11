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


with java.io.InputStream_Package; use java.io.InputStream_Package;
with javax.microedition.lcdui.Image_Package; use javax.microedition.lcdui.Image_Package;
with javax.microedition.lcdui.Image_Package_References;
with javax.microedition.lcdui.NullImage_Package; use javax.microedition.lcdui.NullImage_Package;
with org.allbinary.logic.StdUtil_Package; use org.allbinary.logic.StdUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.string_Id.CommonLabels_Package; use org.allbinary.string_Id.CommonLabels_Package;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with org.allbinary.util.ABHashtable_Package; use org.allbinary.util.ABHashtable_Package;
with org.allbinary.util.ABHashtable_Package_References;
with org.allbinary.util.BasicArrayList_Package; use org.allbinary.util.BasicArrayList_Package;
with org.allbinary.util.BasicArrayList_Package_References;
with org.allbinary.util.BasicArrayListD_Package; use org.allbinary.util.BasicArrayListD_Package;
with org.allbinary.image.ImageFactory_Package; use org.allbinary.image.ImageFactory_Package;
with org.allbinary.image.ImageFactory_Package_References;
with org.allbinary.util.BasicArrayListS_Package;
with org.allbinary.image.ImageFactory_Package;
with javax.microedition.lcdui.NullImage_Package; pragma Elaborate (javax.microedition.lcdui.NullImage_Package);
with org.allbinary.image.ImageFactory_Package; pragma Elaborate (org.allbinary.image.ImageFactory_Package);
with org.allbinary.logic.StdUtil_Package; pragma Elaborate (org.allbinary.logic.StdUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.string_Id.CommonLabels_Package; pragma Elaborate (org.allbinary.string_Id.CommonLabels_Package);
with org.allbinary.string_Id.CommonSeps_Package; pragma Elaborate (org.allbinary.string_Id.CommonSeps_Package);
with org.allbinary.util.BasicArrayListD_Package; pragma Elaborate (org.allbinary.util.BasicArrayListD_Package);

package body org.allbinary.image.ImageCacheBase_Package is

   package NullImage_Package renames Standard.javax.microedition.lcdui.NullImage_Package;
   package StdUtil_Package renames Standard.org.allbinary.logic.StdUtil_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package CommonLabels_Package renames Standard.org.allbinary.string_Id.CommonLabels_Package;
   package CommonSeps_Package renames Standard.org.allbinary.string_Id.CommonSeps_Package;
   package BasicArrayListD_Package renames Standard.org.allbinary.util.BasicArrayListD_Package;
   subtype Image_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access;
   function "=" (Left, Right : Image_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array;
   function "=" (Left, Right : Image_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array;
   function "=" (Left, Right : Image_Access_Array_Access_Array) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
   subtype Image_Access_Array_Access_Array_Access is Standard.javax.microedition.lcdui.Image_Package_References.Image_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Image_Access_Array_Access_Array_Access) return Boolean renames Standard.javax.microedition.lcdui.Image_Package_References."=";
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
   subtype ABHashtable_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access;
   function "=" (Left, Right : ABHashtable_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array;
   function "=" (Left, Right : ABHashtable_Access_Array) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access;
   function "=" (Left, Right : ABHashtable_Access_Array_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access_Array is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access_Array;
   function "=" (Left, Right : ABHashtable_Access_Array_Access_Array) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
   subtype ABHashtable_Access_Array_Access_Array_Access is org.allbinary.util.ABHashtable_Package_References.ABHashtable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ABHashtable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.ABHashtable_Package_References."=";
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
   subtype ImageFactory_Access is org.allbinary.image.ImageFactory_Package_References.ImageFactory_Access;
   function "=" (Left, Right : ImageFactory_Access) return Boolean renames org.allbinary.image.ImageFactory_Package_References."=";
   subtype ImageFactory_Access_Array is org.allbinary.image.ImageFactory_Package_References.ImageFactory_Access_Array;
   function "=" (Left, Right : ImageFactory_Access_Array) return Boolean renames org.allbinary.image.ImageFactory_Package_References."=";
   subtype ImageFactory_Access_Array_Access is org.allbinary.image.ImageFactory_Package_References.ImageFactory_Access_Array_Access;
   function "=" (Left, Right : ImageFactory_Access_Array_Access) return Boolean renames org.allbinary.image.ImageFactory_Package_References."=";
   subtype ImageFactory_Access_Array_Access_Array is org.allbinary.image.ImageFactory_Package_References.ImageFactory_Access_Array_Access_Array;
   function "=" (Left, Right : ImageFactory_Access_Array_Access_Array) return Boolean renames org.allbinary.image.ImageFactory_Package_References."=";
   subtype ImageFactory_Access_Array_Access_Array_Access is org.allbinary.image.ImageFactory_Package_References.ImageFactory_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ImageFactory_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.image.ImageFactory_Package_References."=";
   procedure Initialize_Fields (This : in out ImageCacheBase'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.imageFactory := ImageFactory_Package.getInstance;
      This.hashtable := StdUtil_Package.getInstance.createHashtable;
      This.SIZE := 128;
      This.widths := new Integer_Array'(0 .. (This.SIZE) - 1 => 0);
      This.heights := new Integer_Array'(0 .. (This.SIZE) - 1 => 0);
      This.listOfList := new BasicArrayList_Access_Array'(0 .. (This.SIZE) - 1 => null);
      This.availableListOfList := new BasicArrayList_Access_Array'(0 .. (This.SIZE) - 1 => null);
      This.volume := 0;
      This.nextIndex := 0;
   end Initialize_Fields;


   procedure Initialize (This : in out ImageCacheBase'Class) is
      index : Integer;
   begin
      Initialize_Fields (This);
        for index in reverse 0 .. (This.listOfList'Length) - (1) loop
            This.listOfList (index) := BasicArrayList_Access (BasicArrayListD_Package.Create);
        end loop;
        for index in reverse 0 .. (This.availableListOfList'Length) - (1) loop
            This.availableListOfList (index) := BasicArrayList_Access (BasicArrayListD_Package.Create);
        end loop;
   end Initialize;

   function Create return ImageCacheBase_Access is
      This : constant ImageCacheBase_Access := new ImageCacheBase;
   begin
      ImageCacheBase_Package.Initialize (This.all);
      return This;
   end Create;

   function getImage (This : in out ImageCacheBase; resourceId_Param : access Java_Object'Class) return Image_Access is
      resourceId : constant Java_Object_Access := Java_Object_Access (resourceId_Param);
      imageCanBeNull : Java_Object_Access;
   begin
        imageCanBeNull := This.hashtable.get (resourceId);
        if (imageCanBeNull) = (null) then
            return Image_Access (NullImage_Package.NULL_IMAGE);
        end if;
        return Image_Access (imageCanBeNull);
   end getImage;

   procedure releaseAll (This : in out ImageCacheBase) is
      index : Integer;
   begin
        for index in reverse 0 .. (This.listOfList'Length) - (1) loop
            This.availableListOfList (index).clear;
            This.availableListOfList (index).addAllList (This.listOfList (index));
        end loop;
        This.logUtil.putF (StringMaker_Package.Create.append (To_Unbounded_String ("ImageCache: ")).append (ImageCacheBase'Class (This).toString).toString, ImageCacheBase_Access'(This'Unchecked_Access), To_Unbounded_String ("releaseAll"));
   end releaseAll;

   function getIndexWH (This : in out ImageCacheBase; width : Integer; height : Integer) return Integer is
      foundIndex : Integer;
      size : Integer;
      index : Integer;
   begin
        foundIndex := -(1);
        size := This.widths'Length;
        for index in 0 .. (size) - 1 loop
            if ((This.widths (index)) = (width)) and then ((This.heights (index)) = (height)) then
                foundIndex := index;
                return foundIndex;
            end if;
        end loop;
        return foundIndex;
   end getIndexWH;

   function getFromAvailable (This : in out ImageCacheBase; foundIndex : Integer; width : Integer; height : Integer) return Image_Access is
      list : BasicArrayList_Access;
   begin
        if (foundIndex) /= (-(1)) then
            if (This.availableListOfList (foundIndex).size) > (0) then
                list := This.availableListOfList (foundIndex);
                return Image_Access (list.removeAt ((list.size) - (1)));
            end if;
        end if;
        return Image_Access (NullImage_Package.NULL_IMAGE);
   end getFromAvailable;

   --  throws Exception
   function get (This : in out ImageCacheBase; caller : Unbounded_String; width : Integer; height : Integer) return Image_Access is
   begin
        Java_Throw (Java_New_Exception ("RuntimeException"));
        return null;
   end get;

   --  throws Exception
   function getWithKey (This : in out ImageCacheBase; key_Param : access Java_Object'Class) return Image_Access is
      key : constant Java_Object_Access := Java_Object_Access (key_Param);
   begin
        Java_Throw (Java_New_Exception ("RuntimeException"));
        return null;
   end getWithKey;

   --  throws Exception
   function createImage (This : in out ImageCacheBase; caller : Unbounded_String; width : Integer; height : Integer) return Image_Access is
   begin
        return This.imageFactory.createImage (caller, width, height);
   end createImage;

   --  throws Exception
   function createImageFromInputStream (This : in out ImageCacheBase; key_Param : access Java_Object'Class; inputStream_Param : access InputStream_Package.InputStream'Class) return Image_Access is
      key : constant Java_Object_Access := Java_Object_Access (key_Param);
      inputStream : constant InputStream_Access := InputStream_Access (inputStream_Param);
   begin
        return This.imageFactory.createImageFromInputStream (key, inputStream);
   end createImageFromInputStream;

   function toString (This : in out ImageCacheBase) return Unbounded_String is
      stringBuffer : StringMaker_Access;
      width : Integer;
      height : Integer;
      total : Integer;
      totalAvailable : Integer;
      index : Integer;
   begin
        stringBuffer := StringMaker_Package.Create;
        for index in reverse 0 .. (This.nextIndex) - (1) loop
            width := This.widths (index);
            height := This.heights (index);
            total := This.listOfList (index).size;
            totalAvailable := This.availableListOfList (index).size;
            stringBuffer.append (To_Unbounded_String (" w: "));
            stringBuffer.appendint (width);
            stringBuffer.append (To_Unbounded_String (" h: "));
            stringBuffer.appendint (height);
            stringBuffer.append (CommonSeps_Package.getInstance.SPACE);
            stringBuffer.append (CommonLabels_Package.getInstance.TOTAL_LABEL);
            stringBuffer.appendint (total);
            stringBuffer.append (To_Unbounded_String (" available: "));
            stringBuffer.appendint (totalAvailable);
        end loop;
        return stringBuffer.toString;
   end toString;

   function getHashtableP (This : in out ImageCacheBase) return ABHashtable_Access is
   begin
        return This.hashtable;
   end getHashtableP;

   procedure init (This : in out ImageCacheBase; image_Param : access Image_Package.Image'Class) is
      image : constant Image_Access := Image_Access (image_Param);
   begin
        null;
   end init;

   procedure initProgress (This : in out ImageCacheBase) is
   begin
        null;
   end initProgress;

   procedure getImage (This : in out ImageCacheBase; resourceId_Param : access Java_Object'Class) is
      Java_Result : constant Image_Access := ImageCacheBase'Class (This).getImage (resourceId_Param => resourceId_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getImage;

   procedure getIndexWH (This : in out ImageCacheBase; width : Integer; height : Integer) is
      Java_Result : constant Integer := ImageCacheBase'Class (This).getIndexWH (width => width, height => height);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getIndexWH;

   procedure getFromAvailable (This : in out ImageCacheBase; foundIndex : Integer; width : Integer; height : Integer) is
      Java_Result : constant Image_Access := ImageCacheBase'Class (This).getFromAvailable (foundIndex => foundIndex, width => width, height => height);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getFromAvailable;

   procedure get (This : in out ImageCacheBase; caller : Unbounded_String; width : Integer; height : Integer) is
      Java_Result : constant Image_Access := ImageCacheBase'Class (This).get (caller => caller, width => width, height => height);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end get;

   procedure getWithKey (This : in out ImageCacheBase; key_Param : access Java_Object'Class) is
      Java_Result : constant Image_Access := ImageCacheBase'Class (This).getWithKey (key_Param => key_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getWithKey;

   procedure createImage (This : in out ImageCacheBase; caller : Unbounded_String; width : Integer; height : Integer) is
      Java_Result : constant Image_Access := ImageCacheBase'Class (This).createImage (caller => caller, width => width, height => height);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createImage;

   procedure createImageFromInputStream (This : in out ImageCacheBase; key_Param : access Java_Object'Class; inputStream_Param : access InputStream_Package.InputStream'Class) is
      Java_Result : constant Image_Access := ImageCacheBase'Class (This).createImageFromInputStream (key_Param => key_Param, inputStream_Param => inputStream_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end createImageFromInputStream;

   function getImage (This : in out ImageCacheBase; Value : Unbounded_String) return Image_Access is
   begin
      return ImageCacheBase'Class (This).getImage (Java_Box (Value));
   end getImage;

   procedure getImage (This : in out ImageCacheBase; Value : Unbounded_String) is
      Java_Result : constant Image_Access := ImageCacheBase'Class (This).getImage (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getImage;

   function getWithKey (This : in out ImageCacheBase; Value : Unbounded_String) return Image_Access is
   begin
      return ImageCacheBase'Class (This).getWithKey (Java_Box (Value));
   end getWithKey;

   procedure getWithKey (This : in out ImageCacheBase; Value : Unbounded_String) is
      Java_Result : constant Image_Access := ImageCacheBase'Class (This).getWithKey (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end getWithKey;

end org.allbinary.image.ImageCacheBase_Package;


