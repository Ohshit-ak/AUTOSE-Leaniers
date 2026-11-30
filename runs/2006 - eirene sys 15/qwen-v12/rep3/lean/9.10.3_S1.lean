import ContractForge
open ContractForge

-- 9.10.3/S1: Where access to public networks is allowed, this shall be performed by using an Access Code (AC), defined in table 9-13, followed by the international or national number of the called subscriber as defined in [ITU-T 164].
-- compiles: True · rejects_bad_example: True · checked: True

structure AccessCode where
  ac : String
  deriving DecidableEq, Repr

structure Input where
  ac : Option AccessCode
  internationalNumber : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

-- An AccessCode must be one of the predefined codes in the table
def AccessCodes : List String := ["AC1", "AC2", "AC3"]

-- Check if the input AccessCode is valid
def ValidAccessCode (ac : Option AccessCode) : Bool :=
  ac.isSome ∧ (ac.getD { ac := "AC1" }).ac ∈ AccessCodes

def Spec : Contract Input Output where
  pre  := fun i => i.ac.isSome ∨ i.internationalNumber.isEmpty
  post := fun i o => (o.valid = true ↔
    i.ac.isSome ∧ ValidAccessCode i.ac ∧
    i.internationalNumber.toList.all Char.isDigit = true)

example : Spec.pre { ac := some { ac := "AC1" }, internationalNumber := "1234567890" } ∧
          Spec.post { ac := some { ac := "AC1" }, internationalNumber := "1234567890" }
                    { valid := true } := by
  unfold Spec; decide
