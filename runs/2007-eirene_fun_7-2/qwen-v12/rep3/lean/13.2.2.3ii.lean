import ContractForge
open ContractForge

-- 13.2.2.3ii: 13.2.2.3ii After the 30 second period, if the connection was unsuccessful, the system shall provide another audible and visual indication that it was unable to connect the call. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  indicationProvided : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.indicationProvided = true ↔
    o.elapsedMicros ≤ 30000000

example : Spec.pre {} ∧
          Spec.post {} { indicationProvided := true, elapsedMicros := 29999999 } := by
  unfold Spec; decide
