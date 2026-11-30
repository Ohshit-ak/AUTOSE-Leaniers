import ContractForge
open ContractForge

-- 4.8.10.1: It shall be possible to send information regarding the inhibition of the following different types of brake: Regenerative brake Eddy current brake Magnetic shoe brake
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  brakeType : String
  deriving DecidableEq, Repr

structure Output where
  inhibited : Bool
  message   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeType = "Regenerative brake" ∨
                   i.brakeType = "Eddy current brake" ∨
                   i.brakeType = "Magnetic shoe brake"
  post := fun i o => o.inhibited = true ↔
                      (i.brakeType = "Regenerative brake" ∨
                       i.brakeType = "Eddy current brake" ∨
                       i.brakeType = "Magnetic shoe brake") ∧
                      o.message = "Brake inhibition sent."

example : Spec.pre { brakeType := "Regenerative brake" } ∧
          Spec.post { brakeType := "Regenerative brake" }
                     { inhibited := true, message := "Brake inhibition sent." } := by
  unfold Spec; decide
