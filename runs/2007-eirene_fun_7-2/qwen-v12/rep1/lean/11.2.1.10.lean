import ContractForge
open ContractForge

-- 11.2.1.10: 11.2.1.10It shall be possible to call EIRENE users by functional numbers from a wide range of terminals (EIRENE and non-EIRENE). Examples include EIRENE mobiles, controller terminals, railway fixed network telephones and public telephones. (All such calls will be subject to any access restrictions see section 10.3.) (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionalNumber : String
  terminalType     : String
  deriving DecidableEq, Repr

structure Output where
  callSuccessful : Bool
  accessDenied   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ "" ∧ (i.terminalType = "EIRENE" ∨ i.terminalType = "non-EIRENE")
  post := fun i o => (o.callSuccessful = true ↔
    (i.functionalNumber.toList.all Char.isDigit = true ∧
     (i.terminalType = "EIRENE" ∨ i.terminalType = "non-EIRENE") ∧
     (i.terminalType = "EIRENE" →
       (i.terminalType = "EIRENE" ∨ i.terminalType = "EIRENE mobile" ∨
        i.terminalType = "controller terminal" ∨
        i.terminalType = "railway fixed network telephone" ∨
        i.terminalType = "public telephone")))) ∧
    (o.accessDenied = true ↔
      (i.terminalType = "EIRENE" ∨ i.terminalType = "non-EIRENE") ∧
      (i.terminalType = "EIRENE" →
        (i.terminalType = "EIRENE" ∨ i.terminalType = "EIRENE mobile" ∨
         i.terminalType = "controller terminal" ∨
         i.terminalType = "railway fixed network telephone" ∨
         i.terminalType = "public telephone") →
        false))

example : Spec.pre { functionalNumber := "12345678", terminalType := "EIRENE" } ∧
          Spec.post { functionalNumber := "12345678", terminalType := "EIRENE" }
                    { callSuccessful := true, accessDenied := false } := by
  unfold Spec; decide
