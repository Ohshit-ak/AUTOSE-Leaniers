import ContractForge
open ContractForge

-- 5.2.2.74: 5.2.2.74 The driver shall be able to terminate communications (voice or data) by selecting another call. (M) Forward calls to driver handheld
-- compiles: True · rejects_bad_example: None · checked: False

structure Call where
  id     : Nat
  driver : Bool
  status : String
  deriving DecidableEq, Repr

structure Input where
  calls      : List Call
  driverId   : Nat
  newCallId  : Nat
  deriving DecidableEq, Repr

structure Output where
  calls      : List Call
  terminated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverId ∈ i.calls.map (·.id) ∧ i.newCallId ∈ i.calls.map (·.id)
  post := fun i o => o.terminated = true ↔
    ∃ c ∈ i.calls, c.driver = true ∧ c.id = i.driverId ∧
    ∀ c ∈ i.calls, (c.id = i.newCallId → c.status = "terminated" → c.status = "active") ∧
    o.calls.Nodup ∧
    (∀ c ∈ i.calls, c.id = i.newCallId → c.status = "active") ∧
    (∀ c ∈ i.calls, c.id = i.driverId → c.status = "terminated")

example : Spec.pre { calls := [{ id := 1, driver := true, status := "active" },
                                { id := 2, driver := false, status := "active" }],
                     driverId := 1, newCallId := 2 } ∧
          Spec.post { calls := [{ id := 1, driver := true, status := "terminated" },
                                 { id := 2, driver := false, status := "active" }],
                      driverId := 1, newCallId := 2 }
                    { terminated := true, calls := [{ id := 1, driver := true, status := "terminated" },
                                                     { id := 2, driver := false, status := "active" }] } := by
  unfold Spec; decide
