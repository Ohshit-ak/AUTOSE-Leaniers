import ContractForge
open ContractForge

-- 11.2.1.10: 11.2.1.10It shall be possible to call EIRENE users by functional numbers from a wide range of terminals (EIRENE and non-EIRENE). Examples include EIRENE mobiles, controller terminals, railway fixed network telephones and public telephones. (All such calls will be subject to any access restrictions see section 10.3.) (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionalNumber : String
  callerTerminal   : String
  deriving DecidableEq, Repr

structure Output where
  calledUser      : String
  callerTerminal  : String
  accepted        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ "" ∧ i.callerTerminal ≠ ""
  post := fun i o => (o.accepted = true ↔
    (i.callerTerminal = "EIRENE" ∨ i.callerTerminal = "non-EIRENE") ∧
    o.calledUser = "EIRENE" ∨ o.calledUser = "non-EIRENE") ∧
    (o.accepted = false →
      (i.callerTerminal = "EIRENE" ∨ i.callerTerminal = "non-EIRENE") ∧
      o.calledUser = "EIRENE" ∨ o.calledUser = "non-EIRENE")

example : Spec.pre { functionalNumber := "12345", callerTerminal := "EIRENE" } ∧
          Spec.post { functionalNumber := "12345", callerTerminal := "EIRENE" }
                    { calledUser := "EIRENE", callerTerminal := "EIRENE", accepted := true } := by
  unfold Spec; decide
