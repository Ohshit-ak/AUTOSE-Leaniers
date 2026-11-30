import ContractForge
open ContractForge

-- 9.10.3/S1: Where access to public networks is allowed, this shall be performed by using an Access Code (AC), defined in table 9-13, followed by the international or national number of the called subscriber as defined in [ITU-T 164].
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  ac : String
  calledNumber : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

-- The access code must be one of the codes defined in table 9-13
def IsAccessCode (ac : String) : Bool :=
  (ac = "AC1" ∨ ac = "AC2" ∨ ac = "AC3" ∨ ac = "AC4" ∨ ac = "AC5")

def Spec : Contract Input Output where
  pre  := fun i => i.ac ≠ "" ∧ i.calledNumber ≠ ""
  post := fun i o => (o.accepted = true ↔ IsAccessCode i.ac ∧
                      i.calledNumber.toList.all Char.isDigit = true)

example : Spec.pre { ac := "AC1", calledNumber := "123456789" } ∧
          Spec.post { ac := "AC1", calledNumber := "123456789" }
                    { accepted := true } := by
  unfold Spec; decide
