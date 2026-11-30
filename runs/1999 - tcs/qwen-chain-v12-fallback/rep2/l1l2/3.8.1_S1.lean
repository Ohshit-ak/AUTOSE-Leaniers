import ContractForge
open ContractForge

-- 3.8.1/S1: Using risk assessment procedures defined in DoD 5200.28(D), a risk index and the minimum security requirements for TCS shall be determined. [SSS363] The inputs to this procedure are the clearance or authorization of the TCS users and the sensitivities of the data that the TCS processes, stores or transfers.

-- L0 spec

structure Input where
  clearance : String
  dataSensitivity : Nat
  deriving DecidableEq, Repr

structure Output where
  riskIndex : Nat
  minSecurityRequirements : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.clearance ≠ "" ∧ 0 < i.dataSensitivity
  post := fun i o => o.riskIndex = i.dataSensitivity ∧
                     o.minSecurityRequirements ≥ 100 ∧
                     o.minSecurityRequirements ≤ 500

example : Spec.pre { clearance := "TOP SECRET", dataSensitivity := 400 } ∧
          Spec.post { clearance := "TOP SECRET", dataSensitivity := 400 }
                    { riskIndex := 400, minSecurityRequirements := 300 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { riskIndex := x.dataSensitivity,
    minSecurityRequirements := 300 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
