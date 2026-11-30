import ContractForge
open ContractForge

-- 3./S2: In this module you will see that every capture of data will be validated and checked on saving into the database.

-- L0 spec

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.data.isEmpty → o.message = "Data cannot be empty.") ∧
    (i.data.length ≤ 100 → o.message = "Data is valid.") ∧
    (i.data.length > 100 → o.message = "Data exceeds maximum length of 100 characters.")

example : Spec.pre { data := "test" } ∧
          Spec.post { data := "test" }
                    { valid := true, message := "Data is valid." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := x.data.isEmpty → false,
    message := if x.data.isEmpty then "Data cannot be empty." else
      if x.data.length ≤ 100 then "Data is valid." else "Data exceeds maximum length of 100 characters." }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
