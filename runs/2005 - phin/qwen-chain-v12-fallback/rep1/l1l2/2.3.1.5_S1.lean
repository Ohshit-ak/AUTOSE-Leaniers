import ContractForge
open ContractForge

-- 2.3.1.5/S1: Systems supporting OM should provide a manual or automatic means of updating the status of case records as the case definition changes.

-- L0 spec

structure CaseRecord where
  status : String
  reason : String
  deriving DecidableEq, Repr

structure Input where
  records : List CaseRecord
  newStatus : String
  reason : String
  deriving DecidableEq, Repr

structure Output where
  records : List CaseRecord
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.records.Nodup
  post := fun i o =>
    o.records = i.records.map (fun cr => { cr with status := i.newStatus, reason := i.reason })

example : Spec.pre { records := [{ status := "initial", reason := "" }],
                     newStatus := "investigated", reason := "additional information" } ∧
          Spec.post { records := [{ status := "initial", reason := "" }],
                      newStatus := "investigated", reason := "additional information" }
                    { records := [{ status := "investigated", reason := "additional information" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { records := x.records.map (fun cr => { cr with status := x.newStatus, reason := x.reason }) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
