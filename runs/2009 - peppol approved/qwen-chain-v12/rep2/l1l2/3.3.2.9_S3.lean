import ContractForge
open ContractForge

-- 3.3.2.9/S3: Requirement Special legal regulations for evidences MUST be considered (e.g. for extract from the register of conviction).

-- L0 spec

structure Input where
  evidence : String
  validRegulation : Bool
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.valid = true ↔
    (i.evidence = "extract from the register of conviction" ∧ i.validRegulation) ∨
    i.evidence = "other special legal regulation"

example : Spec.pre { evidence := "extract from the register of conviction", validRegulation := true } ∧
          Spec.post { evidence := "extract from the register of conviction", validRegulation := true }
                    { valid := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := decide ((x.evidence = "extract from the register of conviction" ∧ x.validRegulation) ∨
    x.evidence = "other special legal regulation") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
