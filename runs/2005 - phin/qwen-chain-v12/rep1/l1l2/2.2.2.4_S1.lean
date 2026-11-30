import ContractForge
open ContractForge

-- 2.2.2.4/S1: Systems supporting OM should have the ability to capture changes to the case definition that occur as the health event evolves.

-- L0 spec

structure CaseDefinition where
  criteria : String
  version  : Nat
  deriving DecidableEq, Repr

structure Input where
  currentDefinition : CaseDefinition
  newCriteria       : String
  newVersion        : Nat
  deriving DecidableEq, Repr

structure Output where
  updatedDefinition : CaseDefinition
  versionChanged    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newVersion > i.currentDefinition.version
  post := fun i o => o.updatedDefinition.criteria = i.newCriteria ∧
                     o.updatedDefinition.version = i.newVersion ∧
                     o.versionChanged = (i.newVersion > i.currentDefinition.version)

example : Spec.pre { currentDefinition := { criteria := "Symptoms", version := 1 },
                     newCriteria := "Fever", newVersion := 2 } ∧
          Spec.post { currentDefinition := { criteria := "Symptoms", version := 1 },
                      newCriteria := "Fever", newVersion := 2 }
                    { updatedDefinition := { criteria := "Fever", version := 2 },
                      versionChanged := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { updatedDefinition := { criteria := x.newCriteria, version := x.newVersion },
    versionChanged := x.newVersion > x.currentDefinition.version }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
