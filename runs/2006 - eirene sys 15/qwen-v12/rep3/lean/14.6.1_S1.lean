import ContractForge
open ContractForge

-- 14.6.1/S1: Users shall be prevented from joining a dedicated shunting group by the EIRENE terminal application unless a valid functional number for the group has been successfully registered to the GSM-R network by their terminal.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  functionalNumber : String
  shuntingGroup    : String
  registered       : Bool
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registered
  post := fun i o => o.accepted = true ↔
    (i.registered = true ∧ i.functionalNumber ≠ "" ∧ i.shuntingGroup ≠ "")

example : Spec.pre { functionalNumber := "123456", shuntingGroup := "A1", registered := true } ∧
          Spec.post { functionalNumber := "123456", shuntingGroup := "A1", registered := true }
                    { accepted := true } := by
  unfold Spec; decide
