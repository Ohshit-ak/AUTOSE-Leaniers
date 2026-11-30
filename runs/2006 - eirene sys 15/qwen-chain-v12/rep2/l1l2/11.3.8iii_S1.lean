import ContractForge
open ContractForge

-- 11.3.8iii/S1: The system shall require manual confirmation prior to the removal of the relationship between Engine Number and MSISDN Number.

-- L0 spec

structure EngineNumber where
  number : Nat
  deriving DecidableEq, Repr

structure MsisdnNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  engineNumber : EngineNumber
  msisdnNumber : MsisdnNumber
  confirmation : Bool
  deriving DecidableEq, Repr

structure Output where
  engineNumber : EngineNumber
  msisdnNumber : MsisdnNumber
  confirmation : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.confirmation = true
  post := fun i o => (o.engineNumber = i.engineNumber ∧ o.msisdnNumber = i.msisdnNumber) ↔
                     (i.engineNumber.number = o.engineNumber.number ∧ i.msisdnNumber.number = o.msisdnNumber.number) ∧
                     (i.confirmation = true → o.confirmation = true)

example : Spec.pre { engineNumber := { number := 1234 }, msisdnNumber := { number := 5678 },
                     confirmation := true } ∧
          Spec.post { engineNumber := { number := 1234 }, msisdnNumber := { number := 5678 },
                      confirmation := true }
                    { engineNumber := { number := 1234 }, msisdnNumber := { number := 5678 }, confirmation := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { engineNumber := x.engineNumber, msisdnNumber := x.msisdnNumber, confirmation := x.confirmation }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
