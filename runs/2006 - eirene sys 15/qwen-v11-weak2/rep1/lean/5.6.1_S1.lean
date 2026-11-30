import ContractForge
open ContractForge

-- 5.6.1/S1: Incoming calls to the Cab radio shall be routed to the correct on-train user or device using information contained in the sub-addressing field.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  subAddressingField : String
  onTrainUsers       : List String
  deriving DecidableEq, Repr

structure Output where
  routedTo          : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subAddressingField ≠ ""
  post := fun i o => 
    ∃ user ∈ i.onTrainUsers, 
      (o.routedTo = user ↔ i.subAddressingField.toList.all (fun c => c.isDigit) = true) ∧
      (o.routedTo = user ↔ i.subAddressingField.toList.all (fun c => c.isDigit) = false ∧
                           i.subAddressingField = user) ∧
      o.routedTo ≠ ""

example : Spec.pre { subAddressingField := "a", onTrainUsers := ["user1", "user2"] } ∧ Spec.post { subAddressingField := "a", onTrainUsers := ["user1", "user2"] } { routedTo := "user1" } := by
  unfold Spec; decide
