import ContractForge
open ContractForge

-- 2.7.1/S6: The initial implementation of the automatic sequencer will operate in a "pass through"mode where all commands are accepted and transmitted with minimal checking and delay.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  command : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.accepted = true ∧
                     (o.transmitted = true ↔ i.command ≠ "")

example : Spec.pre { command := "start" } ∧
          Spec.post { command := "start" }
                    { accepted := true, transmitted := true } := by
  unfold Spec; decide

example : Spec.pre { command := "" } ∧
          Spec.post { command := "" }
                    { accepted := true, transmitted := false } := by
  unfold Spec; decide
