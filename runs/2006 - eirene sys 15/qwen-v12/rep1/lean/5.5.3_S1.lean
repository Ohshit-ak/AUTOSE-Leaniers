import ContractForge
open ContractForge

-- 5.5.3/S1: The Cab radio system shall provide a means for the driver to terminate established calls which he is authorised to terminate.
-- compiles: False · rejects_bad_example: None · checked: False

structure Call where
  driverID : Nat
  recipientID : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  driverID : Nat
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverID ≠ 0 ∧
                   ∃ c ∈ i.calls, c.driverID = i.driverID ∧ c.status = "established"
  post := fun i o => (o.calls = i.calls ∧
                      ∃ c ∈ o.calls, c.driverID = i.driverID ∧
                      (c.status = "terminated" ↔
                       ∃ c' ∈ i.calls, c'.driverID = i.driverID ∧ c'.status = "established")) ∧
                   (∀ c ∈ o.calls, c.driverID ≠ i.driverID → c.status = i.calls.find? (·.driverID = c.driverID).get!.status)

example : Spec.pre { calls := [{ driverID := 1, recipientID := 2, status := "established" },
                                { driverID := 3, recipientID := 4, status := "terminated" }],
                     driverID := 1 } ∧
          Spec.post { calls := [{ driverID := 1, recipientID := 2, status := "terminated" },
                                 { driverID := 3, recipientID := 4, status := "terminated" }],
                      driverID := 1 }
                    { calls := [{ driverID := 1, recipientID := 2, status := "terminated" },
                                { driverID := 3, recipientID := 4, status := "terminated" }] } := by
  unfold Spec; decide
