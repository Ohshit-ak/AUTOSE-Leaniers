import ContractForge
open ContractForge

-- 9.10.3/S1: Where access to public networks is allowed, this shall be performed by using an Access Code (AC), defined in table 9-13, followed by the international or national number of the called subscriber as defined in [ITU-T 164].

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := decide (x.ac.isSome ∧ ValidAccessCode x.ac ∧
    x.internationalNumber.toList.all Char.isDigit = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
