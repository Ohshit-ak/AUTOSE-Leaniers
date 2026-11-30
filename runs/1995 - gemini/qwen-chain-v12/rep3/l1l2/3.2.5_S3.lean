import ContractForge
open ContractForge

-- 3.2.5/S3: Reconfiguration procedures must exist, to change the observing environment.

-- L0 spec

structure Input where
  environment : String
  changes     : List String
  deriving DecidableEq, Repr

structure Output where
  environment : String
  changes     : List String
  newEnv      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.changes ≠ []
  post := fun i o => o.environment = i.environment ∧
                     o.changes = i.changes ∧
                     o.newEnv ≠ i.environment ∧
                     o.newEnv = i.environment ++ " (reconfigured)"

example : Spec.pre { environment := "current", changes := ["change1", "change2"] } ∧
          Spec.post { environment := "current", changes := ["change1", "change2"] }
                    { environment := "current", changes := ["change1", "change2"], newEnv := "current (reconfigured)" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { environment := x.environment,
    changes := x.changes,
    newEnv := x.environment ++ " (reconfigured)" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
