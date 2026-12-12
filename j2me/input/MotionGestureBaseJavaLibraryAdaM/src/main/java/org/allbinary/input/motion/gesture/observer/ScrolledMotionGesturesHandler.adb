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


with org.allbinary.logic.util.event.AllBinaryEventObject_Package; use org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.logic.util.event.EventListenerInterface_Package; use org.allbinary.logic.util.event.EventListenerInterface_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package; use org.allbinary.logic.util.event.handler.BasicEventHandler_Package;
with org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener_Package; use org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener_Package;
with org.allbinary.input.motion.gesture.observer.MotionGestureEvent_Package; use org.allbinary.input.motion.gesture.observer.MotionGestureEvent_Package;
with org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.string_Id.CommonLabels_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.game.input.Input_Package;
with org.allbinary.input.motion.gesture.observer.MotionGestureEvent_Package;
with org.allbinary.input.motion.gesture.MotionGestureInput_Package;
with org.allbinary.logic.util.event.handler.BasicEventHandler_Package; pragma Elaborate (org.allbinary.logic.util.event.handler.BasicEventHandler_Package);

package body org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler_Package is

   procedure Initialize_Fields (This : in out ScrolledMotionGesturesHandler'Class) is
   begin
      null;
   end Initialize_Fields;


   function getInstance return ScrolledMotionGesturesHandler_Access is
   begin
        return ScrolledMotionGesturesHandler_Package.SINGLETON;
   end getInstance;

   procedure Initialize (This : in out ScrolledMotionGesturesHandler'Class) is
   begin
      BasicEventHandler_Package.Initialize (This);
      Initialize_Fields (This);
        null;
   end Initialize;

   function Create return ScrolledMotionGesturesHandler_Access is
      This : constant ScrolledMotionGesturesHandler_Access := new ScrolledMotionGesturesHandler;
   begin
      ScrolledMotionGesturesHandler_Package.Initialize (This.all);
      return This;
   end Create;

   --  throws Exception
   procedure process (This : in out ScrolledMotionGesturesHandler; eventObject_Param : access AllBinaryEventObject_Package.AllBinaryEventObject'Class; eventListenerInterface_Param : access EventListenerInterface_Package.EventListenerInterface'Class) is
      eventObject : constant AllBinaryEventObject_Access := AllBinaryEventObject_Access (eventObject_Param);
      eventListenerInterface : constant EventListenerInterface_Access := EventListenerInterface_Access (eventListenerInterface_Param);
      baseMotionGestureEventListener : BaseMotionGestureEventListener_Access;
   begin
        baseMotionGestureEventListener := BaseMotionGestureEventListener_Access (eventListenerInterface);
        baseMotionGestureEventListener.onScrolledMotionGestureEvent (MotionGestureEvent_Access (eventObject));
   end process;

begin
   AllBinary_Java.Java_Static_Initializer_Run ("org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler_Package");
   SINGLETON := ScrolledMotionGesturesHandler_Package.Create;
exception
   when Java_Static_Initializer_Error : others =>
      AllBinary_Java.Java_Static_Initializer_Failed ("org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler_Package", Java_Static_Initializer_Error);

end org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler_Package;


