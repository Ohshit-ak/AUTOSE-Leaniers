import ContractForge
open ContractForge

-- 1.2/S34: Currently a new version of the Austrian Federal Procurement Act is elaborated which will probably change the necessity for the Economic Operator to just give a declaration on oath concerning the Economic Operator's suitability.

-- L0 spec

structure Input where
  declarationOnOath : Bool
  deriving DecidableEq, Repr

structure Output where
  declarationOnOath : Bool
  suitabilityDeclared : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.declarationOnOath
  post := fun i o => o.declarationOnOath = i.declarationOnOath ∧
                     (o.suitabilityDeclared = true ↔ i.declarationOnOath)

example : Spec.pre { declarationOnOath := true } ∧
          Spec.post { declarationOnOath := true }
                    { declarationOnOath := true, suitabilityDeclared := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { declarationOnOath := x.declarationOnOath,
    suitabilityDeclared := decide (x.declarationOnOath) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
