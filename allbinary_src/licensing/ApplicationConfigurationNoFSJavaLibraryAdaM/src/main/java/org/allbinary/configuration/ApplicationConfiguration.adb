--  Generated Code Do Not Modify


with org.allbinary.game.configuration.feature.Feature_Package; use org.allbinary.game.configuration.feature.Feature_Package;
with org.allbinary.game.configuration.feature.Feature_Package_References;
with org.allbinary.game.configuration.feature.Features_Package; use org.allbinary.game.configuration.feature.Features_Package;
with org.allbinary.game.configuration.feature.MainFeatureFactory_Package; use org.allbinary.game.configuration.feature.MainFeatureFactory_Package;
with org.allbinary.logic.NullUtil_Package; use org.allbinary.logic.NullUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package; use org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.logic.communication.log.LogUtil_Package_References;
with org.allbinary.logic.string_Id.StringMaker_Package; use org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.string_Id.CommonStrings_Package; use org.allbinary.string_Id.CommonStrings_Package;
with org.allbinary.game.configuration.feature.Features_Package; pragma Elaborate (org.allbinary.game.configuration.feature.Features_Package);
with org.allbinary.game.configuration.feature.MainFeatureFactory_Package; pragma Elaborate (org.allbinary.game.configuration.feature.MainFeatureFactory_Package);
with org.allbinary.logic.NullUtil_Package; pragma Elaborate (org.allbinary.logic.NullUtil_Package);
with org.allbinary.logic.communication.log.LogUtil_Package; pragma Elaborate (org.allbinary.logic.communication.log.LogUtil_Package);
with org.allbinary.logic.string_Id.StringMaker_Package; pragma Elaborate (org.allbinary.logic.string_Id.StringMaker_Package);
with org.allbinary.string_Id.CommonStrings_Package; pragma Elaborate (org.allbinary.string_Id.CommonStrings_Package);

package body org.allbinary.configuration.ApplicationConfiguration_Package is

   package Features_Package renames Standard.org.allbinary.game.configuration.feature.Features_Package;
   package MainFeatureFactory_Package renames Standard.org.allbinary.game.configuration.feature.MainFeatureFactory_Package;
   package NullUtil_Package renames Standard.org.allbinary.logic.NullUtil_Package;
   package StringMaker_Package renames Standard.org.allbinary.logic.string_Id.StringMaker_Package;
   package CommonStrings_Package renames Standard.org.allbinary.string_Id.CommonStrings_Package;
   subtype Feature_Access is org.allbinary.game.configuration.feature.Feature_Package_References.Feature_Access;
   function "=" (Left, Right : Feature_Access) return Boolean renames org.allbinary.game.configuration.feature.Feature_Package_References."=";
   subtype Feature_Access_Array is org.allbinary.game.configuration.feature.Feature_Package_References.Feature_Access_Array;
   function "=" (Left, Right : Feature_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.Feature_Package_References."=";
   subtype Feature_Access_Array_Access is org.allbinary.game.configuration.feature.Feature_Package_References.Feature_Access_Array_Access;
   function "=" (Left, Right : Feature_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.Feature_Package_References."=";
   subtype Feature_Access_Array_Access_Array is org.allbinary.game.configuration.feature.Feature_Package_References.Feature_Access_Array_Access_Array;
   function "=" (Left, Right : Feature_Access_Array_Access_Array) return Boolean renames org.allbinary.game.configuration.feature.Feature_Package_References."=";
   subtype Feature_Access_Array_Access_Array_Access is org.allbinary.game.configuration.feature.Feature_Package_References.Feature_Access_Array_Access_Array_Access;
   function "=" (Left, Right : Feature_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.configuration.feature.Feature_Package_References."=";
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
   procedure Initialize_Fields (This : in out ApplicationConfiguration'Class) is
   begin
      null;
      This.logUtil := LogUtil_Package.getInstance;
      This.fullscreen := True;
      This.showTitleBar := False;
      This.progressBarView := False;
   end Initialize_Fields;


   function getInstance return ApplicationConfiguration_Access is
   begin
        if (Java_Object_Access (ApplicationConfiguration_Package.instance)) = (Java_Object_Access (NullUtil_Package.getInstance.NULL_OBJECT)) then
            ApplicationConfiguration_Package.instance := Java_Object_Access (ApplicationConfiguration_Package.Create);
        end if;
        return ApplicationConfiguration_Access (ApplicationConfiguration_Package.instance);
   end getInstance;

   procedure Initialize (This : in out ApplicationConfiguration'Class) is
      commonStrings : CommonStrings_Access;
   begin
      Initialize_Fields (This);
        begin
            ApplicationConfiguration'Class (This).read;
        exception
            when Java_Occurrence : others =>
                declare
                    e : Java_Throwable := Java_To_Throwable (Java_Occurrence);
                begin
            commonStrings := CommonStrings_Package.getInstance;
            This.logUtil.put (commonStrings.EXCEPTION_Id, ApplicationConfiguration_Access'(This'Unchecked_Access), commonStrings.CONSTRUCTOR, e);
                end;
        end;
   end Initialize;

   function Create return ApplicationConfiguration_Access is
      This : constant ApplicationConfiguration_Access := new ApplicationConfiguration;
   begin
      ApplicationConfiguration_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure read (This : in out ApplicationConfiguration) is
   begin
        ApplicationConfiguration'Class (This).setFullscreen (True);
        ApplicationConfiguration'Class (This).setProgressBarView (False);
        ApplicationConfiguration'Class (This).setShowTitleBar (False);
        This.logUtil.putF (To_Unbounded_String ("Read Configuration: ") & ApplicationConfiguration'Class (This).toString, ApplicationConfiguration_Access'(This'Unchecked_Access), To_Unbounded_String ("read"));
   end read;

   --  throws Exception
   procedure write (This : in out ApplicationConfiguration) is
   begin
        null;
   end write;

   --  throws Exception
   procedure update (This : in out ApplicationConfiguration; gameFeature_Param : access Feature_Package.Feature'Class) is
      gameFeature : constant Feature_Access := Feature_Access (gameFeature_Param);
      features : Features_Access;
   begin
        if (Java_Object_Access (gameFeature)) = (Java_Object_Access (MainFeatureFactory_Package.getInstance.FULL_SCREEN)) then
            features := Features_Package.getInstance;
            if features.isFeature (gameFeature) then
                if not (ApplicationConfiguration'Class (This).isFullscreen) then
                    ApplicationConfiguration'Class (This).setFullscreen (True);
                    ApplicationConfiguration'Class (This).write;
                end if;
            else
                if ApplicationConfiguration'Class (This).isFullscreen then
                    ApplicationConfiguration'Class (This).setFullscreen (False);
                    ApplicationConfiguration'Class (This).write;
                end if;
            end if;
        end if;
   end update;

   procedure setFullscreen (This : in out ApplicationConfiguration; fullscreen : Boolean) is
   begin
        This.fullscreen := fullscreen;
   end setFullscreen;

   function isFullscreen (This : in out ApplicationConfiguration) return Boolean is
   begin
        return This.fullscreen;
   end isFullscreen;

   procedure setShowTitleBar (This : in out ApplicationConfiguration; showTitleBar : Boolean) is
   begin
        This.showTitleBar := showTitleBar;
   end setShowTitleBar;

   function isShowTitleBar (This : in out ApplicationConfiguration) return Boolean is
   begin
        return This.showTitleBar;
   end isShowTitleBar;

   procedure setProgressBarView (This : in out ApplicationConfiguration; progressBarView : Boolean) is
   begin
        This.progressBarView := progressBarView;
   end setProgressBarView;

   function isProgressBarView (This : in out ApplicationConfiguration) return Boolean is
   begin
        return This.progressBarView;
   end isProgressBarView;

   function toString (This : in out ApplicationConfiguration) return Unbounded_String is
      stringBuffer : StringMaker_Access;
   begin
        stringBuffer := StringMaker_Package.Create;
        stringBuffer.append (To_Unbounded_String ("isFullscreen: "));
        stringBuffer.appendboolean (ApplicationConfiguration'Class (This).isFullscreen);
        stringBuffer.append (To_Unbounded_String (" isProgressBarView: "));
        stringBuffer.appendboolean (ApplicationConfiguration'Class (This).isProgressBarView);
        stringBuffer.append (To_Unbounded_String (" isShowTitleBar: "));
        stringBuffer.appendboolean (ApplicationConfiguration'Class (This).isShowTitleBar);
        return stringBuffer.toString;
   end toString;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.configuration.ApplicationConfiguration_Package");
   instance := NullUtil_Package.getInstance.NULL_OBJECT;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.configuration.ApplicationConfiguration_Package", Java_Static_Initializer_Error);

end org.allbinary.configuration.ApplicationConfiguration_Package;


