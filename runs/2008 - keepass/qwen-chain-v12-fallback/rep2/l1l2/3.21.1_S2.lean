import ContractForge
open ContractForge

-- 3.21.1/S2: They can be added to user's database by using TAN wizard and can contain all letters and numbers.

-- L0 spec

structure TAN where
  value : String
  deriving DecidableEq, Repr

structure Input where
  value : String
  deriving DecidableEq, Repr

structure Output where
  added : Bool
  value : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.value ≠ "" ∧ i.value.toList.all Char.isAlphanum = true
  post := fun i o => o.added = true ∧
                     (o.value = i.value ∧ i.value ≠ "" ↔
                      o.added = true) ∧
                     (o.value = "" ↔ o.added = false)

example : Spec.pre { value := "A1B2C3" } ∧
          Spec.post { value := "A1B2C3" }
                    { added := true, value := "A1B2C3" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { added := true,
    value := if x.value = "" then "" else x.value }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
