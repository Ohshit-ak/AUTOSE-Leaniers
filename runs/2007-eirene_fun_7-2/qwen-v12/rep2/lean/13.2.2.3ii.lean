import ContractForge
open ContractForge

-- 13.2.2.3ii: 13.2.2.3ii After the 30 second period, if the connection was unsuccessful, the system shall provide another audible and visual indication that it was unable to connect the call. (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  visualIndication : Bool
  audibleIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => o.elapsedMicros ≤ 30000000 ∧
                     o.visualIndication = true ∧
                     o.audibleIndication = true

example : Spec.pre {} ∧ Spec.post {} { elapsedMicros := 29000000,
                                        visualIndication := true,
                                        audibleIndication := true } := by
  unfold Spec; decide
