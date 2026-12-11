--  Generated Code Do Not Modify


with org.allbinary.TsUtil_Package; use org.allbinary.TsUtil_Package;
with org.allbinary.thread.NullPriorityRunnable_Package; use org.allbinary.thread.NullPriorityRunnable_Package;
with org.allbinary.thread.PriorityRunnable_Package; use org.allbinary.thread.PriorityRunnable_Package;
with org.allbinary.thread.PriorityRunnable_Package_References;
with java.lang.Thread_Package; use java.lang.Thread_Package;
with org.allbinary.thread.NullPriorityRunnable_Package;
with org.allbinary.thread.PriorityRunnable_Package;
with org.allbinary.TsUtil_Package; pragma Elaborate (org.allbinary.TsUtil_Package);
with org.allbinary.thread.NullPriorityRunnable_Package; pragma Elaborate (org.allbinary.thread.NullPriorityRunnable_Package);

package body org.allbinary.thread.ThreadObjectUtil_Package is

   package TsUtil_Package renames Standard.org.allbinary.TsUtil_Package;
   package Thread_Package renames Standard.java.lang.Thread_Package;
   subtype PriorityRunnable_Access is org.allbinary.thread.PriorityRunnable_Package_References.PriorityRunnable_Access;
   function "=" (Left, Right : PriorityRunnable_Access) return Boolean renames org.allbinary.thread.PriorityRunnable_Package_References."=";
   subtype PriorityRunnable_Access_Array is org.allbinary.thread.PriorityRunnable_Package_References.PriorityRunnable_Access_Array;
   function "=" (Left, Right : PriorityRunnable_Access_Array) return Boolean renames org.allbinary.thread.PriorityRunnable_Package_References."=";
   subtype PriorityRunnable_Access_Array_Access is org.allbinary.thread.PriorityRunnable_Package_References.PriorityRunnable_Access_Array_Access;
   function "=" (Left, Right : PriorityRunnable_Access_Array_Access) return Boolean renames org.allbinary.thread.PriorityRunnable_Package_References."=";
   subtype PriorityRunnable_Access_Array_Access_Array is org.allbinary.thread.PriorityRunnable_Package_References.PriorityRunnable_Access_Array_Access_Array;
   function "=" (Left, Right : PriorityRunnable_Access_Array_Access_Array) return Boolean renames org.allbinary.thread.PriorityRunnable_Package_References."=";
   subtype PriorityRunnable_Access_Array_Access_Array_Access is org.allbinary.thread.PriorityRunnable_Package_References.PriorityRunnable_Access_Array_Access_Array_Access;
   function "=" (Left, Right : PriorityRunnable_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.thread.PriorityRunnable_Package_References."=";
   procedure Initialize_Fields (This : in out ThreadObjectUtil'Class) is
   begin
      null;
      This.NULL_PRIORITY_RUNNABLE := PriorityRunnable_Access (NullPriorityRunnable_Package.Create);
   end Initialize_Fields;

   procedure Initialize (This : in out ThreadObjectUtil'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return ThreadObjectUtil_Access is
      This : constant ThreadObjectUtil_Access := new ThreadObjectUtil;
   begin
      ThreadObjectUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return ThreadObjectUtil_Access is
   begin
        return ThreadObjectUtil_Package.instance;
   end getInstance;

   procedure notifyObject (This : in out ThreadObjectUtil; anyType_Param : access Java_Object'Class) is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        anyType.notify;
   end notifyObject;

   --  throws Exception
   procedure waitObject (This : in out ThreadObjectUtil; anyType_Param : access Java_Object'Class) is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        anyType.wait;
   end waitObject;

   --  throws Exception
   procedure waitObjectFor (This : in out ThreadObjectUtil; anyType_Param : access Java_Object'Class; delay_Id : Long_Long_Integer) is
      anyType : constant Java_Object_Access := Java_Object_Access (anyType_Param);
   begin
        TsUtil_Package.getInstance.waitFor (anyType, delay_Id);
   end waitObjectFor;

   procedure processThread (This : in out ThreadObjectUtil; runnable_Param : access Runnable_Package.Runnable'Class) is
      runnable : constant Runnable_Access := Runnable_Access (runnable_Param);
      thread : Thread_Access;
   begin
        thread := Thread_Package.Create (runnable);
        thread.start;
   end processThread;

   procedure notifyObject (This : in out ThreadObjectUtil; Value : Unbounded_String) is
   begin
      ThreadObjectUtil'Class (This).notifyObject (Java_Box (Value));
   end notifyObject;

   procedure waitObject (This : in out ThreadObjectUtil; Value : Unbounded_String) is
   begin
      ThreadObjectUtil'Class (This).waitObject (Java_Box (Value));
   end waitObject;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.thread.ThreadObjectUtil_Package");
   instance := ThreadObjectUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.thread.ThreadObjectUtil_Package", Java_Static_Initializer_Error);

end org.allbinary.thread.ThreadObjectUtil_Package;


