import ContractForge
open ContractForge

-- 5.5.24/S1: Calls shall be able to be terminated by either party subject to the requirements shown in tables 5A-2 and 5A-3.
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  duration : Nat
  status   : String
  deriving DecidableEq, Repr

structure Input where
  duration : Nat
  status   : String
  terminatingParty : String
  deriving DecidableEq, Repr

structure Output where
  duration : Nat
  status   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status ∈ ["active", "initiated"] ∧
                   (i.terminatingParty = "driver" ∨ i.terminatingParty = "passenger")
  post := fun i o => (o.duration = i.duration ∧
                      (o.status = "terminated" ↔ i.status = "active" ∧
                       (i.terminatingParty = "driver" ∨ i.terminatingParty = "passenger"))) ∧
                    (o.status = "active" → o.duration = i.duration + 1)

example : Spec.pre { duration := 5, status := "active", terminatingParty := "driver" } ∧ Spec.post { duration := 5, status := "active", terminatingParty := "driver" } { duration := 5, status := "terminated" } := by
  unfold Spec; decide
