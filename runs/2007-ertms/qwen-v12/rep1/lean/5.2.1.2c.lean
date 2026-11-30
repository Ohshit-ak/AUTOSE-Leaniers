import ContractForge
open ContractForge

-- 5.2.1.2c: In ETCS with RBC this restriction on performance shall, if possible be transmitted to the RBC.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  equipmentFailure : Bool
  restriction      : String
  deriving DecidableEq, Repr

structure Output where
  transmittedToRBC : Bool
  restriction      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.equipmentFailure = true
  post := fun i o => (o.transmittedToRBC = true ↔
    (i.restriction ≠ "" ∧ i.equipmentFailure = true)) ∧
    o.restriction = i.restriction

example : Spec.pre { equipmentFailure := true, restriction := "speed limit" } ∧
          Spec.post { equipmentFailure := true, restriction := "speed limit" }
                    { transmittedToRBC := true, restriction := "speed limit" } := by
  unfold Spec; decide
