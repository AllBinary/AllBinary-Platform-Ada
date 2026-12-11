--  Generated Code Do Not Modify


with jsinterop.annotations.JsType_Package; use jsinterop.annotations.JsType_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.string_Id.CommonLabels_Package; use org.allbinary.string_Id.CommonLabels_Package;
with org.allbinary.string_Id.CommonSeps_Package; use org.allbinary.string_Id.CommonSeps_Package;
with jsinterop.annotations.JsMethod_Package; use jsinterop.annotations.JsMethod_Package;
with jsinterop.annotations.JsConstructor_Package; use jsinterop.annotations.JsConstructor_Package;
with jsinterop.annotations.JsProperty_Package; use jsinterop.annotations.JsProperty_Package;
with org.allbinary.util.ArrayUtil_Package; use org.allbinary.util.ArrayUtil_Package;
with org.allbinary.util.ArrayUtil_Package_References;
with org.allbinary.util.BasicArrayListS_Package; use org.allbinary.util.BasicArrayListS_Package;
with org.allbinary.util.ArrayUtil_Package;
with org.allbinary.util.BasicArrayListS_Package;
with org.allbinary.logic.math.MathUtil_Package;
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.string_Id.CommonLabels_Package; pragma Elaborate (org.allbinary.string_Id.CommonLabels_Package);
with org.allbinary.string_Id.CommonSeps_Package; pragma Elaborate (org.allbinary.string_Id.CommonSeps_Package);
with org.allbinary.util.ArrayUtil_Package; pragma Elaborate (org.allbinary.util.ArrayUtil_Package);

package body org.allbinary.util.BasicArrayList_Package is

   pragma Suppress (Elaboration_Check);

   package JsType_Package renames Standard.jsinterop.annotations.JsType_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package CommonLabels_Package renames Standard.org.allbinary.string_Id.CommonLabels_Package;
   package CommonSeps_Package renames Standard.org.allbinary.string_Id.CommonSeps_Package;
   package JsMethod_Package renames Standard.jsinterop.annotations.JsMethod_Package;
   package JsConstructor_Package renames Standard.jsinterop.annotations.JsConstructor_Package;
   package JsProperty_Package renames Standard.jsinterop.annotations.JsProperty_Package;
   subtype ArrayUtil_Access is org.allbinary.util.ArrayUtil_Package_References.ArrayUtil_Access;
   function "=" (Left, Right : ArrayUtil_Access) return Boolean renames org.allbinary.util.ArrayUtil_Package_References."=";
   subtype ArrayUtil_Access_Array is org.allbinary.util.ArrayUtil_Package_References.ArrayUtil_Access_Array;
   function "=" (Left, Right : ArrayUtil_Access_Array) return Boolean renames org.allbinary.util.ArrayUtil_Package_References."=";
   subtype ArrayUtil_Access_Array_Access is org.allbinary.util.ArrayUtil_Package_References.ArrayUtil_Access_Array_Access;
   function "=" (Left, Right : ArrayUtil_Access_Array_Access) return Boolean renames org.allbinary.util.ArrayUtil_Package_References."=";
   subtype ArrayUtil_Access_Array_Access_Array is org.allbinary.util.ArrayUtil_Package_References.ArrayUtil_Access_Array_Access_Array;
   function "=" (Left, Right : ArrayUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.util.ArrayUtil_Package_References."=";
   subtype ArrayUtil_Access_Array_Access_Array_Access is org.allbinary.util.ArrayUtil_Package_References.ArrayUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : ArrayUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.ArrayUtil_Package_References."=";
   procedure Initialize_Fields (This : in out BasicArrayList'Class) is
   begin
      null;
      This.arrayUtil := ArrayUtil_Package.getInstance;
      
      This.currentIndex := 0;
   end Initialize_Fields;


   procedure Initialize (This : in out BasicArrayList'Class; objectArray : Java_Object_Access_Array_Access) is
   begin
      Initialize_Fields (This);
        This.objectArray := objectArray;
   end Initialize;

   function Create (objectArray : Java_Object_Access_Array_Access) return BasicArrayList_Access is
      This : constant BasicArrayList_Access := new BasicArrayList;
   begin
      BasicArrayList_Package.Initialize (This.all, objectArray);
      return This;
   end Create;

   procedure addAt (This : in out BasicArrayList; index : Integer; element_Param : access Java_Object'Class) is
      element : constant Java_Object_Access := Java_Object_Access (element_Param);
      stringBuffer : StringMaker_Access;
   begin
        if ((index) > (This.currentIndex)) or else ((index) < (0)) then
            stringBuffer := StringMaker_Package.Create;
            stringBuffer.append (CommonLabels_Package.getInstance.INDEX_LABEL);
            stringBuffer.appendint (index);
            stringBuffer.append (BasicArrayList_Package.SIZE_Field);
            stringBuffer.appendint (This.currentIndex);
            Java_Throw (Java_New_Exception ("IndexOutOfBoundsException", stringBuffer.toString));
        end if;
        BasicArrayList'Class (This).ensureCapacity ((This.currentIndex) + (1));
        Java_Array_Copy (This.objectArray, index, This.objectArray, (index) + (1), (This.currentIndex) - (index));
        This.objectArray (index) := Java_Object_Access (element);
        This.currentIndex := This.currentIndex + 1;
   end addAt;

   function add (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) return Boolean is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        BasicArrayList'Class (This).ensureCapacity ((This.currentIndex) + (1));
        This.objectArray (Java_Post_Increment (This.currentIndex)) := Java_Object_Access (anyType);
        return True;
   end add;

   function removeAt (This : in out BasicArrayList; index : Integer) return Java_Object_Access is
      stringBuffer : StringMaker_Access;
      oldValue : Java_Object_Access;
      numMoved : Integer;
   begin
        if (index) >= (This.currentIndex) then
            stringBuffer := StringMaker_Package.Create;
            stringBuffer.append (CommonLabels_Package.getInstance.INDEX_LABEL);
            stringBuffer.appendint (index);
            stringBuffer.append (BasicArrayList_Package.SIZE_Field);
            stringBuffer.appendint (This.currentIndex);
            Java_Throw (Java_New_Exception ("IndexOutOfBoundsException", stringBuffer.toString));
        end if;
        oldValue := This.objectArray (index);
        numMoved := ((This.currentIndex) - (index)) - (1);
        if (numMoved) > (0) then
            Java_Array_Copy (This.objectArray, (index) + (1), This.objectArray, index, numMoved);
        end if;
        This.objectArray (Java_Pre_Decrement (This.currentIndex)) := null;
        return oldValue;
   end removeAt;

   function remove (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) return Boolean is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
      numMoved : Integer;
      index : Integer;
   begin
        if (anyType) = (null) then
            for index in 0 .. (This.currentIndex) - 1 loop
                if (This.objectArray (index)) = (null) then
                    numMoved := ((This.currentIndex) - (index)) - (1);
                    if (numMoved) > (0) then
                        Java_Array_Copy (This.objectArray, (index) + (1), This.objectArray, index, numMoved);
                    end if;
                    This.objectArray (Java_Pre_Decrement (This.currentIndex)) := null;
                    return True;
                end if;
            end loop;
        else
            for index in 0 .. (This.currentIndex) - 1 loop
                if ((anyType) = (This.objectArray (index))) or else (anyType.equals (This.objectArray (index))) then
                    numMoved := ((This.currentIndex) - (index)) - (1);
                    if (numMoved) > (0) then
                        Java_Array_Copy (This.objectArray, (index) + (1), This.objectArray, index, numMoved);
                    end if;
                    This.objectArray (Java_Pre_Decrement (This.currentIndex)) := null;
                    return True;
                end if;
            end loop;
        end if;
        return False;
   end remove;

   function removeAll2 (This : in out BasicArrayList; list_Param : access BasicArrayList_Package.BasicArrayList'Class) return Boolean is
      list : constant BasicArrayList_Access := BasicArrayList_Access (list_Param);
      result : Boolean;
      size_Local : Integer;
      index : Integer;
   begin
        result := True;
        size_Local := list.size;
        for index in 0 .. (size_Local) - 1 loop
            if BasicArrayList'Class (This).remove (list.get (index)) then
                null;
            else
                result := False;
            end if;
        end loop;
        return result;
   end removeAll2;

   function addAll2 (This : in out BasicArrayList; list_Param : access BasicArrayList_Package.BasicArrayList'Class) return Boolean is
      list : constant BasicArrayList_Access := BasicArrayList_Access (list_Param);
      listSize : Integer;
      index : Integer;
   begin
        BasicArrayList'Class (This).ensureCapacity ((This.currentIndex) + (list.currentIndex));
        listSize := list.currentIndex;
        for index in 0 .. (listSize) - 1 loop
            This.objectArray (Java_Post_Increment (This.currentIndex)) := Java_Object_Access (list.objectArray (index));
        end loop;
        return True;
   end addAll2;

   function addAllList (This : in out BasicArrayList; list_Param : access BasicArrayList_Package.BasicArrayList'Class) return Boolean is
      list : constant BasicArrayList_Access := BasicArrayList_Access (list_Param);
      newObjectArray : Java_Object_Access_Array_Access;
   begin
        newObjectArray := list.toArray;
        return BasicArrayList'Class (This).addAll (newObjectArray);
   end addAllList;

   function addAll (This : in out BasicArrayList; newObjectArray : Java_Object_Access_Array_Access) return Boolean is
      numSize : Integer;
   begin
        numSize := newObjectArray'Length;
        BasicArrayList'Class (This).ensureCapacity ((This.currentIndex) + (numSize));
        Java_Array_Copy (newObjectArray, 0, This.objectArray, This.currentIndex, numSize);
        This.currentIndex := (This.currentIndex) + (numSize);
        return (numSize) /= (0);
   end addAll;

   procedure ensureCapacity (This : in out BasicArrayList; minSize : Integer) is
      oldCapacity : Integer;
      newCapacity : Integer;
   begin
        oldCapacity := This.objectArray'Length;
        if (minSize) > (oldCapacity) then
            newCapacity := ((Java_Shift_Right_Arithmetic (((oldCapacity) * (3)), 1))) + (1);
            if (newCapacity) < (minSize) then
                newCapacity := minSize;
            end if;
            This.objectArray := This.arrayUtil.copyOf (This.objectArray, newCapacity);
        end if;
   end ensureCapacity;

   procedure trimToSize (This : in out BasicArrayList) is
      oldCapacity : Integer;
   begin
        oldCapacity := This.objectArray'Length;
        if (This.currentIndex) < (oldCapacity) then
            This.objectArray := This.arrayUtil.copyOf (This.objectArray, This.currentIndex);
        end if;
   end trimToSize;

   function indexOf (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) return Integer is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
      i : Integer;
   begin
        if (anyType) = (null) then
            for i in 0 .. (This.currentIndex) - 1 loop
                if (This.objectArray (i)) = (null) then
                    return i;
                end if;
            end loop;
        else
            for i in 0 .. (This.currentIndex) - 1 loop
                if anyType.equals (This.objectArray (i)) then
                    return i;
                end if;
            end loop;
        end if;
        return -(1);
   end indexOf;

   function lastIndexOf (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) return Integer is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
      i : Integer;
   begin
        if (anyType) = (null) then
            for i in reverse 0 .. (This.currentIndex) - (1) loop
                if (This.objectArray (i)) = (null) then
                    return i;
                end if;
            end loop;
        else
            for i in reverse 0 .. (This.currentIndex) - (1) loop
                if anyType.equals (This.objectArray (i)) then
                    return i;
                end if;
            end loop;
        end if;
        return -(1);
   end lastIndexOf;

   function get (This : in out BasicArrayList; index : Integer) return Java_Object_Access is
      stringBuffer : StringMaker_Access;
   begin
        if (index) >= (This.currentIndex) then
            stringBuffer := StringMaker_Package.Create;
            stringBuffer.append (CommonLabels_Package.getInstance.INDEX_LABEL);
            stringBuffer.appendint (index);
            stringBuffer.append (BasicArrayList_Package.SIZE_Field);
            stringBuffer.appendint (This.currentIndex);
            Java_Throw (Java_New_Exception ("IndexOutOfBoundsException", stringBuffer.toString));
        end if;
        return This.objectArray (index);
   end get;

   function set (This : in out BasicArrayList; index : Integer; element_Param : access Java_Object'Class) return Java_Object_Access is
      element : constant Java_Object_Access := Java_Object_Access (element_Param);
      stringBuffer : StringMaker_Access;
      oldValue : Java_Object_Access;
   begin
        if (index) >= (This.currentIndex) then
            stringBuffer := StringMaker_Package.Create;
            stringBuffer.append (CommonLabels_Package.getInstance.INDEX_LABEL);
            stringBuffer.appendint (index);
            stringBuffer.append (BasicArrayList_Package.SIZE_Field);
            stringBuffer.appendint (This.currentIndex);
            Java_Throw (Java_New_Exception ("IndexOutOfBoundsException", stringBuffer.toString));
        end if;
        oldValue := This.objectArray (index);
        This.objectArray (index) := Java_Object_Access (element);
        return oldValue;
   end set;

   procedure clear (This : in out BasicArrayList) is
      i : Integer;
   begin
        for i in 0 .. (This.currentIndex) - 1 loop
            This.objectArray (i) := null;
        end loop;
        This.currentIndex := 0;
   end clear;

   function size (This : in out BasicArrayList) return Integer is
   begin
        return This.currentIndex;
   end size;

   function isEmpty (This : in out BasicArrayList) return Boolean is
   begin
        return (This.currentIndex) = (0);
   end isEmpty;

   function contains (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) return Boolean is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        return (BasicArrayList'Class (This).indexOf (anyType)) >= (0);
   end contains;

   function toArray (This : in out BasicArrayList) return Java_Object_Access_Array_Access is
   begin
        return This.arrayUtil.copyOf (This.objectArray, This.currentIndex);
   end toArray;

   function toArrayType (This : in out BasicArrayList; objectArray : Java_Object_Access_Array_Access) return Java_Object_Access_Array_Access is
   begin
        if (objectArray'Length) < (This.currentIndex) then
            return This.arrayUtil.copyOfType (This.objectArray, This.currentIndex, Ada.Tags.No_Tag);
        end if;
        Java_Array_Copy (This.objectArray, 0, objectArray, 0, This.currentIndex);
        if (objectArray'Length) > (This.currentIndex) then
            objectArray (This.currentIndex) := null;
        end if;
        return objectArray;
   end toArrayType;

   function clone (This : in out BasicArrayList) return Java_Object_Access is
      size_Local : Integer;
      list : BasicArrayList_Access;
      anyType : Java_Object_Access;
      index : Integer;
   begin
        size_Local := BasicArrayList'Class (This).size;
        list := BasicArrayList_Access (BasicArrayListS_Package.Create (size_Local));
        anyType := null;
        for index in 0 .. (size_Local) - 1 loop
            anyType := This.objectArray (index);
            list.add (anyType);
        end loop;
        return Java_Object_Access (list);
   end clone;

   function toString (This : in out BasicArrayList) return Unbounded_String is
      COMMA_SEP : Unbounded_String;
      stringBuffer : StringMaker_Access;
      index : Integer;
   begin
        COMMA_SEP := CommonSeps_Package.getInstance.COMMA_SEP;
        stringBuffer := StringMaker_Package.Create;
        for index in 0 .. (This.currentIndex) - 1 loop
            stringBuffer.append (This.objectArray (index).toString);
            stringBuffer.append (COMMA_SEP);
        end loop;
        return stringBuffer.toString;
   end toString;

   procedure add (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).add (anyType_Param => anyType_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end add;

   procedure removeAt (This : in out BasicArrayList; index : Integer) is
      Java_Result : constant Java_Object_Access := BasicArrayList'Class (This).removeAt (index => index);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end removeAt;

   procedure remove (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).remove (anyType_Param => anyType_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end remove;

   procedure removeAll2 (This : in out BasicArrayList; list_Param : access BasicArrayList_Package.BasicArrayList'Class) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).removeAll2 (list_Param => list_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end removeAll2;

   procedure addAll2 (This : in out BasicArrayList; list_Param : access BasicArrayList_Package.BasicArrayList'Class) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).addAll2 (list_Param => list_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end addAll2;

   procedure addAllList (This : in out BasicArrayList; list_Param : access BasicArrayList_Package.BasicArrayList'Class) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).addAllList (list_Param => list_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end addAllList;

   procedure addAll (This : in out BasicArrayList; newObjectArray : Java_Object_Access_Array_Access) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).addAll (newObjectArray => newObjectArray);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end addAll;

   procedure indexOf (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) is
      Java_Result : constant Integer := BasicArrayList'Class (This).indexOf (anyType_Param => anyType_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end indexOf;

   procedure lastIndexOf (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) is
      Java_Result : constant Integer := BasicArrayList'Class (This).lastIndexOf (anyType_Param => anyType_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end lastIndexOf;

   procedure get (This : in out BasicArrayList; index : Integer) is
      Java_Result : constant Java_Object_Access := BasicArrayList'Class (This).get (index => index);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end get;

   procedure set (This : in out BasicArrayList; index : Integer; element_Param : access Java_Object'Class) is
      Java_Result : constant Java_Object_Access := BasicArrayList'Class (This).set (index => index, element_Param => element_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end set;

   procedure contains (This : in out BasicArrayList; anyType_Param : access Java_Object'Class) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).contains (anyType_Param => anyType_Param);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end contains;

   procedure toArrayType (This : in out BasicArrayList; objectArray : Java_Object_Access_Array_Access) is
      Java_Result : constant Java_Object_Access_Array_Access := BasicArrayList'Class (This).toArrayType (objectArray => objectArray);
      pragma Unreferenced (Java_Result);
   begin
      null;
   end toArrayType;

   function add (This : in out BasicArrayList; Value : Unbounded_String) return Boolean is
   begin
      return BasicArrayList'Class (This).add (Java_Box (Value));
   end add;

   procedure add (This : in out BasicArrayList; Value : Unbounded_String) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).add (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end add;

   function remove (This : in out BasicArrayList; Value : Unbounded_String) return Boolean is
   begin
      return BasicArrayList'Class (This).remove (Java_Box (Value));
   end remove;

   procedure remove (This : in out BasicArrayList; Value : Unbounded_String) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).remove (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end remove;

   function indexOf (This : in out BasicArrayList; Value : Unbounded_String) return Integer is
   begin
      return BasicArrayList'Class (This).indexOf (Java_Box (Value));
   end indexOf;

   procedure indexOf (This : in out BasicArrayList; Value : Unbounded_String) is
      Java_Result : constant Integer := BasicArrayList'Class (This).indexOf (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end indexOf;

   function lastIndexOf (This : in out BasicArrayList; Value : Unbounded_String) return Integer is
   begin
      return BasicArrayList'Class (This).lastIndexOf (Java_Box (Value));
   end lastIndexOf;

   procedure lastIndexOf (This : in out BasicArrayList; Value : Unbounded_String) is
      Java_Result : constant Integer := BasicArrayList'Class (This).lastIndexOf (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end lastIndexOf;

   function contains (This : in out BasicArrayList; Value : Unbounded_String) return Boolean is
   begin
      return BasicArrayList'Class (This).contains (Java_Box (Value));
   end contains;

   procedure contains (This : in out BasicArrayList; Value : Unbounded_String) is
      Java_Result : constant Boolean := BasicArrayList'Class (This).contains (Java_Box (Value));
      pragma Unreferenced (Java_Result);
   begin
      null;
   end contains;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.util.BasicArrayList_Package");
   SIZE_Field := To_Unbounded_String (", Size: ");
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.util.BasicArrayList_Package", Java_Static_Initializer_Error);

end org.allbinary.util.BasicArrayList_Package;


