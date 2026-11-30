import ContractForge
open ContractForge

-- 5.5.3/S1: The Cab radio system shall provide a means for the driver to terminate established calls which he is authorised to terminate.
-- compiles: True · rejects_bad_example: None · checked: True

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
