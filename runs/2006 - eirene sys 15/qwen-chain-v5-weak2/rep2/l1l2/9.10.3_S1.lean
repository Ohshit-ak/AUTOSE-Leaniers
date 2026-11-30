import ContractForge
open ContractForge

-- 9.10.3/S1: Where access to public networks is allowed, this shall be performed by using an Access Code (AC), defined in table 9-13, followed by the international or national number of the called subscriber as defined in [ITU-T 164].

-- L0 spec

structure Input where
  ac : String
  number : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ac.length = 4 ∧ i.ac.toList.all Char.isDigit = true
  post := fun i o => o.valid = true ↔
    (i.ac = "1234" ∧ i.number.toList.all Char.isDigit = true) ∨
    (i.ac = "5678" ∧ i.number.toList.all Char.isDigit = true) ∨
    (i.ac = "911" ∧ i.number.toList.all Char.isDigit = true)

example : Spec.pre { ac := "1234", number := "1234567890" } ∧
          Spec.post { ac := "1234", number := "1234567890" }
                    { valid := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := decide ((x.ac = "1234" ∧ x.number.toList.all Char.isDigit = true) ∨
    (x.ac = "5678" ∧ x.number.toList.all Char.isDigit = true) ∨
    (x.ac = "911" ∧ x.number.toList.all Char.isDigit = true)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
