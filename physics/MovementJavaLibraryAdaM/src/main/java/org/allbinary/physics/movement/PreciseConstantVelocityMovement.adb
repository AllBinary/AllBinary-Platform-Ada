--  Generated Code Do Not Modify


with org.allbinary.game.layer.AllBinaryGameLayer_Package; use org.allbinary.game.layer.AllBinaryGameLayer_Package;
with org.allbinary.game.physics.velocity.BasicVelocityProperties_Package; use org.allbinary.game.physics.velocity.BasicVelocityProperties_Package;
with org.allbinary.logic.math.BasicDecimal_Package; use org.allbinary.logic.math.BasicDecimal_Package;
with org.allbinary.logic.math.MathUtil_Package; use org.allbinary.logic.math.MathUtil_Package;
with org.allbinary.logic.math.ScaleFactorFactory_Package; use org.allbinary.logic.math.ScaleFactorFactory_Package;
with org.allbinary.layer.AllBinaryLayer_Package;
with org.allbinary.layer.AllBinaryLayerManager_Package;
with org.allbinary.logic.math.vector.AxisMathVectorUtil_Package;
with org.allbinary.layer.Layer_Package;
with org.allbinary.layer.LayerManager_Package;
with org.allbinary.physics.movement.Movement_Package;
with org.allbinary.physics.movement.MovementInterface_Package;
with org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface_Package;
with org.allbinary.logic.math.MathUtil_Package; pragma Elaborate (org.allbinary.logic.math.MathUtil_Package);
with org.allbinary.logic.math.ScaleFactorFactory_Package; pragma Elaborate (org.allbinary.logic.math.ScaleFactorFactory_Package);
with org.allbinary.physics.movement.BasicConstantVelocityMovement_Package; pragma Elaborate (org.allbinary.physics.movement.BasicConstantVelocityMovement_Package);

package body org.allbinary.physics.movement.PreciseConstantVelocityMovement_Package is

   package MathUtil_Package renames Standard.org.allbinary.logic.math.MathUtil_Package;
   package ScaleFactorFactory_Package renames Standard.org.allbinary.logic.math.ScaleFactorFactory_Package;
   procedure Initialize_Fields (This : in out PreciseConstantVelocityMovement'Class) is
   begin
      null;
      This.accumulatedX := 0;
      This.accumulatedY := 0;
      This.accumulatedZ := 0;
      This.factorValue := ScaleFactorFactory_Package.getInstance.DEFAULT_SCALE_VALUE;
   end Initialize_Fields;


   procedure Initialize (This : in out PreciseConstantVelocityMovement'Class; basicDecimal_Param : access BasicDecimal_Package.BasicDecimal'Class; velocityProperties_Param : access BasicVelocityProperties_Package.BasicVelocityProperties'Class) is
      basicDecimal : constant BasicDecimal_Access := BasicDecimal_Access (basicDecimal_Param);
      velocityProperties : constant BasicVelocityProperties_Access := BasicVelocityProperties_Access (velocityProperties_Param);
   begin
        BasicConstantVelocityMovement_Package.Initialize (This, basicDecimal, velocityProperties);
        Initialize_Fields (This);
   end Initialize;

   function Create (basicDecimal_Param : access BasicDecimal_Package.BasicDecimal'Class; velocityProperties_Param : access BasicVelocityProperties_Package.BasicVelocityProperties'Class) return PreciseConstantVelocityMovement_Access is
      This : constant PreciseConstantVelocityMovement_Access := new PreciseConstantVelocityMovement;
   begin
      PreciseConstantVelocityMovement_Package.Initialize (This.all, basicDecimal_Param, velocityProperties_Param);
      return This;
   end Create;

   procedure init (This : in out PreciseConstantVelocityMovement; speedBasicDecimal_Param : access BasicDecimal_Package.BasicDecimal'Class; angle : Integer; otherAngle : Integer) is
      speedBasicDecimal : constant BasicDecimal_Access := BasicDecimal_Access (speedBasicDecimal_Param);
   begin
        null;
   end init;

   --  throws Exception
   procedure process (This : in out PreciseConstantVelocityMovement; layer_Param : access AllBinaryGameLayer_Package.AllBinaryGameLayer'Class) is
      layer : constant AllBinaryGameLayer_Access := AllBinaryGameLayer_Access (layer_Param);
      mathUtil : MathUtil_Access;
      velocityProperties : BasicVelocityProperties_Access;
   begin
        mathUtil := MathUtil_Package.getInstance;
        velocityProperties := PreciseConstantVelocityMovement'Class (This).getVelocityProperties;
        This.accumulatedX := Integer (((Long_Long_Integer (Long_Long_Integer (This.accumulatedX))) + (velocityProperties.getVelocityXBasicDecimalP.getUnscaled)));
        This.accumulatedY := Integer (((Long_Long_Integer (Long_Long_Integer (This.accumulatedY))) + (velocityProperties.getVelocityYBasicDecimalP.getUnscaled)));
        This.accumulatedZ := Integer (((Long_Long_Integer (Long_Long_Integer (This.accumulatedZ))) + (velocityProperties.getVelocityZBasicDecimalP.getUnscaled)));
        layer.moveDXYZ ((This.accumulatedX) / (This.factorValue), (This.accumulatedY) / (This.factorValue), (This.accumulatedZ) / (This.factorValue));
        if (mathUtil.abs_Id (This.accumulatedX)) > (This.factorValue) then
            This.accumulatedX := 0;
        end if;
        if (mathUtil.abs_Id (This.accumulatedY)) > (This.factorValue) then
            This.accumulatedY := 0;
        end if;
        if (mathUtil.abs_Id (This.accumulatedZ)) > (This.factorValue) then
            This.accumulatedZ := 0;
        end if;
   end process;

end org.allbinary.physics.movement.PreciseConstantVelocityMovement_Package;


