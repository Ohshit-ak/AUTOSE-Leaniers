import ContractForge
open ContractForge

-- 3.3.2.2/S2: It has to be defined whether a VCD package can have its own validity or if its validity is only based on the contained information.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  validityPeriod : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => (o.valid = true ↔ i.validityPeriod > 0)

example : Spec.pre { validityPeriod := 30 } ∧
          Spec.post { validityPeriod := 30 } { valid := true } := by
  unfold Spec; decide
