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


with javax.microedition.lcdui.Graphics_Package; use javax.microedition.lcdui.Graphics_Package;
with org.allbinary.bounds.BoundsVisitorInterface_Package; use org.allbinary.bounds.BoundsVisitorInterface_Package;
with org.allbinary.bounds.BoundsVisitorInterface_Package_References;
with org.allbinary.bounds.LayerBounds_Package; use org.allbinary.bounds.LayerBounds_Package;
with org.allbinary.bounds.LayerBounds_Package_References;
with org.allbinary.game.ai.BasicAI_Package; use org.allbinary.game.ai.BasicAI_Package;
with org.allbinary.game.input.GameInput_Package; use org.allbinary.game.input.GameInput_Package;
with org.allbinary.graphics.Rectangle_Package; use org.allbinary.graphics.Rectangle_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package; use org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.ai.ArtificialIntelligence_Package;
with org.allbinary.graphics.GPoint_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.game.ai.BasicAI_Package; pragma Elaborate (org.allbinary.game.ai.BasicAI_Package);

package body org.allbinary.game.ag.ai.BoundBounceAI_Package is

   package Rectangle_Package renames Standard.org.allbinary.graphics.Rectangle_Package;
   subtype BoundsVisitorInterface_Access is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access;
   function "=" (Left, Right : BoundsVisitorInterface_Access) return Boolean renames org.allbinary.bounds.BoundsVisitorInterface_Package_References."=";
   subtype BoundsVisitorInterface_Access_Array is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access_Array;
   function "=" (Left, Right : BoundsVisitorInterface_Access_Array) return Boolean renames org.allbinary.bounds.BoundsVisitorInterface_Package_References."=";
   subtype BoundsVisitorInterface_Access_Array_Access is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access_Array_Access;
   function "=" (Left, Right : BoundsVisitorInterface_Access_Array_Access) return Boolean renames org.allbinary.bounds.BoundsVisitorInterface_Package_References."=";
   subtype BoundsVisitorInterface_Access_Array_Access_Array is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access_Array_Access_Array;
   function "=" (Left, Right : BoundsVisitorInterface_Access_Array_Access_Array) return Boolean renames org.allbinary.bounds.BoundsVisitorInterface_Package_References."=";
   subtype BoundsVisitorInterface_Access_Array_Access_Array_Access is org.allbinary.bounds.BoundsVisitorInterface_Package_References.BoundsVisitorInterface_Access_Array_Access_Array_Access;
   function "=" (Left, Right : BoundsVisitorInterface_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.bounds.BoundsVisitorInterface_Package_References."=";
   subtype LayerBounds_Access is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access;
   function "=" (Left, Right : LayerBounds_Access) return Boolean renames org.allbinary.bounds.LayerBounds_Package_References."=";
   subtype LayerBounds_Access_Array is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access_Array;
   function "=" (Left, Right : LayerBounds_Access_Array) return Boolean renames org.allbinary.bounds.LayerBounds_Package_References."=";
   subtype LayerBounds_Access_Array_Access is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access_Array_Access;
   function "=" (Left, Right : LayerBounds_Access_Array_Access) return Boolean renames org.allbinary.bounds.LayerBounds_Package_References."=";
   subtype LayerBounds_Access_Array_Access_Array is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access_Array_Access_Array;
   function "=" (Left, Right : LayerBounds_Access_Array_Access_Array) return Boolean renames org.allbinary.bounds.LayerBounds_Package_References."=";
   subtype LayerBounds_Access_Array_Access_Array_Access is org.allbinary.bounds.LayerBounds_Package_References.LayerBounds_Access_Array_Access_Array_Access;
   function "=" (Left, Right : LayerBounds_Access_Array_Access_Array_Access) return Boolean renames org.allbinary.bounds.LayerBounds_Package_References."=";
   procedure Initialize_Fields (This : in out BoundBounceAI'Class) is
   begin
      null;
      This.currentRelativeAngle := 0;
      
      
   end Initialize_Fields;


   procedure Initialize (This : in out BoundBounceAI'Class; ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class; layerBounds_Param : access LayerBounds_Package.LayerBounds'Class; boundsVisitorInterface_Param : access BoundsVisitorInterface_Package.BoundsVisitorInterface'Class) is
      ownerLayerInterface : constant AllBinaryLayer_Access := AllBinaryLayer_Access (ownerLayerInterface_Param);
      gameInput : constant GameInput_Access := GameInput_Access (gameInput_Param);
      layerBounds : constant LayerBounds_Access := LayerBounds_Access (layerBounds_Param);
      boundsVisitorInterface : constant BoundsVisitorInterface_Access := BoundsVisitorInterface_Access (boundsVisitorInterface_Param);
   begin
        BasicAI_Package.Initialize (This, ownerLayerInterface, gameInput);
        Initialize_Fields (This);
        This.layerBounds := layerBounds;
        This.boundsVisitorInterface := boundsVisitorInterface;
   end Initialize;

   function Create (ownerLayerInterface_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class; gameInput_Param : access GameInput_Package.GameInput'Class; layerBounds_Param : access LayerBounds_Package.LayerBounds'Class; boundsVisitorInterface_Param : access BoundsVisitorInterface_Package.BoundsVisitorInterface'Class) return BoundBounceAI_Access is
      This : constant BoundBounceAI_Access := new BoundBounceAI;
   begin
      BoundBounceAI_Package.Initialize (This.all, ownerLayerInterface_Param, gameInput_Param, layerBounds_Param, boundsVisitorInterface_Param);
      return This;
   end Create;

   procedure paint (This : in out BoundBounceAI; graphics_Param : access Graphics_Package.Graphics'Class) is
      graphics : constant Graphics_Access := Graphics_Access (graphics_Param);
      rectange : Rectangle_Access;
   begin
        rectange := This.layerBounds.getRectangleP;
        graphics.drawRect (rectange.getPoint.getX, rectange.getPoint.getY, rectange.getWidth, rectange.getHeight);
   end paint;

   --  throws Exception
   procedure processAI (This : in out BoundBounceAI; allBinaryLayerManager_Param : access AllBinaryLayerManager_Package.AllBinaryLayerManager'Class) is
      allBinaryLayerManager : constant AllBinaryLayerManager_Access := AllBinaryLayerManager_Access (allBinaryLayerManager_Param);
   begin
        This.layerBounds.visit (This.boundsVisitorInterface);
   end processAI;

end org.allbinary.game.ag.ai.BoundBounceAI_Package;


