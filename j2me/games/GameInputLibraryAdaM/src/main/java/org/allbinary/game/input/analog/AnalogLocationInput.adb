--  Generated Code Do Not Modify


with org.allbinary.graphics.CustomGPoint_Package; use org.allbinary.graphics.CustomGPoint_Package;
with org.allbinary.graphics.CustomGPoint_Package_References;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.graphics.CustomGPoint_Package; pragma Elaborate (org.allbinary.graphics.CustomGPoint_Package);

package body org.allbinary.game.input.analog.AnalogLocationInput_Package is

   subtype CustomGPoint_Access is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access;
   function "=" (Left, Right : CustomGPoint_Access) return Boolean renames org.allbinary.graphics.CustomGPoint_Package_References."=";
   subtype CustomGPoint_Access_Array is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access_Array;
   function "=" (Left, Right : CustomGPoint_Access_Array) return Boolean renames org.allbinary.graphics.CustomGPoint_Package_References."=";
   subtype CustomGPoint_Access_Array_Access is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access_Array_Access;
   function "=" (Left, Right : CustomGPoint_Access_Array_Access) return Boolean renames org.allbinary.graphics.CustomGPoint_Package_References."=";
   subtype CustomGPoint_Access_Array_Access_Array is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access_Array_Access_Array;
   function "=" (Left, Right : CustomGPoint_Access_Array_Access_Array) return Boolean renames org.allbinary.graphics.CustomGPoint_Package_References."=";
   subtype CustomGPoint_Access_Array_Access_Array_Access is org.allbinary.graphics.CustomGPoint_Package_References.CustomGPoint_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CustomGPoint_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.graphics.CustomGPoint_Package_References."=";
   procedure Initialize_Fields (This : in out AnalogLocationInput'Class) is
   begin
      null;
      
      
      This.rz := 0;
      This.rightTrigger := 0;
      This.leftTrigger := 0;
   end Initialize_Fields;


   procedure Initialize (This : in out AnalogLocationInput'Class; playerId : Integer) is
   begin
      Initialize_Fields (This);
        This.playerId := playerId;
        This.customGPoint := CustomGPoint_Package.Create (0, 0, 0);
   end Initialize;

   function Create (playerId : Integer) return AnalogLocationInput_Access is
      This : constant AnalogLocationInput_Access := new AnalogLocationInput;
   begin
      AnalogLocationInput_Package.Initialize (This.all, playerId);
      return This;
   end Create;

   function getPlayerId (This : in out AnalogLocationInput) return Integer is
   begin
        return This.playerId;
   end getPlayerId;

   function getCustomGPoint (This : in out AnalogLocationInput) return CustomGPoint_Access is
   begin
        return This.customGPoint;
   end getCustomGPoint;

   function getRz (This : in out AnalogLocationInput) return Integer is
   begin
        return This.rz;
   end getRz;

   procedure setRz (This : in out AnalogLocationInput; rz : Integer) is
   begin
        This.rz := rz;
   end setRz;

   function getRightTrigger (This : in out AnalogLocationInput) return Integer is
   begin
        return This.rightTrigger;
   end getRightTrigger;

   procedure setRightTrigger (This : in out AnalogLocationInput; rightTrigger : Integer) is
   begin
        This.rightTrigger := rightTrigger;
   end setRightTrigger;

   function getLeftTrigger (This : in out AnalogLocationInput) return Integer is
   begin
        return This.leftTrigger;
   end getLeftTrigger;

   procedure setLeftTrigger (This : in out AnalogLocationInput; leftTrigger : Integer) is
   begin
        This.leftTrigger := leftTrigger;
   end setLeftTrigger;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.input.analog.AnalogLocationInput_Package");
   NULL_ANALOG_LOCATION_INPUT := AnalogLocationInput_Package.Create (-(1));
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.input.analog.AnalogLocationInput_Package", Java_Static_Initializer_Error);

end org.allbinary.game.input.analog.AnalogLocationInput_Package;


