import ContractForge
open ContractForge

-- 5.2.2.74: 5.2.2.74 The driver shall be able to terminate communications (voice or data) by selecting another call. (M) Forward calls to driver handheld

-- L0 spec

structure Call where
  id : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  selectedCall : Nat
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedCall < i.calls.length
  post := fun i o => o.calls = i.calls.map (fun c =>
    if c.id = i.selectedCall then
      { c with status := "terminated" }
    else
      c)

example : Spec.pre { calls := [{ id := 1, status := "active" }, { id := 2, status := "active" }]
                    , selectedCall := 1 } ∧
          Spec.post { calls := [{ id := 1, status := "active" }, { id := 2, status := "active" }]
                      , selectedCall := 1 }
                    { calls := [{ id := 1, status := "terminated" }, { id := 2, status := "active" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { calls := x.calls.map (fun c =>
    if c.id = x.selectedCall then
      { c with status := "terminated" }
    else
      c) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
