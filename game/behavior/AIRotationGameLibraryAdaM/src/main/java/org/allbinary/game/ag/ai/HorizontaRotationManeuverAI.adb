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


with javax.microedition.lcdui.Canvas_Package; use javax.microedition.lcdui.Canvas_Package;
with org.allbinary.ai.ArtificialIntelligence_Package; use org.allbinary.ai.ArtificialIntelligence_Package;
with org.allbinary.ai.ArtificialIntelligenceTransitionInterface_Package; use org.allbinary.ai.ArtificialIntelligenceTransitionInterface_Package;
with org.allbinary.animation.IndexedAnimation_Package; use org.allbinary.animation.IndexedAnimation_Package;
with org.allbinary.animation.IndexedAnimation_Package_References;
with org.allbinary.animation.RotationAnimationInterface_Package; use org.allbinary.animation.RotationAnimationInterface_Package;
with org.allbinary.animation.RotationAnimationInterfaceCompositeInterface_Package; use org.allbinary.animation.RotationAnimationInterfaceCompositeInterface_Package;
with org.allbinary.game.ai.BasicAI_Package; use org.allbinary.game.ai.BasicAI_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
with org.allbinary.game.physics.velocity.BasicVelocityProperties_Package; use org.allbinary.game.physics.velocity.BasicVelocityProperties_Package;
with org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References;
with org.allbinary.game.physics.velocity.VelocityInterface_Package; use org.allbinary.game.physics.velocity.VelocityInterface_Package;
with org.allbinary.game.physics.velocity.VelocityInterface_Package_References;
with org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface_Package; use org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface_Package;
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package; use org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.math.AngleIncrementInfo_Package; use org.allbinary.math.AngleIncrementInfo_Package;
with org.allbinary.util.CircularIndexUtil_Package; use org.allbinary.util.CircularIndexUtil_Package;
with org.allbinary.util.CircularIndexUtil_Package_References;
with org.allbinary.math.Angle_Package;
with org.allbinary.math.AngleInfo_Package;
with org.allbinary.animation.Animation_Package;
with org.allbinary.direction.Direction_Package;
with javax.microedition.lcdui.Displayable_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.animation.RotationAnimation_Package;
with javax.microedition.lcdui.Canvas_Package; pragma Elaborate (javax.microedition.lcdui.Canvas_Package);
with org.allbinary.ai.ArtificialIntelligence_Package; pragma Elaborate (org.allbinary.ai.ArtificialIntelligence_Package);
with org.allbinary.game.ai.BasicAI_Package; pragma Elaborate (org.allbinary.game.ai.BasicAI_Package);
with org.allbinary.graphics.displayable.DisplayInfoSingleton_Package; pragma Elaborate (org.allbinary.graphics.displayable.DisplayInfoSingleton_Package);
with org.allbinary.util.CircularIndexUtil_Package; pragma Elaborate (org.allbinary.util.CircularIndexUtil_Package);

package body org.allbinary.game.ag.ai.HorizontaRotationManeuverAI_Package is

   package Canvas_Package renames Standard.javax.microedition.lcdui.Canvas_Package;
   package ArtificialIntelligence_Package renames Standard.org.allbinary.ai.ArtificialIntelligence_Package;
   package RotationAnimationInterface_Package renames Standard.org.allbinary.animation.RotationAnimationInterface_Package;
   package RotationAnimationInterfaceCompositeInterface_Package renames Standard.org.allbinary.animation.RotationAnimationInterfaceCompositeInterface_Package;
   package VelocityInterfaceCompositeInterface_Package renames Standard.org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface_Package;
   package DisplayInfoSingleton_Package renames Standard.org.allbinary.graphics.displayable.DisplayInfoSingleton_Package;
   package AngleIncrementInfo_Package renames Standard.org.allbinary.math.AngleIncrementInfo_Package;
   subtype IndexedAnimation_Access is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access;
   function "=" (Left, Right : IndexedAnimation_Access) return Boolean renames org.allbinary.animation.IndexedAnimation_Package_References."=";
   subtype IndexedAnimation_Access_Array is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access_Array;
   function "=" (Left, Right : IndexedAnimation_Access_Array) return Boolean renames org.allbinary.animation.IndexedAnimation_Package_References."=";
   subtype IndexedAnimation_Access_Array_Access is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access_Array_Access;
   function "=" (Left, Right : IndexedAnimation_Access_Array_Access) return Boolean renames org.allbinary.animation.IndexedAnimation_Package_References."=";
   subtype IndexedAnimation_Access_Array_Access_Array is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access_Array_Access_Array;
   function "=" (Left, Right : IndexedAnimation_Access_Array_Access_Array) return Boolean renames org.allbinary.animation.IndexedAnimation_Package_References."=";
   subtype IndexedAnimation_Access_Array_Access_Array_Access is org.allbinary.animation.IndexedAnimation_Package_References.IndexedAnimation_Access_Array_Access_Array_Access;
   function "=" (Left, Right : IndexedAnimation_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.animation.IndexedAnimation_Package_References."=";
   subtype BasicVelocityProperties_Access is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access;
   function "=" (Left, Right : BasicVelocityProperties_Access) return Boolean renames org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References."=";
   subtype BasicVelocityProperties_Access_Array is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access_Array;
   function "=" (Left, Right : BasicVelocityProperties_Access_Array) return Boolean renames org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References."=";
   subtype BasicVelocityProperties_Access_Array_Access is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access_Array_Access;
   function "=" (Left, Right : BasicVelocityProperties_Access_Array_Access) return Boolean renames org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References."=";
   subtype BasicVelocityProperties_Access_Array_Access_Array is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access_Array_Access_Array;
   function "=" (Left, Right : BasicVelocityProperties_Access_Array_Access_Array) return Boolean renames org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References."=";
   subtype BasicVelocityProperties_Access_Array_Access_Array_Access is org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References.BasicVelocityProperties_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BasicVelocityProperties_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.physics.velocity.BasicVelocityProperties_Package_References."=";
   subtype VelocityInterface_Access is org.allbinary.game.physics.velocity.VelocityInterface_Package_References.VelocityInterface_Access;
   function "=" (Left, Right : VelocityInterface_Access) return Boolean renames org.allbinary.game.physics.velocity.VelocityInterface_Package_References."=";
   subtype VelocityInterface_Access_Array is org.allbinary.game.physics.velocity.VelocityInterface_Package_References.VelocityInterface_Access_Array;
   function "=" (Left, Right : VelocityInterface_Access_Array) return Boolean renames org.allbinary.game.physics.velocity.VelocityInterface_Package_References."=";
   subtype VelocityInterface_Access_Array_Access is org.allbinary.game.physics.velocity.VelocityInterface_Package_References.VelocityInterface_Access_Array_Access;
   function "=" (Left, Right : VelocityInterface_Access_Array_Access) return Boolean renames org.allbinary.game.physics.velocity.VelocityInterface_Package_References."=";
   subtype VelocityInterface_Access_Array_Access_Array is org.allbinary.game.physics.velocity.VelocityInterface_Package_References.VelocityInterface_Access_Array_Access_Array;
   function "=" (Left, Right : VelocityInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.game.physics.velocity.VelocityInterface_Package_References."=";
   subtype VelocityInterface_Access_Array_Access_Array_Access is org.allbinary.game.physics.velocity.VelocityInterface_Package_References.VelocityInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : VelocityInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.game.physics.velocity.VelocityInterface_Package_References."=";
   subtype CircularIndexUtil_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access;
   function "=" (Left, Right : CircularIndexUtil_Access) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype CircularIndexUtil_Access_Array is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array;
   function "=" (Left, Right : CircularIndexUtil_Access_Array) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype CircularIndexUtil_Access_Array_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access;
   function "=" (Left, Right : CircularIndexUtil_Access_Array_Access) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype CircularIndexUtil_Access_Array_Access_Array is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access_Array;
   function "=" (Left, Right : CircularIndexUtil_Access_Array_Access_Array) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   subtype CircularIndexUtil_Access_Array_Access_Array_Access is org.allbinary.util.CircularIndexUtil_Package_References.CircularIndexUtil_Access_Array_Access_Array_Access;
   function "=" (Left, Right : CircularIndexUtil_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.util.CircularIndexUtil_Package_References."=";
   procedure Initialize_Fields (This : in out HorizontaRotationManeuverAI'Class) is
   begin
      null;
      This.circularIndexUtil := CircularIndexUtil_Package.createInstanceAt (10, Integer'Last);
      This.currentSpeedDivisor := 5;
      
      
      
   end Initialize_Fields;


   procedure Initialize (This : in out HorizontaRotationManeuverAI'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) is
      ownerLayerInterface : constant AllBinaryLayer_Access := AllBinaryLayer_Access (ownerLayerInterface_Param);
      gameInput : constant GameInput_Access := GameInput_Access (gameInput_Param);
      rotationAnimationInterfaceCompositeInterface : RotationAnimationInterfaceCompositeInterface_Access;
      velocityInterfaceCompositeInterface : VelocityInterfaceCompositeInterface_Access;
      rotationAnimationInterface : RotationAnimationInterface_Access;
      angleIncrementInfo : AngleIncrementInfo_Access;
   begin
        BasicAI_Package.Initialize (This, ownerLayerInterface, gameInput);
        Initialize_Fields (This);
        rotationAnimationInterfaceCompositeInterface := RotationAnimationInterfaceCompositeInterface_Access (HorizontaRotationManeuverAI'Class (This).getOwnerLayerInterface);
        This.rotationAnimationInterface := IndexedAnimation_Access (rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface);
        velocityInterfaceCompositeInterface := VelocityInterfaceCompositeInterface_Access (HorizontaRotationManeuverAI'Class (This).getOwnerLayerInterface);
        This.baseVelocityInterface := velocityInterfaceCompositeInterface.getVelocityProperties;
        This.velocityInterface := VelocityInterface_Access (This.baseVelocityInterface);
        rotationAnimationInterface := RotationAnimationInterface_Access (This.rotationAnimationInterface);
        angleIncrementInfo := rotationAnimationInterface.getAngleInfoP.getAngleIncrementInfo;
        rotationAnimationInterfaceCompositeInterface.setFrame (Integer (angleIncrementInfo.RIGHT_FRAME));
   end Initialize;

   function Create (ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class) return HorizontaRotationManeuverAI_Access is
      This : constant HorizontaRotationManeuverAI_Access := new HorizontaRotationManeuverAI;
   begin
      HorizontaRotationManeuverAI_Package.Initialize (This.all, ownerLayerInterface_Param, gameInput_Param);
      return This;
   end Create;

   procedure transition (This : in out HorizontaRotationManeuverAI) is
      rotationAnimationInterface : RotationAnimationInterface_Access;
      angleIncrementInfo : AngleIncrementInfo_Access;
      rotationAnimationInterfaceCompositeInterface : RotationAnimationInterfaceCompositeInterface_Access;
      allbinaryLayer : AllBinaryLayer_Access;
   begin
        rotationAnimationInterface := RotationAnimationInterface_Access (This.rotationAnimationInterface);
        angleIncrementInfo := rotationAnimationInterface.getAngleInfoP.getAngleIncrementInfo;
        rotationAnimationInterfaceCompositeInterface := RotationAnimationInterfaceCompositeInterface_Access (HorizontaRotationManeuverAI'Class (This).getOwnerLayerInterface);
        rotationAnimationInterfaceCompositeInterface.setFrame (Integer (angleIncrementInfo.RIGHT_FRAME));
        allbinaryLayer := HorizontaRotationManeuverAI'Class (This).getOwnerLayerInterface;
        allbinaryLayer.setPosition (allbinaryLayer.getXP, 1, allbinaryLayer.getZP);
   end transition;

   --  throws Exception
   procedure processAI (This : in out HorizontaRotationManeuverAI; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class) is
      allBinaryLayerManager : constant AllBinaryLayerManager_Access := AllBinaryLayerManager_Access (allBinaryLayerManager_Param);
      rotationAnimationInterface : RotationAnimationInterface_Access;
      angleIncrementInfo : AngleIncrementInfo_Access;
      frame : Integer;
      ownerLayerInterface : AllBinaryLayer_Access;
      displayInfo : DisplayInfoSingleton_Access;
      index : Integer;
   begin
        rotationAnimationInterface := (RotationAnimationInterface_Access (This.rotationAnimationInterface));
        angleIncrementInfo := rotationAnimationInterface.getAngleInfoP.getAngleIncrementInfo;
        frame := This.rotationAnimationInterface.getFrame;
        ownerLayerInterface := HorizontaRotationManeuverAI'Class (This).getOwnerLayerInterface;
        if (((ownerLayerInterface.getXP) - (ownerLayerInterface.getWidth)) <= (0)) and then ((frame) = (Integer (angleIncrementInfo.LEFT_FRAME))) then
            HorizontaRotationManeuverAI'Class (This).reverse_Id;
            HorizontaRotationManeuverAI'Class (This).drop;
        end if;
        displayInfo := DisplayInfoSingleton_Package.getInstance;
        if (((ownerLayerInterface.getX2) + (ownerLayerInterface.getWidth)) > (displayInfo.getLastWidth)) and then ((frame) = (Integer (angleIncrementInfo.RIGHT_FRAME))) then
            HorizontaRotationManeuverAI'Class (This).reverse_Id;
            HorizontaRotationManeuverAI'Class (This).accelerate;
            HorizontaRotationManeuverAI'Class (This).drop;
        end if;
        index := This.circularIndexUtil.getIndex;
        if (((index) rem (This.currentSpeedDivisor)) = (0)) and then (((index) rem (2)) = (0)) then
            BasicAI_Package.BasicAI (This).processKeyAI (Canvas_Package.UP);
            This.velocityInterface.limitMaxXYVelocity ((This.velocityInterface.getMaxForwardVelocity) / (This.currentSpeedDivisor));
        end if;
        declare Java_Result renames This.circularIndexUtil.next; pragma Unreferenced (Java_Result); begin null; end;
        if (frame) = (Integer (angleIncrementInfo.LEFT_FRAME)) then
            BasicAI_Package.BasicAI (This).processKeyAI (Canvas_Package.KEY_NUM0);
        elsif (frame) = (Integer (angleIncrementInfo.RIGHT_FRAME)) then
            BasicAI_Package.BasicAI (This).processKeyAI (Canvas_Package.KEY_POUND);
        end if;
   end processAI;

   procedure reverse_Id (This : in out HorizontaRotationManeuverAI) is
      rotationAnimationInterface : RotationAnimationInterface_Access;
      angleIncrementInfo : AngleIncrementInfo_Access;
      frame : Integer;
      rotationAnimationInterfaceCompositeInterface : RotationAnimationInterfaceCompositeInterface_Access;
   begin
        rotationAnimationInterface := RotationAnimationInterface_Access (This.rotationAnimationInterface);
        angleIncrementInfo := rotationAnimationInterface.getAngleInfoP.getAngleIncrementInfo;
        frame := This.rotationAnimationInterface.getFrame;
        if (frame) = (Integer (angleIncrementInfo.LEFT_FRAME)) then
            rotationAnimationInterfaceCompositeInterface := RotationAnimationInterfaceCompositeInterface_Access (HorizontaRotationManeuverAI'Class (This).getOwnerLayerInterface);
            rotationAnimationInterfaceCompositeInterface.setFrame (Integer (angleIncrementInfo.RIGHT_FRAME));
            This.baseVelocityInterface.zero;
        elsif (frame) = (Integer (angleIncrementInfo.RIGHT_FRAME)) then
            rotationAnimationInterfaceCompositeInterface := RotationAnimationInterfaceCompositeInterface_Access (HorizontaRotationManeuverAI'Class (This).getOwnerLayerInterface);
            rotationAnimationInterfaceCompositeInterface.setFrame (Integer (angleIncrementInfo.LEFT_FRAME));
            This.baseVelocityInterface.zero;
        end if;
   end reverse_Id;

   procedure accelerate (This : in out HorizontaRotationManeuverAI) is
   begin
        if (This.currentSpeedDivisor) > (1) then
            This.currentSpeedDivisor := This.currentSpeedDivisor - 1;
        end if;
   end accelerate;

   procedure drop (This : in out HorizontaRotationManeuverAI) is
      displayInfo : DisplayInfoSingleton_Access;
      ownerLayerInterface : AllBinaryLayer_Access;
      y : Integer;
   begin
        displayInfo := DisplayInfoSingleton_Package.getInstance;
        ownerLayerInterface := HorizontaRotationManeuverAI'Class (This).getOwnerLayerInterface;
        y := ownerLayerInterface.getYP;
        if ((ownerLayerInterface.getY2) + (ownerLayerInterface.getHeight)) > (displayInfo.getLastHeight) then
            y := 0;
        else
            y := (y) + ((ownerLayerInterface.getHeight) + (1));
        end if;
        ownerLayerInterface.setPosition (ownerLayerInterface.getXP, y, ownerLayerInterface.getZP);
   end drop;

   function getId (This : in out HorizontaRotationManeuverAI) return Integer is
   begin
        return ArtificialIntelligence_Package.AI_ID;
   end getId;

end org.allbinary.game.ag.ai.HorizontaRotationManeuverAI_Package;


