import ContractForge
open ContractForge

-- 13.4.2: 13.4.2 The confirmation shall be generated automatically without input from the user. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  emergencyCallId : Nat
  deriving DecidableEq, Repr

structure Output where
  confirmationGenerated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.emergencyCallId ≠ 0
  post := fun i o => o.confirmationGenerated = true ∧
                     (o.confirmationGenerated = true ↔ i.emergencyCallId ≠ 0)

example : Spec.pre { emergencyCallId := 123 } ∧
          Spec.post { emergencyCallId := 123 }
                    { confirmationGenerated := true } := by
  unfold Spec; decide
