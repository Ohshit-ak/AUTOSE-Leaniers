import ContractForge
open ContractForge

-- 5.5.3/S1: The Cab radio system shall provide a means for the driver to terminate established calls which he is authorised to terminate.

-- L0 spec

structure Call where
  driverID : Nat
  status   : String
  deriving DecidableEq, Repr

structure Input where
  calls       : List Call
  driverID    : Nat
  status      : String
  deriving DecidableEq, Repr

structure Output where
  calls       : List Call
  terminated  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverID ≠ 0 ∧
                   ∃ c ∈ i.calls, c.driverID = i.driverID ∧ c.status = "established"
  post := fun i o => (o.terminated = true ↔
    ∃ c ∈ i.calls, c.driverID = i.driverID ∧ c.status = "established" ∧
    o.calls.contains { c with status := "terminated" } = true) ∧
    (o.terminated = false ↔
    o.calls = i.calls ∧
    ∀ c ∈ o.calls, c.driverID ≠ i.driverID ∨ c.status ≠ "established")

example : Spec.pre { calls := [{ driverID := 1, status := "established" },
                                { driverID := 2, status := "waiting" }],
                     driverID := 1, status := "established" } ∧
          Spec.post { calls := [{ driverID := 1, status := "established" },
                                 { driverID := 2, status := "waiting" }],
                      driverID := 1, status := "established" }
                    { calls := [{ driverID := 1, status := "terminated" },
                                { driverID := 2, status := "waiting" }],
                      terminated := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { calls := x.calls.map (fun c =>
    if c.driverID = x.driverID ∧ c.status = "established" then
      { c with status := "terminated" }
    else
      c),
    terminated := x.calls.any (fun c =>
      c.driverID = x.driverID ∧ c.status = "established")
  }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
