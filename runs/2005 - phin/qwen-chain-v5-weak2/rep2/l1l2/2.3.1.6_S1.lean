import ContractForge
open ContractForge

-- 2.3.1.6/S1: Systems supporting OM should track the changes made to the status of case records as a result of changes in the case definition.

-- L0 spec

structure CaseRecord where
  status : String
  deriving DecidableEq, Repr

structure Input where
  status  : String
  changes : List CaseRecord
  deriving DecidableEq, Repr

structure Output where
  newStatus : String
  changes   : List CaseRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status ≠ ""
  post := fun i o => o.newStatus = i.status ∧
                     o.changes = i.changes ++ (List.map (fun cr => { cr with status := i.status }) i.changes)

example : Spec.pre { status := "active", changes := [] } ∧
          Spec.post { status := "active", changes := [] }
                    { newStatus := "active", changes := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { newStatus := x.status,
    changes := x.changes ++ (List.map (fun cr => { cr with status := x.status }) x.changes) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
