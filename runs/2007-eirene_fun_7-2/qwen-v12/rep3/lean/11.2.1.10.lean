import ContractForge
open ContractForge

-- 11.2.1.10: 11.2.1.10It shall be possible to call EIRENE users by functional numbers from a wide range of terminals (EIRENE and non-EIRENE). Examples include EIRENE mobiles, controller terminals, railway fixed network telephones and public telephones. (All such calls will be subject to any access restrictions see section 10.3.) (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  functionalNumber : String
  callerTerminal   : String
  deriving DecidableEq, Repr

structure Output where
  calledUser      : String
  accessRestricted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ "" ∧ i.callerTerminal ≠ ""
  post := fun i o => (o.calledUser ≠ "" ↔
    (i.callerTerminal = "EIRENE" ∨ i.callerTerminal = "non-EIRENE") ∧
    i.functionalNumber.toList.all Char.isDigit = true) ∧
    (o.accessRestricted = true ↔ o.calledUser = "" ∨ section_10_3_restriction i.functionalNumber)

-- IMPL: section_10_3_restriction is a function that checks access restrictions based on the functional number
def section_10_3_restriction (functionalNumber : String) : Bool :=
  -- implementation details for access restrictions
  false

example : Spec.pre { functionalNumber := "12345", callerTerminal := "EIRENE" } ∧
          Spec.post { functionalNumber := "12345", callerTerminal := "EIRENE" }
                    { calledUser := "user123", accessRestricted := false } := by
  unfold Spec; decide
