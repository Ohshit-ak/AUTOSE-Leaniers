import ContractForge
open ContractForge

-- 3.2.4.9/S3: Validation values (e.g. certified "Yes/No" statements) should only be applied to networks where sufficient context specific data is available in order to approve this value.

-- L0 spec

structure Network where
  contextDataAvailable : Bool
  validationValue      : Option Bool
  deriving DecidableEq, Repr

structure Input where
  network : Network
  deriving DecidableEq, Repr

structure Output where
  validationValue : Option Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.network.contextDataAvailable
  post := fun i o => o.validationValue = i.network.validationValue

example : Spec.pre { network := { contextDataAvailable := true, validationValue := some true } } ∧
          Spec.post { network := { contextDataAvailable := true, validationValue := some true } }
                    { validationValue := some true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { validationValue := x.network.validationValue }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
