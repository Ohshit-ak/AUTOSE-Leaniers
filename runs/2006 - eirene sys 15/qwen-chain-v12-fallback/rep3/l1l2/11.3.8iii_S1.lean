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
  engineNumbers : List EngineNumber
  msisdnNumbers : List MsisdnNumber
  confirmed     : Bool
  deriving DecidableEq, Repr

structure Output where
  engineNumbers : List EngineNumber
  msisdnNumbers : List MsisdnNumber
  confirmed     : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.confirmed
  post := fun i o => (o.engineNumbers = i.engineNumbers ∧ o.msisdnNumbers = i.msisdnNumbers) ↔
                     (i.confirmed = true ∧ o.confirmed = true)

example : Spec.pre { engineNumbers := [], msisdnNumbers := [], confirmed := true } ∧
          Spec.post { engineNumbers := [], msisdnNumbers := [], confirmed := true }
                     { engineNumbers := [], msisdnNumbers := [], confirmed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { engineNumbers := x.engineNumbers, msisdnNumbers := x.msisdnNumbers, confirmed := x.confirmed }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
