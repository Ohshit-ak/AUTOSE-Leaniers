import ContractForge
open ContractForge

-- 5.5.3/S1: The Cab radio system shall provide a means for the driver to terminate established calls which he is authorised to terminate.
-- compiles: False · rejects_bad_example: None · checked: False

structure Call where
  id : Nat
  driver : String
  status : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  driver : String
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driver ≠ ""
  post := fun i o => 
    (∀ c ∈ o.calls, c.id = i.calls.find? (·.driver = i.driver).get.id) ∧
    (o.calls.length = i.calls.length - 1 →
      ∃ c ∈ i.calls, c.driver = i.driver ∧ c.status = "terminated") ∧
    (o.calls.length = i.calls.length →
      ∀ c ∈ i.calls, c.driver = i.driver → c.status = "terminated")

example : Spec.pre { calls := [{ id := 1, driver := "John", status := "active" }],
                     driver := "John" } ∧
          Spec.post { calls := [{ id := 1, driver := "John", status := "terminated" }],
                      driver := "John" }
                    { calls := [{ id := 1, driver := "John", status := "terminated" }] } := by
  unfold Spec; decide
