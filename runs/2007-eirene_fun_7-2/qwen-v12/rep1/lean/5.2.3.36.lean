import ContractForge
open ContractForge

-- 5.2.3.36: 5.2.3.36 Where an on-train bus is connected to the Cab radio, deregistration of functional numbers can be performed on an individual basis and also by the train driver, by one action for all users (including the driver), at the end of the journey when the train number is no longer associated with the train. (O) Register and deregister stock number (engine/coach number)
-- compiles: True · rejects_bad_example: True · checked: True

structure Train where
  trainNumber : String
  users       : List String
  deriving DecidableEq, Repr

structure Input where
  trainNumber : String
  deregister  : Bool
  users       : List String
  deriving DecidableEq, Repr

structure Output where
  trainNumber : String
  users       : List String
  action      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.users.Nodup
  post := fun i o => (o.action = "Deregister individual user" ↔
    i.deregister = true ∧ i.users.length = 1) ∧
    (o.action = "Deregister all users" ↔
    i.deregister = true ∧ i.users.length > 1) ∧
    (o.action = "Register stock number" ↔
    i.deregister = false) ∧
    (o.trainNumber = i.trainNumber) ∧
    (o.users = i.users)

example : Spec.pre { trainNumber := "12345", users := ["driver", "conductor"], deregister := false } ∧
          Spec.post { trainNumber := "12345", users := ["driver", "conductor"], deregister := false }
                    { trainNumber := "12345", users := ["driver", "conductor"], action := "Register stock number" } := by
  unfold Spec; decide
