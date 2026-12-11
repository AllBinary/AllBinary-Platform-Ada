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


with org.allbinary.graphics.PointFactory_Package; use org.allbinary.graphics.PointFactory_Package;
with org.allbinary.layer.AllBinaryLayer_Package; use org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.util.BasicArrayListUtil_Package; use org.allbinary.util.BasicArrayListUtil_Package;
with org.allbinary.logic.util.event.AllBinaryEventObject_Package;
with org.allbinary.util.BasicArrayList_Package;
with org.allbinary.graphics.GPoint_Package;
with javax.microedition.lcdui.Graphics_Package;
with org.allbinary.game.identification.Group_Package;
with org.allbinary.game.identification.GroupInterfaceCompositeInterface_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerInterface_Package;
with org.allbinary.logic.communication.log.LogUtil_Package;
with org.allbinary.layer.NamedInterface_Package;
with org.allbinary.graphics.paint.PaintableInterface_Package;
with org.allbinary.layer.PositionInterface_Package;
with org.allbinary.graphics.Rectangle_Package;
with org.allbinary.graphics.RelativeRelationship_Package;
with org.allbinary.logic.string_Id.StringMaker_Package;
with org.allbinary.view.ViewPositionBase_Package;
with org.allbinary.view.event.ViewPositionEvent_Package;
with org.allbinary.graphics.PointFactory_Package; pragma Elaborate (org.allbinary.graphics.PointFactory_Package);
with org.allbinary.layer.relationship.RelativeLayerRelationship_Package; pragma Elaborate (org.allbinary.layer.relationship.RelativeLayerRelationship_Package);
with org.allbinary.util.BasicArrayListUtil_Package; pragma Elaborate (org.allbinary.util.BasicArrayListUtil_Package);

package body org.allbinary.layer.relationship.MiddleRelativeLayerRelationship_Package is

   package PointFactory_Package renames Standard.org.allbinary.graphics.PointFactory_Package;
   package BasicArrayListUtil_Package renames Standard.org.allbinary.util.BasicArrayListUtil_Package;
   procedure Initialize_Fields (This : in out MiddleRelativeLayerRelationship'Class) is
   begin
      null;
   end Initialize_Fields;


   procedure Initialize (This : in out MiddleRelativeLayerRelationship'Class; layer_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class) is
      layer : constant AllBinaryLayer_Access := AllBinaryLayer_Access (layer_Param);
   begin
        RelativeLayerRelationship_Package.Initialize (This, layer, PointFactory_Package.getInstance.createXY (layer.getHalfWidth, layer.getHalfHeight), BasicArrayListUtil_Package.getInstance.getImmutableInstance);
   end Initialize;

   function Create (layer_Param : access AllBinaryLayer_Package.AllBinaryLayer'Class) return MiddleRelativeLayerRelationship_Access is
      This : constant MiddleRelativeLayerRelationship_Access := new MiddleRelativeLayerRelationship;
   begin
      MiddleRelativeLayerRelationship_Package.Initialize (This.all, layer_Param);
      return This;
   end Create;

end org.allbinary.layer.relationship.MiddleRelativeLayerRelationship_Package;


