--  Generated Code Do Not Modify


with org.allbinary.image.opengles.OpenGLImageUtilBase_Package; use org.allbinary.image.opengles.OpenGLImageUtilBase_Package;
with org.allbinary.image.opengles.OpenGLImageUtilBase_Package; pragma Elaborate (org.allbinary.image.opengles.OpenGLImageUtilBase_Package);

package body org.platform.graphics.OpenGLImageUtil_Package is

   procedure Initialize_Fields (This : in out OpenGLImageUtil'Class) is
   begin
      null;
   end Initialize_Fields;

   procedure Initialize (This : in out OpenGLImageUtil'Class) is
   begin
      OpenGLImageUtilBase_Package.Initialize (This);
      Initialize_Fields (This);
   end Initialize;

   function Create return OpenGLImageUtil_Access is
      This : constant OpenGLImageUtil_Access := new OpenGLImageUtil;
   begin
      OpenGLImageUtil_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return OpenGLImageUtil_Access is
   begin
        return OpenGLImageUtil_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.platform.graphics.OpenGLImageUtil_Package");
   instance := OpenGLImageUtil_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.platform.graphics.OpenGLImageUtil_Package", Java_Static_Initializer_Error);

end org.platform.graphics.OpenGLImageUtil_Package;


