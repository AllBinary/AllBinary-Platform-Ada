--  Generated Code Do Not Modify



package body org.bouncycastle.jce.provider.BouncyCastleProvider_Package is

   procedure Initialize_Fields (This : in out BouncyCastleProvider'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out BouncyCastleProvider'Class) is
   begin
        null;
   end Initialize;

   function Create return BouncyCastleProvider_Access is
      This : constant BouncyCastleProvider_Access := new BouncyCastleProvider;
   begin
      BouncyCastleProvider_Package.Initialize (This.all);
      return This;
   end Create;

   procedure setParameter (This : in out BouncyCastleProvider; parameterName : Unbounded_String; parameter_Param : access Java_Object'Class) is
      parameter : constant Java_Object_Access := Java_Object_Access (parameter_Param);
   begin
        null;
   end setParameter;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.bouncycastle.jce.provider.BouncyCastleProvider_Package");
   info := To_Unbounded_String ("BouncyCastle Security Provider v1.41");
   PROVIDER_NAME := To_Unbounded_String ("BC");
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.bouncycastle.jce.provider.BouncyCastleProvider_Package", Java_Static_Initializer_Error);

end org.bouncycastle.jce.provider.BouncyCastleProvider_Package;


