import ContractForge
open ContractForge

-- 4.8.10.1: It shall be possible to send information regarding the inhibition of the following different types of brake: Regenerative brake Eddy current brake Magnetic shoe brake
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  brakeType : String
  deriving DecidableEq, Repr

structure Output where
  inhibition : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeType ∈ ["Regenerative", "Eddy current", "Magnetic shoe"]
  post := fun i o => o.inhibition = true

example : Spec.pre { brakeType := "Regenerative" } ∧
          Spec.post { brakeType := "Regenerative" } { inhibition := true } := by
  unfold Spec; decide
