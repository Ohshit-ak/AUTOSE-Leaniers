import ContractForge
open ContractForge

-- 5.4.2/S1: Upon switch on, the Cab radio shall be registered with a mobile network (see section 10.5).
-- compiles: True · rejects_bad_example: True · checked: True

structure Registration where
  network : String
  deriving DecidableEq, Repr

structure Input where
  cabRadio : String
  deriving DecidableEq, Repr

structure Output where
  cabRadio : String
  registered : Bool
  network : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabRadio ≠ ""
  post := fun i o => o.registered = true ∧ o.cabRadio = i.cabRadio ∧
                     (o.network = "registeredNetwork" ↔ true)

example : Spec.pre { cabRadio := "CAB123" } ∧
          Spec.post { cabRadio := "CAB123" }
                    { registered := true, cabRadio := "CAB123", network := "registeredNetwork" } := by
  unfold Spec; decide
