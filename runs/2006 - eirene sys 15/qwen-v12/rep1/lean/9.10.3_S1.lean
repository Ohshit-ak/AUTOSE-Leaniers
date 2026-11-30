import ContractForge
open ContractForge

-- 9.10.3/S1: Where access to public networks is allowed, this shall be performed by using an Access Code (AC), defined in table 9-13, followed by the international or national number of the called subscriber as defined in [ITU-T 164].
-- compiles: True · rejects_bad_example: False · checked: False

structure AccessCode where
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  accessCode : Option AccessCode
  internationalNumber : String
  nationalNumber : String
  deriving DecidableEq, Repr

structure Output where
  isValid : Bool
  internationalNumber : String
  nationalNumber : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.accessCode.isSome
  post := fun i o =>
    o.isValid = true ↔
      (i.accessCode.getD { value := 1 }).value = 1 ∧
      (i.internationalNumber.toList.all Char.isDigit = true ∨
       i.nationalNumber.toList.all Char.isDigit = true)

example : Spec.pre { accessCode := some { value := 1 }, internationalNumber := "1234567890", nationalNumber := "1234567890" } ∧
          Spec.post { accessCode := some { value := 1 }, internationalNumber := "1234567890", nationalNumber := "1234567890" }
                    { isValid := true, internationalNumber := "1234567890", nationalNumber := "1234567890" } := by
  unfold Spec; decide
