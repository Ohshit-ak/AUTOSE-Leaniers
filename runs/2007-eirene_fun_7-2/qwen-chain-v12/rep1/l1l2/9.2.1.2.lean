import ContractForge
open ContractForge

-- 9.2.1.2: 9.2.1.2 Each mobile shall be identified by a unique telephone number. (M)

-- L0 spec

structure Input where
  telephoneNumber : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (1 ≤ i.telephoneNumber.length ∧ i.telephoneNumber.length ≤ 15 ∧
     i.telephoneNumber.toList.all Char.isDigit = true)

example : Spec.pre { telephoneNumber := "123456789012345" } ∧
          Spec.post { telephoneNumber := "123456789012345" }
                    { valid := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := decide ((1 ≤ x.telephoneNumber.length ∧ x.telephoneNumber.length ≤ 15 ∧
     x.telephoneNumber.toList.all Char.isDigit = true)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
