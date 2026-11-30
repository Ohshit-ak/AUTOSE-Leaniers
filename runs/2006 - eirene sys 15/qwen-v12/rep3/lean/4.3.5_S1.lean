import ContractForge
open ContractForge

-- 4.3.5/S1: If a Railway emergency call set up from an EIRENE radio is unsuccessful, the radio shall automatically re-attempt the call setup until the call setup is successful, a retry timer expires (duration 30 seconds, as specified in the [EIRENE FRS]) or the user abandons the call.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  deriving DecidableEq, Repr

structure Output where
  succeeded : Bool
  abandoned : Bool
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun _ o => (o.succeeded = true ↔
    (o.abandoned = false ∧ o.elapsedMicros ≤ 30000000)) ∨
    (o.succeeded = false ↔
    (o.abandoned = true ∨ o.elapsedMicros > 30000000))

example : Spec.pre { } ∧
          Spec.post { } { succeeded := false, abandoned := true, elapsedMicros := 30000001 } := by
  unfold Spec; decide
