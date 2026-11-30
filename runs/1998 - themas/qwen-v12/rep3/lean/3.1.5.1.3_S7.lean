import ContractForge
open ContractForge

-- 3.1.5.1.3/S7: If the queue is not empty, this process shall remove one request from the LIFO queue and check the current state of the thermostat for which the queued request was made.
-- compiles: True · rejects_bad_example: True · checked: True

structure Request where
  unitId : Nat
  deriving DecidableEq, Repr

structure Thermostat where
  unitId : Nat
  state : String
  deriving DecidableEq, Repr

structure Input where
  queue : List Request
  thermostats : List Thermostat
  deriving DecidableEq, Repr

structure Output where
  unitId : Nat
  state : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.queue.Nodup ∧ i.queue.length > 0
  post := fun i o => (i.queue.length = o.unitId + 1 ∧
                      ∃ r ∈ i.queue, r.unitId = o.unitId ∧
                      ∃ t ∈ i.thermostats, t.unitId = r.unitId ∧
                      o.state = t.state)

example : Spec.pre { queue := [{ unitId := 1 }, { unitId := 2 }],
                     thermostats := [{ unitId := 1, state := "on" },
                                     { unitId := 2, state := "off" }] } ∧
          Spec.post { queue := [{ unitId := 1 }, { unitId := 2 }],
                      thermostats := [{ unitId := 1, state := "on" },
                                      { unitId := 2, state := "off" }] }
                    { unitId := 1, state := "on" } := by
  unfold Spec; decide
