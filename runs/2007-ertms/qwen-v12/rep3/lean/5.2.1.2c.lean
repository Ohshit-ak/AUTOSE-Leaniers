import ContractForge
open ContractForge

-- 5.2.1.2c: In ETCS with RBC this restriction on performance shall, if possible be transmitted to the RBC.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  rbcConnection : Bool
  equipmentFailure : Bool
  performanceRestriction : String
  deriving DecidableEq, Repr

structure Output where
  rbcReceived : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.rbcConnection = true ∧ i.equipmentFailure = true
  post := fun i o => (o.rbcReceived = true ↔ i.rbcConnection = true ∧
                      i.equipmentFailure = true ∧ i.performanceRestriction ≠ "") ∧
                     (o.rbcReceived = false → o.rbcReceived = i.rbcConnection)

example : Spec.pre { rbcConnection := true, equipmentFailure := true,
                     performanceRestriction := "speed limit" } ∧
          Spec.post { rbcConnection := true, equipmentFailure := true,
                      performanceRestriction := "speed limit" }
                    { rbcReceived := true } := by
  unfold Spec; decide
