import ContractForge
open ContractForge

-- DD-shipping-date: Date when the specified order is shipped; format MM/DD/YYYY

-- L0 spec

structure Input where
  raw : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.raw.length = 10 ∧
     i.raw.toList.all (fun c => c == '/' ∨ (c.isDigit ∧ c ≥ '0' ∧ c ≤ '9')) = true ∧
     ((i.raw.toList.drop 3).take 2).all Char.isDigit = true ∧
     ((i.raw.toList.drop 6).take 4).all Char.isDigit = true)

example : Spec.pre { raw := "12/34/5678" } ∧
          Spec.post { raw := "12/34/5678" }
                    { valid := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (data constraint (one validity rule)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := decide ((x.raw.length = 10 ∧
     x.raw.toList.all (fun c => c == '/' ∨ (c.isDigit ∧ c ≥ '0' ∧ c ≤ '9')) = true ∧
     ((x.raw.toList.drop 3).take 2).all Char.isDigit = true ∧
     ((x.raw.toList.drop 6).take 4).all Char.isDigit = true)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
