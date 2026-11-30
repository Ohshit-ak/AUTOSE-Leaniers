import ContractForge
open ContractForge

-- 14.6.1/S1: Users shall be prevented from joining a dedicated shunting group by the EIRENE terminal application unless a valid functional number for the group has been successfully registered to the GSM-R network by their terminal.
-- compiles: True · rejects_bad_example: None · checked: True

structure FunctionalNumber where
  number : String
  registered : Bool
  deriving DecidableEq, Repr

structure ShuntingGroup where
  functionalNumber : String
  members : List String
  terminalId : String
  deriving DecidableEq, Repr

structure Input where
  terminalId : String
  shuntingGroup : ShuntingGroup
  functionalNumber : FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  joined : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber.registered
  post := fun i o => (o.joined = true ↔
    i.functionalNumber.number = i.shuntingGroup.functionalNumber ∧
    i.terminalId = i.shuntingGroup.terminalId)

example : Spec.pre { terminalId := "T1", shuntingGroup := { functionalNumber := "FN1", members := [], terminalId := "T1" },
                     functionalNumber := { number := "FN1", registered := true } } ∧
          Spec.post { terminalId := "T1", shuntingGroup := { functionalNumber := "FN1", members := [], terminalId := "T1" },
                      functionalNumber := { number := "FN1", registered := true } }
                    { joined := true } := by
  unfold Spec; decide
