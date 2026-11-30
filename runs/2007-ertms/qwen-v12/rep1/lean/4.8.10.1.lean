import ContractForge
open ContractForge

-- 4.8.10.1: It shall be possible to send information regarding the inhibition of the following different types of brake: Regenerative brake Eddy current brake Magnetic shoe brake
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  brakeType : String
  deriving DecidableEq, Repr

structure Output where
  brakeInhibited : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeType ∈ ["Regenerative brake", "Eddy current brake", "Magnetic shoe brake"]
  post := fun i o => o.brakeInhibited = true ↔ i.brakeType = "Regenerative brake"

example : Spec.pre { brakeType := "Regenerative brake" } ∧
          Spec.post { brakeType := "Regenerative brake" }
                    { brakeInhibited := true } := by
  unfold Spec; decide
