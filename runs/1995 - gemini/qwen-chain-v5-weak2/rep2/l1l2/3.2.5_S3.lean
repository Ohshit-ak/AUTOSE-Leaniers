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
  pre  := fun i => i.environment ≠ "" ∧ i.changes.Nodup
  post := fun i o => o.environment = i.environment ∧
                     o.changes = i.changes ∧
                     o.newEnv ≠ "" ∧
                     (o.newEnv = i.environment ∧ o.changes = []) ∨
                     (∃ c ∈ o.changes, o.newEnv = i.environment.replace c "new" )

example : Spec.pre { environment := "dev", changes := [] } ∧ Spec.post { environment := "dev", changes := [] } { environment := "dev", changes := [], newEnv := "dev" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { environment := x.environment,
    changes := x.changes,
    newEnv := if x.changes = [] then x.environment
              else x.changes.find? (fun c => x.environment.replace c "new") |>
                     match with
                     | some c => x.environment.replace c "new"
                     | none => x.environment }
