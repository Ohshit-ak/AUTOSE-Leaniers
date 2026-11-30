import ContractForge
open ContractForge

-- 4.1.3.2d: Permission received shall be indicated to the driver.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  permissionReceived : Bool
  deriving DecidableEq, Repr

structure Output where
  permissionReceived : Bool
  indicatingToDriver : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.permissionReceived
  post := fun i o => o.permissionReceived = i.permissionReceived ∧
                     o.indicatingToDriver = true

example : Spec.pre { permissionReceived := true } ∧
          Spec.post { permissionReceived := true }
                     { permissionReceived := true, indicatingToDriver := true } := by
  unfold Spec; decide
