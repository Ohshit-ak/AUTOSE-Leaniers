import ContractForge
open ContractForge

-- 4.1/I3: In the fixed (static) mode of operation (base or data processing megacenter), the data management services shall have the capability of being tuned by on-site personnel to adjust for varying workloads and sizes of associated databases. These workloads and databases are expected to change more frequently and to a greater extent than for processing associated with deployed units

-- L0 spec

structure Input where
  workload  : Nat
  databaseSize : Nat
  deriving DecidableEq, Repr

structure Output where
  workload  : Nat
  databaseSize : Nat
  tuningApplied : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.workload > 0 ∧ i.databaseSize > 0
  post := fun i o => o.workload = i.workload ∧ o.databaseSize = i.databaseSize ∧
                     (o.tuningApplied = true ↔ i.workload > 100 ∨ i.databaseSize > 10000)

example : Spec.pre { workload := 200, databaseSize := 5000 } ∧
          Spec.post { workload := 200, databaseSize := 5000 }
                    { workload := 200, databaseSize := 5000, tuningApplied := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { workload := x.workload,
    databaseSize := x.databaseSize,
    tuningApplied := decide (x.workload > 100 ∨ x.databaseSize > 10000) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
