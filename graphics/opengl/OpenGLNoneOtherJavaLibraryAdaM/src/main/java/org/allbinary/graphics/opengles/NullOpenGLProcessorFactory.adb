--  Generated Code Do Not Modify


with org.allbinary.graphics.opengles.OpenGLProcessor_Package; use org.allbinary.graphics.opengles.OpenGLProcessor_Package;
with org.allbinary.graphics.opengles.OpenGLProcessor_Package_References;
with org.allbinary.string_Id.CommonStrings_Package;
with javax.microedition.khronos.opengles.GL10_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.graphics.opengles.OpenGLProcessor_Package;
with org.allbinary.graphics.opengles.OpenGLProcessor_Package; pragma Elaborate (org.allbinary.graphics.opengles.OpenGLProcessor_Package);

package body org.allbinary.graphics.opengles.NullOpenGLProcessorFactory_Package is

   subtype OpenGLProcessor_Access is org.allbinary.graphics.opengles.OpenGLProcessor_Package_References.OpenGLProcessor_Access;
   function "=" (Left, Right : OpenGLProcessor_Access) return Boolean renames org.allbinary.graphics.opengles.OpenGLProcessor_Package_References."=";
   subtype OpenGLProcessor_Access_Array is org.allbinary.graphics.opengles.OpenGLProcessor_Package_References.OpenGLProcessor_Access_Array;
   function "=" (Left, Right : OpenGLProcessor_Access_Array) return Boolean renames org.allbinary.graphics.opengles.OpenGLProcessor_Package_References."=";
   subtype OpenGLProcessor_Access_Array_Access is org.allbinary.graphics.opengles.OpenGLProcessor_Package_References.OpenGLProcessor_Access_Array_Access;
   function "=" (Left, Right : OpenGLProcessor_Access_Array_Access) return Boolean renames org.allbinary.graphics.opengles.OpenGLProcessor_Package_References."=";
   subtype OpenGLProcessor_Access_Array_Access_Array is org.allbinary.graphics.opengles.OpenGLProcessor_Package_References.OpenGLProcessor_Access_Array_Access_Array;
   function "=" (Left, Right : OpenGLProcessor_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.opengles.OpenGLProcessor_Package_References."=";
   subtype OpenGLProcessor_Access_Array_Access_Array_Access is org.allbinary.graphics.opengles.OpenGLProcessor_Package_References.OpenGLProcessor_Access_Array_Access_Array_Access;
   function "=" (Left, Right : OpenGLProcessor_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.opengles.OpenGLProcessor_Package_References."=";
   procedure Initialize_Fields (This : in out NullOpenGLProcessorFactory'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out NullOpenGLProcessorFactory'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return NullOpenGLProcessorFactory_Access is
      This : constant NullOpenGLProcessorFactory_Access := new NullOpenGLProcessorFactory;
   begin
      NullOpenGLProcessorFactory_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return OpenGLProcessor_Access is
   begin
        return NullOpenGLProcessorFactory_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.graphics.opengles.NullOpenGLProcessorFactory_Package");
   instance := OpenGLProcessor_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.graphics.opengles.NullOpenGLProcessorFactory_Package", Java_Static_Initializer_Error);

end org.allbinary.graphics.opengles.NullOpenGLProcessorFactory_Package;


