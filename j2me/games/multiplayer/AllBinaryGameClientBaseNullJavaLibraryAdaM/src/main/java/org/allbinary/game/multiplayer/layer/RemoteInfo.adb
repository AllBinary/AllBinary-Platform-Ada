-- 
-- To change this license header, choose License Headers in Project Properties. 
-- To change this template file, choose Tools | Templates 
-- and open the template in the editor.  
--  Generated Code Do Not Modify


with org.allbinary.logic.string_Id.StringUtil_Package; use org.allbinary.logic.string_Id.StringUtil_Package;
with org.allbinary.logic.string_Id.StringUtil_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringUtil_Package);

package body org.allbinary.game.multiplayer.layer.RemoteInfo_Package is

   package StringUtil_Package renames Standard.org.allbinary.logic.string_Id.StringUtil_Package;
   procedure Initialize_Fields (This : in out RemoteInfo'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out RemoteInfo'Class; username : Unbounded_String; actorSessionId : Integer; playerInputId : Integer; id : Integer) is
   begin
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create (username : Unbounded_String; actorSessionId : Integer; playerInputId : Integer; id : Integer) return RemoteInfo_Access is
      This : constant RemoteInfo_Access := new RemoteInfo;
   begin
      RemoteInfo_Package.Initialize (This.all, username, actorSessionId, playerInputId, id);
      return This;
   end Create;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.multiplayer.layer.RemoteInfo_Package");
   
   REMOTE_INFO := RemoteInfo_Package.Create (StringUtil_Package.getInstance.EMPTY_STRING, -(1), -(1), RemoteInfo_Package.NEW_PLAYER_ID);
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.multiplayer.layer.RemoteInfo_Package", Java_Static_Initializer_Error);

end org.allbinary.game.multiplayer.layer.RemoteInfo_Package;


