import ContractForge
open ContractForge

-- 2/I8: 2.8 System Security and Availability: Security of OM data includes the protection of data from corruption and access by unauthorized individuals, as well as the protection of the actual systems supporting OM from sabotage or other failure. A plan must be established for continuing activities when systems supporting OM are unavailable.

-- L0 spec

structure Input where
  data : String
  systemState : Nat
  deriving DecidableEq, Repr

structure Output where
  dataIntegrity : Bool
  systemAvailability : Bool
  plan : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.data ≠ "" ∧ 0 < i.systemState ∧ i.systemState ≤ 10
  post := fun i o => o.dataIntegrity = true ∧
                     o.systemAvailability = (i.systemState = 10) ∧
                     o.plan ≠ ""

example : Spec.pre { data := "OMdata", systemState := 10 } ∧
          Spec.post { data := "OMdata", systemState := 10 }
                    { dataIntegrity := true, systemAvailability := true, plan := "Continuity plan" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { dataIntegrity := true,
    systemAvailability := x.systemState = 10,
    plan := "Continuity plan" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
