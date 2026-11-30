import ContractForge
open ContractForge

-- 14.6.1/S1: Users shall be prevented from joining a dedicated shunting group by the EIRENE terminal application unless a valid functional number for the group has been successfully registered to the GSM-R network by their terminal.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  terminalId : String
  shuntingGroup : String
  functionalNumber : Option String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber.isSome
  post := fun i o => o.accepted ↔ i.functionalNumber.isSome ∧
                     (i.functionalNumber.getD "") ≠ "" ∧
                     i.shuntingGroup = i.functionalNumber.getD ""

example : Spec.pre { terminalId := "123", shuntingGroup := "A1", functionalNumber := some "1234" } ∧ Spec.post { terminalId := "123", shuntingGroup := "A1", functionalNumber := some "1234" } { accepted := false } := by
  unfold Spec; decide
