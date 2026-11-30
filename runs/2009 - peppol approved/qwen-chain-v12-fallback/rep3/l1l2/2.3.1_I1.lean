import ContractForge
open ContractForge

-- 2.3.1/I1: Structural VCD package data: Data that describes the VCD-Package as a whole, e.g. VCD Unique Identifier, VCD issuing time, VCD service provider etc.

-- L0 spec

structure Input where
  uniqueId       : String
  issuingTime    : Nat
  serviceProvider : String
  deriving DecidableEq, Repr

structure Output where
  uniqueId       : String
  issuingTime    : Nat
  serviceProvider : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.uniqueId ≠ "" ∧ 0 < i.issuingTime ∧ i.serviceProvider ≠ ""
  post := fun i o => o.uniqueId = i.uniqueId ∧
                     o.issuingTime = i.issuingTime ∧
                     o.serviceProvider = i.serviceProvider

example : Spec.pre { uniqueId := "VCD123", issuingTime := 1623456789, serviceProvider := "VCD Service" } ∧
          Spec.post { uniqueId := "VCD123", issuingTime := 1623456789, serviceProvider := "VCD Service" }
                    { uniqueId := "VCD123", issuingTime := 1623456789, serviceProvider := "VCD Service" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { uniqueId := x.uniqueId,
    issuingTime := x.issuingTime,
    serviceProvider := x.serviceProvider }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
