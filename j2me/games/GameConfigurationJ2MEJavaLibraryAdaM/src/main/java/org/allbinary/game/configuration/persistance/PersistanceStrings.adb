-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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



package body org.allbinary.game.configuration.persistance.PersistanceStrings_Package is

   procedure Initialize_Fields (This : in out PersistanceStrings'Class) is
   begin
      null;
      This.SAVING := To_Unbounded_String ("Saving: ");
      This.NUMBER_OF_RECORDS := To_Unbounded_String ("Number of records: ");
      This.LOADING_ID := To_Unbounded_String ("Loading data with id: ");
      This.LOAD_ALL := To_Unbounded_String ("loadAll");
      This.DELETING_WITH_ID := To_Unbounded_String ("Deleting data with id: ");
      This.CLOSING_RECORDSTORE := To_Unbounded_String ("Closing RecordStore");
      This.NOT_SAVING := To_Unbounded_String ("Not Saving: ");
      This.ERROR_LOADING := To_Unbounded_String ("Error Loading gameActionInput: ");
      This.ERROR_LOADING_ID := To_Unbounded_String ("Error Loading id: ");
      This.ID := To_Unbounded_String (" id: ");
      This.GAME_ACTION_INPUT := To_Unbounded_String (" GameActionInput: ");
   end Initialize_Fields;

   procedure Initialize (This : in out PersistanceStrings'Class) is
   begin
      Initialize_Fields (This);
   end Initialize;

   function Create return PersistanceStrings_Access is
      This : constant PersistanceStrings_Access := new PersistanceStrings;
   begin
      PersistanceStrings_Package.Initialize (This.all);
      return This;
   end Create;


   function getInstance return PersistanceStrings_Access is
   begin
        return PersistanceStrings_Package.instance;
   end getInstance;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.game.configuration.persistance.PersistanceStrings_Package");
   instance := PersistanceStrings_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.game.configuration.persistance.PersistanceStrings_Package", Java_Static_Initializer_Error);

end org.allbinary.game.configuration.persistance.PersistanceStrings_Package;


