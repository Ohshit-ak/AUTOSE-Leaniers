import ContractForge
open ContractForge

-- 5.2.2v: 5.2.2v The use of Push-To-Talk for all types of communications is acceptable if needed for ergonomic reasons or to avoid the noise of the cab being transmitted to the other party. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  content : String
  deriving DecidableEq, Repr

structure Input where
  content : String
  isErgonomic : Bool
  isNoiseAvoidance : Bool
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.content ≠ ""
  post := fun i o => (o.accepted = true ↔
    (i.isErgonomic = true ∨ i.isNoiseAvoidance = true))

example : Spec.pre { content := "Test call", isErgonomic := true, isNoiseAvoidance := false } ∧
          Spec.post { content := "Test call", isErgonomic := true, isNoiseAvoidance := false }
                    { accepted := true } := by
  unfold Spec; decide
